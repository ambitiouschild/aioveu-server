package com.aioveu.pay.aioveu01.service.WechatPay.utils.weChatPay;

import com.aioveu.common.core.tenant.TenantContextHolder;
import com.aioveu.pay.aioveu01.service.WechatPay.config.WeChatPayConfig;
import com.wechat.pay.java.service.payments.app.AppService;
import com.wechat.pay.java.service.payments.h5.H5Service;
import com.wechat.pay.java.service.payments.jsapi.JsapiService;
import com.wechat.pay.java.service.refund.RefundService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * @ClassName: aioveuWeChatPayGetServiceUtil
 * @Description TODO  微信支付获取支付服务类工具类
 * @Author 可我不敌可爱
 * @Author 雒世松
 * @Date 2026/2/12 18:34
 * @Version 1.0
 **/

@Component
@Slf4j
public class aioveuWeChatPayGetServiceUtil {

    @Autowired
    private WeChatPayConfig wechatPayConfig;
    // 服务缓存
    // ✅ key = tenantId + ":" + 服务类型，例如 "5:jsapi"
    private final Map<String, Object> serviceCache = new ConcurrentHashMap<>();
    // 自己管理这些服务实例  在每个方法中直接使用

    // ✅ 每个租户独立的 SDK Config，key = tenantId
    private final Map<Long, com.wechat.pay.java.core.Config> sdkConfigCache = new ConcurrentHashMap<>();

    // 单例配置
    private volatile  com.wechat.pay.java.core.Config sdkConfigSingle;

    /**
     * ✅ 获取当前租户的 SDK 配置（按租户隔离）
     */
    private com.wechat.pay.java.core.Config getSdkConfigWithTenantId() {
        Long tenantId = TenantContextHolder.getTenantId();
        if (tenantId == null) {
            throw new RuntimeException("租户上下文为空，无法创建微信支付配置");
        }
        return sdkConfigCache.computeIfAbsent(tenantId, tid -> {
            try {
                log.info("【微信支付】为租户[{}]创建SDK配置", tid);
                //保留无参版（兼容其它调用方），内部委托
                // toSdkConfig内部也必须用cfg(tenantId)
//                return wechatPayConfig.toSdkConfigWithTenantId();
                // ✅ 用key的tid， ✅ 显式传入 tenantId，不依赖内部再读上下文
                return wechatPayConfig.toSdkConfigWithTenantId(tid);

            } catch (Exception e) {
                log.error("【微信支付】租户[{}]创建SDK配置失败", tid, e);
                throw new RuntimeException("创建微信支付SDK配置失败", e);
            }
        });
    }

    /**
     * 获取SDK配置（单例+双重检查锁）
     */
    private com.wechat.pay.java.core.Config getSdkConfigSingle() {
        if (sdkConfigSingle == null) {
            synchronized (this) {
                if (sdkConfigSingle == null) {
                    try {
                        log.info("【微信支付】创建SDK配置");
                        sdkConfigSingle = wechatPayConfig.toSdkConfigWithTenantId();
                        log.info("【微信支付】SDK配置创建成功");
                    } catch (Exception e) {
                        log.error("【微信支付】创建SDK配置失败", e);
                        throw new RuntimeException("创建微信支付SDK配置失败", e);
                    }
                }
            }
        }
        return sdkConfigSingle;
    }

    /**
     * 获取JSAPI服务
     */
    public JsapiService getJsapiService() {
        String key = currentTenantKey("jsapi");
        return (JsapiService) serviceCache.computeIfAbsent(key, k -> {
            try {
                log.info("【微信支付】为租户[{}]创建JSAPI服务", currentTenantId());
                return new JsapiService.Builder()
                        .config(getSdkConfigWithTenantId())
                        .build();
            } catch (Exception e) {
                log.error("【微信支付】创建JSAPI服务失败", e);
                throw new RuntimeException("创建JSAPI服务失败", e);
            }
        });
    }

    /**
     * 获取APP服务
     */
    public AppService getAppService() {
        String key = currentTenantKey("app");
        return (AppService) serviceCache.computeIfAbsent(key, k -> {

            try {
                log.info("【微信支付】为租户[{}]创建APP服务", currentTenantId());
                return new AppService.Builder()
                        .config(getSdkConfigWithTenantId())
                        .build();
            } catch (Exception e) {
                log.error("【微信支付】创建APP服务失败", e);
                throw new RuntimeException("创建APP服务失败", e);
            }
        });
    }

    /**
     * 获取H5服务
     */
    public H5Service getH5Service() {
        String key = currentTenantKey("h5");
        return (H5Service) serviceCache.computeIfAbsent(key, k -> {

            try {
                log.info("【微信支付】为租户[{}]创建H5服务", currentTenantId());
                return new H5Service.Builder()
                        .config(getSdkConfigWithTenantId())
                        .build();
            } catch (Exception e) {
                log.error("【微信支付】创建H5服务失败", e);
                throw new RuntimeException("创建H5服务失败", e);
            }
        });
    }

    /**
     * 获取退款服务
     */
    public RefundService getRefundService() {
        String key = currentTenantKey("refund");
        return (RefundService) serviceCache.computeIfAbsent(key, k -> {

            try {
                log.info("【微信支付】为租户[{}]创建退款服务", currentTenantId());
                return new RefundService.Builder()
                        .config(getSdkConfigWithTenantId())
                        .build();
            } catch (Exception e) {
                log.error("【微信支付】创建退款服务失败", e);
                throw new RuntimeException("创建退款服务失败", e);
            }
        });
    }

    // ========== 辅助方法 ==========
    private Long currentTenantId() {
        Long tenantId = TenantContextHolder.getTenantId();
        if (tenantId == null) {
            throw new RuntimeException("租户上下文为空");
        }
        return tenantId;
    }

    private String currentTenantKey(String serviceType) {
        return currentTenantId() + ":" + serviceType;
    }

    /**
     * TODO 重新加载配置（热更新）
     *      记住：YAGNI原则（You Ain't Gonna Need It）- 不要为可能不需要的功能做过度设计。先让核心支付功能稳定运行，后续需要时再扩展管理功能。
     */
    public synchronized void reloadSdkConfig() {
        Long tenantId = TenantContextHolder.getTenantId();
        log.info("【微信支付】重新加载租户[{}]配置", tenantId);
        if (tenantId != null) {
            sdkConfigCache.remove(tenantId);
            serviceCache.keySet().removeIf(k -> k.startsWith(tenantId + ":"));
        } else {
            sdkConfigCache.clear();
            serviceCache.clear();
        }
        log.info("【微信支付】配置重新加载完成");
    }
}
