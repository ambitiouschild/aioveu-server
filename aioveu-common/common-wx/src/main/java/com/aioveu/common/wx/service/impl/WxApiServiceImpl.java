package com.aioveu.common.wx.service.impl;

import cn.hutool.core.util.StrUtil;
import cn.hutool.http.HttpRequest;
import cn.hutool.json.JSONObject;
import cn.hutool.json.JSONUtil;
import com.aioveu.common.wx.config.property.WxApiProperties;
import com.aioveu.common.wx.model.vo.WxPhoneDTO;
import com.aioveu.common.wx.model.vo.WxSessionDTO;
import com.aioveu.common.wx.service.WxApiService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.redis.core.RedisTemplate;

import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;

/**
 * @ClassName WxApiServiceImpl
 * @Description: TODO 微信接口实现类
 * @Author aioveus
 * @Author 可我不敌可爱
 * @Creed: Talk is cheap,show me the code
 * @Date 2026/12/27 12:50
 * @Version: 1.0
 **/

/**
 * 微信接口实现类
 * 说明：不加 @Service，由 WxAutoConfiguration 统一装配，避免重复 Bean
 */


@Slf4j
public class WxApiServiceImpl implements WxApiService {

    private final RedisTemplate<String, String> redisTemplate;
    private final WxApiProperties props;

    private static final String TOKEN_KEY = "wx:token:";

    public WxApiServiceImpl(RedisTemplate<String, String> redisTemplate,
                            WxApiProperties props) {
        this.redisTemplate = redisTemplate;
        this.props = props;
    }

    @Override
    public String getAccessToken(String appid, String appSecret) {
        String key = TOKEN_KEY + appid;

        // 1. 先读缓存
        String cached = redisTemplate.opsForValue().get(key);
        if (StrUtil.isNotBlank(cached)) {
            return cached;
        }

        // 2. 缓存没有，拼参数调微信换 token
        Map<String, Object> params = new HashMap<>();
        params.put("grant_type", "client_credential");
        params.put("appid", appid);
        params.put("secret", appSecret);

        String resp = HttpRequest.get(props.getTokenUrl())
                .form(params)
                .timeout(props.getReadTimeout())
                .execute().body();

        // 3. 解析返回
        JSONObject json = JSONUtil.parseObj(resp);
        if (json.containsKey("access_token")) {
            long expire = json.getLong("expires_in") - props.getTokenCacheOffsetSeconds();
            if (expire <= 0) {
                expire = 60; // 兜底，防止过期时间算成负数
            }
            redisTemplate.opsForValue().set(key, json.getStr("access_token"), expire, TimeUnit.SECONDS);
            return json.getStr("access_token");
        }

        log.error("【WxApi】获取token失败 appid={} resp={}", appid, resp);
        throw new RuntimeException("获取微信token失败: " + json.getStr("errmsg"));
    }

    @Override
    public WxSessionDTO jsCode2Session(String code, String appid, String appSecret) {
        Map<String, Object> params = new HashMap<>();
        params.put("appid", appid);
        params.put("secret", appSecret);
        params.put("js_code", code);
        params.put("grant_type", "authorization_code");

        String resp = HttpRequest.get(props.getJscode2sessionUrl())
                .form(params)
                .timeout(props.getReadTimeout())
                .execute().body();

        JSONObject json = JSONUtil.parseObj(resp);
        if (json.containsKey("openid")) {
            WxSessionDTO dto = new WxSessionDTO();
            dto.setOpenId(json.getStr("openid"));
            dto.setSessionKey(json.getStr("session_key"));
            dto.setUnionId(json.getStr("unionid"));
            return dto;
        }

        log.error("【WxApi】code2Session失败 appid={} resp={}", appid, resp);
        throw new RuntimeException("微信登录失败: " + json.getStr("errmsg"));
    }

    @Override
    public WxPhoneDTO getPhoneNumber(String phoneCode, String appid, String appSecret) {
        String token = getAccessToken(appid, appSecret);
        WxPhoneDTO dto = doGetPhone(phoneCode, token);
        if (dto != null) {
            return dto;
        }
        // token 可能失效：清缓存后重试一次
        log.warn("【WxApi】换号首次失败，清token缓存重试 appid={}", appid);
        expireToken(appid);
        return doGetPhone(phoneCode, getAccessToken(appid, appSecret));
    }

    private WxPhoneDTO doGetPhone(String phoneCode, String token) {
        String url = props.getPhoneUrl() + "?access_token=" + token;

        // 请求体：{"code":"xxx"}
        Map<String, Object> body = new HashMap<>();
        body.put("code", phoneCode);

        String resp = HttpRequest.post(url)
                .body(JSONUtil.toJsonStr(body))
                .timeout(props.getReadTimeout())
                .execute().body();

        JSONObject json = JSONUtil.parseObj(resp);
        if (json.containsKey("phone_info")) {
            JSONObject info = json.getJSONObject("phone_info");
            WxPhoneDTO dto = new WxPhoneDTO();
            dto.setPhoneNumber(info.getStr("phoneNumber"));
            dto.setPurePhoneNumber(info.getStr("purePhoneNumber"));
            dto.setCountryCode(info.getStr("countryCode"));
            JSONObject wm = info.getJSONObject("watermark");
            if (wm != null) {
                dto.setAppid(wm.getStr("appid"));
            }
            return dto;
        }

        // token 失效类错误：返回 null，让上层清缓存重试
        String errcode = json.getStr("errcode");
        if ("42001".equals(errcode) || "40001".equals(errcode) || "40014".equals(errcode)) {
            log.warn("【WxApi】token可能失效 errcode={} errmsg={}", errcode, json.getStr("errmsg"));
            return null;
        }

        log.error("【WxApi】换手机号失败 resp={}", resp);
        throw new RuntimeException("获取手机号失败: " + json.getStr("errmsg"));
    }

    @Override
    public void expireToken(String appid) {
        redisTemplate.delete(TOKEN_KEY + appid);
    }
}