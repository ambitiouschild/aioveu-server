package com.aioveu.pay.aioveu01.service.WechatPay.config;

import com.aioveu.common.core.tenant.TenantContextHolder;
import com.aioveu.common.web.exception.BizException;
import com.aioveu.pay.aioveu01.service.WechatPay.service.PayConfigCacheService;
import com.aioveu.pay.aioveu03PayConfigWechat.model.entity.PayConfigWechat;
import com.aioveu.pay.aioveu03PayConfigWechat.service.PayConfigWechatService;
import com.baomidou.mybatisplus.core.toolkit.CollectionUtils;
import jakarta.annotation.PostConstruct;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Configuration;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * @ClassName: WechatPayConfig
 * @Description TODO 微信支付配置类  作用：读取外部配置文件，封装配置属性
 *                      你可以直接读取配置，但需要转换：
 *                      你的配置类：WeChatPayConfig（自定义的）
 *                      微信SDK需要的配置：com.wechat.pay.java.core.Config
 *                      你需要：
 *                      在 WeChatPayConfig中添加 toSdkConfig()方法
 *                      将你的配置转换为微信 SDK 需要的格式
 *                      使用转换后的配置创建支付服务
 *                      这样既保持了配置的统一管理，又满足了微信 SDK 的要求。
 *
 * @Author 可我不敌可爱
 * @Author 雒世松
 * @Date 2026/2/10 18:35
 * @Version 1.0
 **/

@Slf4j
@Configuration
public class WeChatPayConfig {

    @Autowired
    private PayConfigWechatService payConfigWechatService;

    // 换成：注入缓存抽象层
    private final PayConfigCacheService payConfigCacheService;

    /**
     * 是否启用微信支付
     */
    private boolean enabled = false;

    /**
     * 当前使用的配置
     */
    private PayConfigWechat currentConfig;

    // 配置是否已加载
    private volatile boolean initialized = false;

    // 初始化锁
    private final Object initLock = new Object();

    /**
     *   TODO 初始化配置
     *          问题根源
     *               1.@PostConstruct在应用启动时执行，此时还没有HTTP请求
     *               2.租户ID通常从请求头或Token中获取，启动时没有请求
     *               3.多租户插件在初始化时执行查询，租户ID为null
     *               在初始化时（@PostConstruct），让多租户插件忽略pay_config_wechat表的租户过滤，这样就能查询到所有租户的配置。
     */

    @Autowired
    public WeChatPayConfig(PayConfigCacheService payConfigCacheService) {
        this.payConfigCacheService = payConfigCacheService;
    }

    @PostConstruct
    public void init() {
        try {
            log.info("【WeChatPayConfig】开始初始化...");

            loadConfigFromDatabase();
            log.info("【WeChatPayConfig】初始化完成，从数据库加载配置");
        } catch (Exception e) {
            log.error("【WeChatPayConfig】从数据库加载配置失败", e);
        }
    }

    /**
     * 是否启用微信支付
     */
    public boolean isEnabled() {
        return enabled;
    }

    /**
     * 判断指定租户是否启用了微信支付（全局启用 && 该租户有配置）
     */
    public boolean isEnabled(Long tenantId) {
        if (!enabled) {
            return false;
        }
        if (tenantId == null) {
            return false;
        }
        return exists(tenantId);
    }


