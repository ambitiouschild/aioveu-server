package com.aioveu.common.wx.service;

import com.aioveu.common.wx.model.vo.WxPhoneDTO;
import com.aioveu.common.wx.model.vo.WxSessionDTO;

/**
 * @ClassName WxApiService
 * @Description: TODO 微信接口服务
 * @Author aioveus
 * @Author 可我不敌可爱
 * @Creed: Talk is cheap,show me the code
 * @Date 2026/12/27 12:18
 * @Version: 1.0
 **/

public interface WxApiService {


    /** 获取 access_token（内部 Redis 缓存，按 appid 维度） */
    String getAccessToken(String appid, String appSecret);

    /** code2Session：登录换 openId/sessionKey */
    WxSessionDTO jsCode2Session(String code, String appid, String appSecret);

    /** 手机号：phoneCode 换真实手机号 */
    WxPhoneDTO getPhoneNumber(String phoneCode, String appid, String appSecret);

    /** 主动清 token 缓存（token 失效时调用方主动刷） */
    void expireToken(String appid);


}
