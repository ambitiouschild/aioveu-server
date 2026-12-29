package com.aioveu.pay.aioveu01.service.WechatPay.service.impl;


/**
 * @ClassName LocalPayConfigCacheServiceImpl
 * @Description: TODO 本地内存缓存实现（单实例/配置少 就够用）
 * @Author aioveus
 * @Author 可我不敌可爱
 * @Creed: Talk is cheap,show me the code
 * @Date 2026/12/29 15:47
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
import java.util.concurrent.ConcurrentHashMap;
import java.util.stream.Collectors;

/**
 * 本地内存缓存实现（单实例/配置少 就够用）
 * 通过 pay.config.cache-type=local 启用（默认）
 */
@Slf4j
@Component
@ConditionalOnProperty(name = "pay.config.cache-type", havingValue = "local", matchIfMissing = true)
public class LocalPayConfigCacheServiceImpl implements PayConfigCacheService {
    /** key = tenantId:appId */
    private final Map<String, PayConfigWechat> cache = new ConcurrentHashMap<>();

    @Override
    public PayConfigWechat get(Long tenantId, String appId) {
        return cache.get(buildKey(tenantId, appId));
    }

    @Override
    public List<PayConfigWechat> getByTenantId(Long tenantId) {
        String prefix = tenantId + ":";
        return cache.entrySet().stream()
                .filter(e -> e.getKey().startsWith(prefix))
                .map(Map.Entry::getValue)
                .collect(Collectors.toList());
    }

    @Override
    public boolean exists(Long tenantId) {
        if (tenantId == null) return false;
        String prefix = tenantId + ":";
        return cache.keySet().stream().anyMatch(k -> k.startsWith(prefix));
    }

    @Override
    public boolean exists(Long tenantId, String appId) {
        return cache.containsKey(buildKey(tenantId, appId));
    }

    @Override
    public void putAll(Map<String, PayConfigWechat> configMap) {
        cache.clear();
        if (configMap != null) {
            cache.putAll(configMap);
        }
        log.info("【LocalPayConfigCache】本地缓存已加载，共{}条，keys={}", cache.size(), cache.keySet());
    }

    @Override
    public void clear() {
        cache.clear();
        log.info("【LocalPayConfigCache】本地缓存已清空");
    }

    @Override
    public void evictByTenantId(Long tenantId) {
        String prefix = tenantId + ":";
        cache.keySet().removeIf(k -> k.startsWith(prefix));
        log.info("【LocalPayConfigCache】已清除租户[{}]缓存", tenantId);
    }

    @Override
    public int size() {
        return cache.size();
    }

    @Override
    public Set<String> keys() {
        return cache.keySet();
    }

    private String buildKey(Long tenantId, String appId) {
        return tenantId + ":" + appId;
    }
}