    /**
     * 从数据库加载配置
     */
    public synchronized void loadConfigFromDatabase() {
        try {

            TenantContextHolder.setIgnoreTenant(true);

            // 查询所有启用的微信支付配置
            List<PayConfigWechat> configs = payConfigWechatService.listEnabledConfigs();

            log.debug("【WeChatPayConfigFromSQL】查询所有启用的微信支付配置：{}",configs);

            if (CollectionUtils.isEmpty(configs)) {
                log.warn("【WeChatPayConfig】数据库中没有启用的微信支付配置");
                enabled = payConfigCacheService.size() > 0;   // 有旧缓存就算启用
                return;   // ✅ 查空不清缓存，直接返回
            }

            // 改成：先收集到Map，最后一次性 putAll
            Map<String, PayConfigWechat> newCache = new ConcurrentHashMap<>();
            // 缓存所有配置
            for (PayConfigWechat config : configs) {
                String cacheKey = buildCacheKey(config);

                if (cacheKey == null) {
                    continue;
                }
                newCache.put(cacheKey, config);
                log.info("【WeChatPayConfig】加载配置: 租户ID={}, 应用ID={}, 商户号={}",
                        config.getTenantId(), config.getAppId(), config.getMchId());
            }
            payConfigCacheService.putAll(newCache);   // ← 交给缓存层
            log.info("【WeChatPayConfig】缓存加载完成，共{}条，keys={}", payConfigCacheService.size(), payConfigCacheService.keys());

            // 设置默认配置（可以按业务规则选择，比如第一个或标记为默认的）
            currentConfig = configs.isEmpty() ? null : configs.get(0);

//            currentConfig = configs.getConfig(0);
            enabled = true;

            log.info("【WeChatPayConfig】缓存加载完成，共{}条，keys：{}",
                    payConfigCacheService.size(), payConfigCacheService.keys());

        } catch (Exception e) {
            log.error("【WeChatPayConfig】加载配置失败，保留旧缓存", e);
            // ✅ 异常也不清缓存
        }finally {
            TenantContextHolder.setIgnoreTenant(false);
        }
    }

    /**
     * 根据租户和应用获取配置 ✅ 键值过滤（现在你用的）
     */
    public PayConfigWechat getConfigByTenantIdAndAppId(Long tenantId, String appId) {

        if (tenantId == null || appId == null) {
            throw new BizException("tenantId 或 appId 不能为空");
        }

        PayConfigWechat currentConfig = payConfigCacheService.get(tenantId, appId);
        if (currentConfig == null) {
            throw new BizException(
                    "微信支付配置不存在: tenantId=" + tenantId + ", appId=" + appId
            );
        }
        return currentConfig;
    }

    /**
     * 这就是按 key 模糊匹配（前缀匹配）
     */
    public PayConfigWechat getConfigByTenantId(Long tenantId) {

        if (tenantId == null) {
            throw new BizException("tenantId 不能为空");
        }

        return payConfigCacheService.getByTenantId(tenantId)
                .stream()
                .findFirst()
                .orElseThrow(() ->
                        new BizException("租户[" + tenantId + "]未配置微信支付")
                );
    }


    /**
     * 判断租户是否配置了微信支付（只判断，不抛异常）
     */
    public boolean exists(Long tenantId) {
        return payConfigCacheService.exists(tenantId);
    }

    /**
     * 判断租户+appId是否配置了微信支付（只判断，不抛异常）
     */
    public boolean exists(Long tenantId, String appId) {
        return payConfigCacheService.exists(tenantId, appId);
    }


    /**
     * 获取默认配置
     */
    public PayConfigWechat getDefaultConfig() {
        return currentConfig;
    }

    /**
     * 刷新配置缓存
     */
    public void refreshConfig() {
        loadConfigFromDatabase();
    }

    /**
     * 构建缓存key
     */
    private String buildCacheKey(PayConfigWechat config) {

        if (config == null || config.getTenantId() == null || StringUtils.isBlank(config.getAppId())) {
            log.warn("【WeChatPayConfig】配置数据异常，跳过缓存: {}", config);
            return null;
        }

        return config.getTenantId() + ":" + config.getAppId();
    }

    // ========== 原有方法的适配 ==========
    // 以下方法保持原有接口不变，但实现改为从数据库获取

    public String getAppId() {
        return currentConfig != null ? currentConfig.getAppId() : null;
    }

    public String getMchId() {
        return currentConfig != null ? currentConfig.getMchId() : null;
    }

    public String getMchKey() {
        return currentConfig != null ? currentConfig.getMchKey() : null;
    }

    public String getApiV3Key() {
        return currentConfig != null ? currentConfig.getApiV3Key() : null;
    }

    public String getMchSerialNo() {
        return currentConfig != null ? currentConfig.getMchSerialNo() : null;
    }

    public String getPrivateKey() {
        return currentConfig != null ? currentConfig.getPrivateKey() : null;
    }

    public String getPrivateKeyPath() {
        return currentConfig != null ? currentConfig.getPrivateKeyPath() : null;
    }

