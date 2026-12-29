package com.aioveu.pay.aioveu01.service.WechatPay.utils;


import com.aioveu.pay.aioveu01.service.WechatPay.config.WeChatPayConfig;
import com.wechat.pay.java.core.Config;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.function.Supplier;

/**
 * @ClassName WeChatPayCacheManager
 * @Description: TODO 不抽接口，只做"缓存管理器"收敛（✅ 推荐，务实）
 *                     不搞 SdkConfigCache / ServiceCache 接口（没第二实现，没必要），
 *                     而是把创建 + 失效集中管理
 * @Author aioveus
 * @Author 可我不敌可爱
 * @Creed: Talk is cheap,show me the code
 * @Date 2026/12/29 16:10
 * @Version: 1.0
 **/


@Component
@Slf4j
public class WeChatPayCacheManager {

    // SDK配置：tenantId → Config
    private final Map<Long, Config> sdkConfigCache = new ConcurrentHashMap<>();
    // 服务：tenantId:类型 → Service
    private final Map<String, Object> serviceCache = new ConcurrentHashMap<>();

    private final WeChatPayConfig wechatPayConfig;

    public WeChatPayCacheManager(WeChatPayConfig wechatPayConfig) {
        this.wechatPayConfig = wechatPayConfig;
    }

    /** 取/建 SDK 配置（按租户） */
    public com.wechat.pay.java.core.Config getSdkConfig(Long tenantId) {
        return sdkConfigCache.computeIfAbsent(tenantId, tid -> {
            log.info("【缓存管理】为租户[{}]创建SDK配置", tid);
            return wechatPayConfig.toSdkConfigWithTenantId();
        });
    }

    /** 取/建 服务（按租户+类型） */
    @SuppressWarnings("unchecked")
    public <T> T getService(Long tenantId, String type, Supplier<T> creator) {
        String key = tenantId + ":" + type;
        return (T) serviceCache.computeIfAbsent(key, k -> {
            log.info("【缓存管理】为租户[10]创建服务[{}]", tenantId, type);
            return creator.get();
        });
    }

    /** 配置变了 → 三层联动清理（核心） */
    public void evictTenant(Long tenantId) {
        sdkConfigCache.remove(tenantId);
        serviceCache.keySet().removeIf(k -> k.startsWith(tenantId + ":"));
        log.info("【缓存管理】已清除租户[{}]的SDK配置与服务缓存", tenantId);
    }

    public void clearAll() {
        sdkConfigCache.clear();
        serviceCache.clear();
        log.info("【缓存管理】已清空全部SDK配置与服务缓存");
    }
}
