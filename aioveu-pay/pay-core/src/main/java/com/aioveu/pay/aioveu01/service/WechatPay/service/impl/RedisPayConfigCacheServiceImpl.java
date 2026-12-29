package com.aioveu.pay.aioveu01.service.WechatPay.service.impl;


/**
 * @ClassName RedisPayConfigCacheServiceImpl
 * @Description: TODO Redis 缓存实现（多实例/配置频繁变更时启用）
 * @Author aioveus
 * @Author 可我不敌可爱
 * @Creed: Talk is cheap,show me the code
 * @Date 2026/12/29 15:49
 * @Version: 1.0
 **/

import com.aioveu.pay.aioveu01.service.WechatPay.service.PayConfigCacheService;
import com.aioveu.pay.aioveu03PayConfigWechat.model.entity.PayConfigWechat;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Component;

import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Redis 缓存实现（多实例/配置频繁变更时启用）
 * 通过 pay.config.cache-type=redis 启用
 *
 * TODO 将来接入：注入 RedisTemplate，key前缀 wechat:pay:config:
 *      privateKey 等敏感字段建议加密存储
 */

@Slf4j
@Component
@ConditionalOnProperty(name = "pay.config.cache-type", havingValue = "redis")
public class RedisPayConfigCacheServiceImpl implements PayConfigCacheService {

    private static final String KEY_PREFIX = "wechat:pay:config:";

    // @Autowired private RedisTemplate<String, PayConfigWechat> redisTemplate;

    @Override
    public PayConfigWechat get(Long tenantId, String appId) {
        // return redisTemplate.opsForValue().get(buildKey(tenantId, appId));
        throw new UnsupportedOperationException("Redis缓存未实现，请接入RedisTemplate");
    }

    @Override
    public List<PayConfigWechat> getByTenantId(Long tenantId) {
        throw new UnsupportedOperationException("Redis缓存未实现");
    }

    @Override
    public boolean exists(Long tenantId) {
        throw new UnsupportedOperationException("Redis缓存未实现");
    }

    @Override
    public boolean exists(Long tenantId, String appId) {
        throw new UnsupportedOperationException("Redis缓存未实现");
    }

    @Override
    public void putAll(Map<String, PayConfigWechat> configMap) {
        throw new UnsupportedOperationException("Redis缓存未实现");
    }

    @Override
    public void clear() {
        throw new UnsupportedOperationException("Redis缓存未实现");
    }

    @Override
    public void evictByTenantId(Long tenantId) {
        throw new UnsupportedOperationException("Redis缓存未实现");
    }

    @Override
    public int size() {
        return 0;
    }

    @Override
    public Set<String> keys() {
        throw new UnsupportedOperationException("Redis缓存未实现");
    }

    private String buildKey(Long tenantId, String appId) {
        return KEY_PREFIX + tenantId + ":" + appId;
    }
}