    public String getWechatpayPublicKeyId() {
        return currentConfig != null ? currentConfig.getWechatpayPublicKeyId() : null;
    }

    public String getWechatpayPublicKey() {
        return currentConfig != null ? currentConfig.getWechatpayPublicKey() : null;
    }

    public String getWechatpayPublicKeyPath() {
        return currentConfig != null ? currentConfig.getWechatpayPublicKeyPath() : null;
    }

    public String getPlatformCertSerialNo() {
        return currentConfig != null ? currentConfig.getPlatformCertSerialNo() : null;
    }

    public String getPlatformCertPath() {
        return currentConfig != null ? currentConfig.getPlatformCertPath() : null;
    }

//    public String getCertPath() {
//        return currentConfig != null ? currentConfig.getCertPath() : null;
//    }

//    public String getCertPassword() {
//        return currentConfig != null ? currentConfig.getCertPassword() : null;
//    }

    public String getApiDomain() {
        return currentConfig != null && StringUtils.isNotBlank(currentConfig.getApiDomain())
                ? currentConfig.getApiDomain()
                : "https://api.mch.weixin.qq.com";
    }

    public String getNotifyUrl() {
        return currentConfig != null ? currentConfig.getNotifyUrl() : null;
    }

    public String getRefundNotifyUrl() {
        return currentConfig != null ? currentConfig.getRefundNotifyUrl() : null;
    }

    public Integer isSandbox() {
        return currentConfig != null && currentConfig.getSandbox() != null
                ? currentConfig.getSandbox()
                : 0;
    }

    public String getSignType() {
        return currentConfig != null && StringUtils.isNotBlank(currentConfig.getSignType())
                ? currentConfig.getSignType()
                : "RSA";
    }

    public CertStoreType getCertStoreType() {
        if (currentConfig == null || StringUtils.isBlank(currentConfig.getCertStoreType())) {
            return CertStoreType.FILE;
        }
        return CertStoreType.valueOf(currentConfig.getCertStoreType());
    }

    public int getConnectTimeout() {
        return currentConfig != null && currentConfig.getConnectTimeout() != null
                ? currentConfig.getConnectTimeout()
                : 10;
    }

    public int getReadTimeout() {
        return currentConfig != null && currentConfig.getReadTimeout() != null
                ? currentConfig.getReadTimeout()
                : 10;
    }

//    public String getProxyHost() {
//        return currentConfig != null ? currentConfig.getProxyHost() : null;
//    }

//    public Integer getProxyPort() {
//        return currentConfig != null ? currentConfig.getProxyPort() : null;
//    }

    public Integer isAutoDownloadCert() {
        return currentConfig != null && currentConfig.getAutoDownloadCert() != null
                ? currentConfig.getAutoDownloadCert()
                : 1;
    }

    public Map<String, PaymentConfig> getPaymentMethods() {
        // 这里可以根据业务需求从数据库加载支付方式配置
        Map<String, PaymentConfig> paymentMethods = new HashMap<>();
        if (currentConfig != null) {
            // 可以根据数据库中的配置构建paymentMethods
            // 例如：paymentMethods.put("JSAPI", new PaymentConfig());
        }
        return paymentMethods;
    }

    /**
     * 证书存储方式
     */
    public enum CertStoreType {
        FILE,   // 文件存储
        STRING, // 字符串存储
        CLOUD   // 云存储
    }

    /**
     * 支付方式配置类
     */
    @Data
    public static class PaymentConfig {
        private String appId;
        private String mchId;
        private boolean enabled = true;
    }

