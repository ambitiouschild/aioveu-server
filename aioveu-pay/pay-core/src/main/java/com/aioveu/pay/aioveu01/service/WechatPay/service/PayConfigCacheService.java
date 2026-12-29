package com.aioveu.pay.aioveu01.service.WechatPay.service;


/**
 * @ClassName PayConfigCacheService
 * @Description: TODO 支付配置缓存抽象层
 * @Author aioveus
 * @Author 可我不敌可爱
 * @Creed: Talk is cheap,show me the code
 * @Date 2026/12/29 15:46
 * @Version: 1.0
 **/

import com.aioveu.pay.aioveu03PayConfigWechat.model.entity.PayConfigWechat;

import java.util.List;
import java.util.Map;

/**
 * 支付配置缓存抽象层
 * 现在：LocalPayConfigCache（本地内存）
 * 将来：RedisPayConfigCache（Redis），业务代码零改动
 */

public interface PayConfigCacheService {

    /** 按 租户+appId 精确取 */
    PayConfigWechat get(Long tenantId, String appId);

    /** 按租户取全部（一个租户可能有多个appId） */
    List<PayConfigWechat> getByTenantId(Long tenantId);

    /** 判断租户是否存在配置 */
    boolean exists(Long tenantId);

    /** 判断租户+appId是否存在配置 */
    boolean exists(Long tenantId, String appId);

    /** 全量覆盖（启动时/刷新时调用） */
    void putAll(Map<String, PayConfigWechat> configMap);

    /** 清空全部 */
    void clear();

    /** 按租户清空（热更新单个租户） */
    void evictByTenantId(Long tenantId);

    /** 当前缓存条数（日志/监控用） */
    int size();

    /** 当前所有key（调试用） */
    java.util.Set<String> keys();
}
