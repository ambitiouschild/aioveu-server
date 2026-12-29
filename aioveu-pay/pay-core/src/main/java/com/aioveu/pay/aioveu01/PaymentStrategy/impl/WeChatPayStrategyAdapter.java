package com.aioveu.pay.aioveu01.PaymentStrategy.impl;

import com.aioveu.common.core.enums.pay.PaymentMethodEnum;
import com.aioveu.common.core.tenant.TenantContextHolder;
import com.aioveu.common.web.exception.BizException;
import com.aioveu.pay.aioveu01.PaymentStrategy.PaymentStrategy;
import com.aioveu.pay.aioveu01.converter.PayQueryResultConverter;
import com.aioveu.pay.aioveu01.service.WechatPay.service.WeChatPayService;
import com.aioveu.pay.model.aioveuPayQueryResultAdapter.PaymentStatusDTO;
import com.aioveu.pay.model.aioveuPayQueryResultAdapter.WechatPayQueryResult;
import com.aioveu.pay.model.aioveuPayment.PaymentCallbackDTO;
import com.aioveu.pay.model.aioveuPayment.PaymentParamsVO;
import com.aioveu.pay.model.aioveuPayment.RefundRequestDTO;
import com.aioveu.pay.model.aioveuPayment.request.PaymentRequestPayToTPPDTO;
import com.baomidou.mybatisplus.core.toolkit.StringUtils;
import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

/**
 * @ClassName: WeChatPayStrategyAdapter
 * @Description TODO  微信支付策略适配器 - 直接使用现有的WechatPayService
 *                      1.代码复用：直接使用现有的微信支付实现，无需重写
 *                      2.解耦：策略模式将支付逻辑与业务逻辑分离
 *                      3.扩展性：新增支付渠道只需添加新的策略实现
 *                      4.维护性：各支付渠道的实现相互独立，便于维护
 *                      5.这样设计既利用了您已经完成的微信支付实现，又提供了统一的策略接口，便于后续扩展其他支付方式。
 *
 * @Author 可我不敌可爱
 * @Author 雒世松
 * @Date 2026/2/10 23:05
 * @Version 1.0
 **/

@Slf4j
@Component("WeChatPayService")
@AllArgsConstructor
public class WeChatPayStrategyAdapter implements PaymentStrategy {

    private final WeChatPayService weChatPayService;

    private final PayQueryResultConverter payQueryResultConverter;

    @Override
    public PaymentParamsVO appPay(String paymentNo, PaymentRequestPayToTPPDTO request) {

        // ✅ 1. 先拿租户ID（按你项目实际字段）
        Long tenantIdFromRequest = request.getTenantId();
        log.info("【微信支付策略适配器】租户tenantIdFromRequest:{}",tenantIdFromRequest);

        // ✅ 租户从上下文拿（不是 request）
        Long tenantIdFromContext = TenantContextHolder.getTenantId();
        log.info("【微信支付策略适配器】租户tenantIdFromContext:{}",tenantIdFromContext);
        if (tenantIdFromContext == null) {
            throw new BizException("无法获取当前租户");
        }

        // ✅ appId：请求有就用请求的，没有就走"只校验租户"
        String appIdFromRequest = request.getAppId();
        log.info("【微信支付策略适配器】appIdFromRequest:{}",appIdFromRequest);

        // ✅ 2. 提前校验微信支付配置（关键）

        if (StringUtils.isNotBlank(appIdFromRequest)) {
            // 精确校验：租户 + appId
            if (!weChatPayService.isConfigured(tenantIdFromContext, appIdFromRequest)) {
                log.warn("【微信支付】租户tenantIdFromContext[{}] appIdFromRequest[{}]未配置微信支付，paymentNo={}",
                        tenantIdFromContext, appIdFromRequest, paymentNo);
                throw new BizException("当前租户未开通微信支付");
            }
        } else {
            // 兜底：只校验租户
            if (!weChatPayService.isConfigured(tenantIdFromContext)) {
                log.warn("【微信支付】租户tenantIdFromContext[{}]未配置微信支付，paymentNo={}", tenantIdFromContext, paymentNo);
                throw new BizException("当前租户未开通微信支付");
            }
        }

        //如果现有的 WechatPayService已经支持多种支付方式（JSAPI、APP、Native、H5），可以这样增强
        // 根据请求类型调用不同的支付方法
        PaymentMethodEnum paymentMethod = request.getPaymentMethod();
        log.info("【微信支付策略适配器】根据请求类型调用不同的支付方法paymentMethod：{}",paymentMethod);

        switch (paymentMethod) {
            case JSAPI:
                log.info("【微信支付服务接口】调用JSAPI支付（小程序/公众号）");
                log.info("【微信支付服务接口】请求OpenId：{}",request.getOpenId());
                return weChatPayService.jsapiPay(request);
            case APP:
                log.info("【微信支付服务接口】调用App支付");
                return weChatPayService.appPay(request);
            case NATIVE:
                log.info("【微信支付服务接口】调用Native支付（扫码支付）");
//                return weChatPayService.nativePay(request);
            case H5:
                log.info("【微信支付服务接口】调用H5支付");
                return weChatPayService.h5Pay(request);
            default:
                throw new IllegalArgumentException("不支持的支付类型: " + paymentMethod);
        }
    }


    @Override
    public boolean verifyCallback(PaymentCallbackDTO callback) {
        // 如果现有服务有回调验证方法，直接调用
        // 如果没有，可以在这里实现或留空
        return true; // 临时返回true，需要根据实际情况实现
    }

    @Override
    public PaymentStatusDTO queryStatus(String paymentNo) {
        // 直接调用现有的查询方法
        // ✅ 微信适配层
        WechatPayQueryResult wxResult = weChatPayService.queryPayment(paymentNo);

        // ✅ 内部统一模型
        PaymentStatusDTO statusDTO = payQueryResultConverter.wxResultToDTO(wxResult);

        return statusDTO;
    }

    @Override
    public boolean closePayment(String paymentNo) {
        // 直接调用现有的关闭订单方法
        return weChatPayService.closePayment(paymentNo);
    }

    @Override
    public com.aioveu.pay.model.aioveuPayment.RefundResultVO refund(String refundNo, RefundRequestDTO request) {
        // 直接调用现有的退款方法
        return weChatPayService.refund(request);
    }
}