    /**
     * 转换为微信支付SDK需要的Config
     */
    public com.wechat.pay.java.core.Config toSdkConfigWithTenantId(Long tenantId) {

        if (tenantId == null) {
            throw new BizException("租户上下文为空");
        }
        // 用传入的tenantId
        PayConfigWechat currentConfig = getConfigByTenantId(tenantId);

        try {
            if (currentConfig == null) {
                throw new RuntimeException("【WeChatPayConfig】微信支付配置未初始化");
            }

            log.debug("【WeChatPayConfig】currentConfig创建SDK配置，currentConfig商户号: {}, currentConfig应用ID: {}",
                    currentConfig.getMchId(), currentConfig.getAppId());

            // 验证必要参数 ✅ 校验用 currentConfig
            if (StringUtils.isEmpty(currentConfig.getMchSerialNo())) {
                throw new IllegalArgumentException("【WeChatPayConfig】商户证书序列号(mch-serial-no)不能为空");
            }

            String privateKey = currentConfig.getPrivateKey();
            if (StringUtils.isBlank(privateKey)) {
                throw new IllegalArgumentException("【WeChatPayConfig】商户私钥不能为空");
            }

            log.debug("【WeChatPayConfig】私钥内容（前100字符）: {}",
                    privateKey.substring(0, Math.min(100, privateKey.length())));

            // 验证私钥格式
            validatePrivateKey(privateKey);

            // 创建配置
            // ✅ build 全部用 currentConfig，不要用 getMchId()/getPrivateKey() 这些成员getter
            return new com.wechat.pay.java.core.RSAPublicKeyConfig.Builder()
                    .merchantId(currentConfig.getMchId())     // 商户号
                    .privateKey(currentConfig.getPrivateKey())   // 商户私钥
                    .publicKeyId(currentConfig.getWechatpayPublicKeyId())         // 公钥ID
                    .publicKey(currentConfig.getWechatpayPublicKey())    // 公钥
                    .merchantSerialNumber(currentConfig.getMchSerialNo())  // 商户证书序列号
                    .apiV3Key(currentConfig.getApiV3Key())   // apiV3Key
                    .build();

        } catch (Exception e) {
            log.error("【WeChatPayConfig】创建SDK配置失败", e);
            throw new RuntimeException("【WeChatPayConfig】创建微信支付SDK配置失败", e);
        }
    }

    /**
     * 转换为微信支付SDK需要的Config
     */
    public com.wechat.pay.java.core.Config toSdkConfigWithTenantId() {


        // 1. 从上下文拿租户
        Long tenantId = TenantContextHolder.getTenantId();
        if (tenantId == null) {
            throw new BizException("租户上下文为空");
        }

        // 2. 从缓存里按 tenantId 过滤（你只要第一个匹配）
        // 遍历 value，按 tenantId 字段过滤
//        PayConfigWechat currentConfig = configCache.values().stream()
//                .filter(c -> tenantId.equals(c.getTenantId()))
//                .findFirst()
//                .orElseThrow(() ->
//                        new BizException("租户[" + tenantId + "]未配置微信支付"));


//        PayConfigWechat currentConfig = getConfig(tenantId, appId);
        PayConfigWechat currentConfig = getConfigByTenantId(tenantId);

        try {
            if (currentConfig == null) {
                throw new RuntimeException("【WeChatPayConfig】微信支付配置未初始化");
            }

            log.debug("【WeChatPayConfig】currentConfig创建SDK配置，currentConfig商户号: {}, currentConfig应用ID: {}",
                    currentConfig.getMchId(), currentConfig.getAppId());

            // 验证必要参数 ✅ 校验用 currentConfig
            if (StringUtils.isEmpty(currentConfig.getMchSerialNo())) {
                throw new IllegalArgumentException("【WeChatPayConfig】商户证书序列号(mch-serial-no)不能为空");
            }

            String privateKey = currentConfig.getPrivateKey();
            if (StringUtils.isBlank(privateKey)) {
                throw new IllegalArgumentException("【WeChatPayConfig】商户私钥不能为空");
            }

            log.debug("【WeChatPayConfig】私钥内容（前100字符）: {}",
                    privateKey.substring(0, Math.min(100, privateKey.length())));

            // 验证私钥格式
            validatePrivateKey(privateKey);

            // 创建配置
            // ✅ build 全部用 currentConfig，不要用 getMchId()/getPrivateKey() 这些成员getter
            return new com.wechat.pay.java.core.RSAPublicKeyConfig.Builder()
                    .merchantId(currentConfig.getMchId())     // 商户号
                    .privateKey(currentConfig.getPrivateKey())   // 商户私钥
                    .publicKeyId(currentConfig.getWechatpayPublicKeyId())         // 公钥ID
                    .publicKey(currentConfig.getWechatpayPublicKey())    // 公钥
                    .merchantSerialNumber(currentConfig.getMchSerialNo())  // 商户证书序列号
                    .apiV3Key(currentConfig.getApiV3Key())   // apiV3Key
                    .build();

        } catch (Exception e) {
            log.error("【WeChatPayConfig】创建SDK配置失败", e);
            throw new RuntimeException("【WeChatPayConfig】创建微信支付SDK配置失败", e);
        }
    }

    /**
     * 验证配置完整性
     */
    public void validateConfig() {
        List<String> errors = new ArrayList<>();

        if (currentConfig == null) {
            errors.add("【WeChatPayConfig】微信支付配置未初始化");
        } else {
            if (StringUtils.isBlank(currentConfig.getMchId())) {
                errors.add("【WeChatPayConfig】商户号(mchId)不能为空");
            }
            if (StringUtils.isBlank(currentConfig.getAppId())) {
                errors.add("【WeChatPayConfig】应用ID(appId)不能为空");
            }
            if (StringUtils.isBlank(currentConfig.getApiV3Key())) {
                errors.add("【WeChatPayConfig】APIv3密钥(apiV3Key)不能为空");
            }
            if (StringUtils.isBlank(currentConfig.getMchSerialNo())) {
                errors.add("【WeChatPayConfig】商户证书序列号(mchSerialNo)不能为空");
            }
            if (StringUtils.isBlank(currentConfig.getPrivateKey())) {
                errors.add("【WeChatPayConfig】私钥(privateKey)不能为空");
            }

            // 检查微信支付公钥
            if (StringUtils.isBlank(currentConfig.getWechatpayPublicKeyId())) {
                log.warn("【WeChatPayConfig】微信支付公钥ID未配置，将使用平台证书模式");
            }
        }

        if (!errors.isEmpty()) {
            String errorMsg = "微信支付配置错误:\n" + String.join("\n", errors);
            log.error(errorMsg);
            throw new IllegalArgumentException(errorMsg);
        }

        log.info("【WeChatPayConfig】✅ 微信支付配置验证通过");
    }

    /**
     * 验证私钥格式
     */
    private void validatePrivateKey(String privateKey) {
        if (StringUtils.isBlank(privateKey)) {
            throw new RuntimeException("【WeChatPayConfig】私钥内容为空");
        }

        // 检查是否包含必要的标记
        /*
        * 方案A（推荐，与SDK保持一致）：
        * 完全移除对BEGIN PRIVATE KEY的检查。因为最终使用私钥的是官方SDK，它不需要这个标记。
        * */

//        if (!privateKey.contains("-----BEGIN PRIVATE KEY-----")) {
//            throw new RuntimeException("【WeChatPayConfig】私钥格式错误：缺少 BEGIN PRIVATE KEY 标记");
//        }
//
//        if (!privateKey.contains("-----END PRIVATE KEY-----")) {
//            throw new RuntimeException("【WeChatPayConfig】私钥格式错误：缺少 END PRIVATE KEY 标记");
//        }
//
//        // 检查是否是 PKCS#8 格式
//        if (privateKey.contains("-----BEGIN RSA PRIVATE KEY-----")) {
//            throw new RuntimeException("【WeChatPayConfig】私钥格式错误：检测到PKCS#1格式，需要PKCS#8格式");
//        }

        log.debug("【WeChatPayConfig】私钥格式验证通过，长度: {}", privateKey.length());
    }

    /**
     * 清理私钥内容
     */
    private String cleanPrivateKey(String privateKey) {
        if (StringUtils.isBlank(privateKey)) {
            return privateKey;
        }

        // 移除可能的BOM
        privateKey = privateKey.replace("\uFEFF", "");

        // 确保正确的换行符
        privateKey = privateKey.replace("\r\n", "\n");

        // 确保头尾标记正确
        if (!privateKey.startsWith("-----BEGIN PRIVATE KEY-----")) {
            privateKey = "-----BEGIN PRIVATE KEY-----\n" + privateKey;
        }

        if (!privateKey.endsWith("-----END PRIVATE KEY-----\n")) {
            if (!privateKey.endsWith("-----END PRIVATE KEY-----")) {
                privateKey = privateKey + "\n-----END PRIVATE KEY-----";
            } else {
                privateKey = privateKey + "\n";
            }
        }

        return privateKey;
    }


}
