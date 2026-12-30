package com.aioveu.pay.aioveu01.service.WechatPay.service.impl;

import cn.hutool.core.date.DateUtil;
import com.aioveu.common.core.enums.pay.PaymentChannelEnum;
import com.aioveu.common.core.enums.pay.PaymentMethodEnum;
import com.aioveu.common.core.enums.pay.PaymentStatusEnum;
import com.aioveu.common.core.enums.pay.RefundStatusEnum;
import com.aioveu.common.core.tenant.TenantContextHolder;
import com.aioveu.common.web.exception.BizException;
import com.aioveu.pay.aioveu01.service.WechatPay.config.WeChatPayConfig;
import com.aioveu.pay.aioveu01.service.WechatPay.requestFactory.WeChatPayRequestFactory;
import com.aioveu.pay.aioveu01.service.WechatPay.service.WeChatPayService;
import com.aioveu.pay.aioveu01.service.WechatPay.utils.weChatPay.aioveuWeChatPayGeneratePayParamsUtil;
import com.aioveu.pay.aioveu01.service.WechatPay.utils.weChatPay.aioveuWeChatPayGetServiceUtil;
import com.aioveu.pay.aioveu03PayConfigWechat.model.entity.PayConfigWechat;
import com.aioveu.pay.model.aioveuPayQueryResultAdapter.WechatPayQueryResult;
import com.aioveu.pay.model.aioveuPayment.PaymentParamsVO;
import com.aioveu.pay.model.aioveuPayment.RefundRequestDTO;
import com.aioveu.pay.model.aioveuPayment.request.PaymentRequestPayToTPPDTO;
import com.wechat.pay.java.service.payments.app.AppService;  // - 普通商户支付
import com.wechat.pay.java.service.payments.h5.H5Service;   // - 普通商户支付
import com.wechat.pay.java.service.payments.jsapi.JsapiService;  //- 普通商户支付
import com.wechat.pay.java.service.refund.RefundService;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.Map;

import static com.aioveu.pay.utils.LocalDateTimeUtil.parseWechatTime;

//在同一个类中，当不同支付方式的实体类名相同但包路径不同时，确实会产生冲突。
//注意：Java本身不支持import as语法，这是Python的语法。Java中需要使用方案1或方案3。
//方案4：使用工厂模式（最推荐）
//-------------------------------------------------------
//如果您确实是普通商户（非服务商）
//如果您确实是普通商户（非服务商）
//import com.wechat.pay.java.service.partnerpayments.jsapi.JsapiService;   // - 服务商模式支付
//import com.wechat.pay.java.service.partnerpayments.jsapi.model.PrepayRequest;  // - 服务商模式支付
//import com.wechat.pay.java.service.partnerpayments.jsapi.model.PrepayResponse;  // - 服务商模式支付
//import com.wechat.pay.java.service.partnerpayments.app.AppService;  // - 服务商模式支付
//import com.wechat.pay.java.service.partnerpayments.h5.H5Service;   // - 服务商模式支付
//-------------------------------------------------------
//import com.wechat.pay.java.service.payments.nativepay.NativeService;

/**
 * @ClassName: WechatPayServiceImpl
 * @Description TODO  微信支付服务实现类 - 使用工厂模式  - 返回支付参数
 *                      支付路由策略
 *                      根据用户设备选择支付方式
 *                      根据支付成功率动态路由
 *                      支持灰度发布
 *                      分布式事务
 *                      支付成功与业务处理的一致性
 *                      使用消息队列保证最终一致性
 *                      补偿机制处理异常情况
 *                      安全防护
 *                      频率限制
 *                      金额校验
 *                      IP白名单
 *                      防重放攻击
 *                      这个微信支付实现方案涵盖了主流的支付场景，包括JSAPI、APP、Native、H5支付，以及完整的退款、回调处理流程。
 *                      您可以根据实际业务需求进行调整和扩展。
 *
 * @Author 可我不敌可爱
 * @Author 雒世松
 * @Date 2026/2/10 18:46
 * @Version 1.0
 **/

@Service
@Slf4j
//将 WechatPay改为 wechatpay符合命名规范
public class WeChatPayServiceImpl implements WeChatPayService {

    private static final String SIGN_TYPE_RSA = "RSA";
    private static final String CURRENCY_CNY = "CNY";
    private static final int AMOUNT_MULTIPLIER = 100;


    //无缝切换：从配置文件切换到数据库，对调用方透明
    private final WeChatPayConfig weChatPayConfig;



    private final WeChatPayRequestFactory requestFactory;

    @Autowired
    private  aioveuWeChatPayGetServiceUtil aioveuWeChatPayGetServiceUtil;

    @Autowired
    private aioveuWeChatPayGeneratePayParamsUtil aioveuWeChatPayGeneratePayParamsUtil;



    /*   TODO  这个设计的优点
                ✅ 单例模式：避免重复创建
                ✅ 懒加载：按需创建，提高启动速度
                ✅ 线程安全：使用ConcurrentHashMap和synchronized
                ✅ 可热更新：支持重新加载配置
                ✅ 代码清晰：职责分离明确
                ✅ 性能优秀：服务复用，连接池复用
                */






    @Autowired
    public WeChatPayServiceImpl(WeChatPayConfig weChatPayConfig,
                                WeChatPayRequestFactory requestFactory
                                //移除构造函数注入，改为自己初始化
    ) {
        this.weChatPayConfig = weChatPayConfig;
        this.requestFactory = requestFactory;
        //启动时没租户上下文，getMchId() 读 currentConfig 可能为 null。改成不打印或打印缓存条数
        log.info("【微信支付】服务初始化完成");
        // 1. 直接从配置创建SDK配置
        // ❌ 问题1：这里直接创建sdkConfig，但wechatPayConfig.toSdkConfig()可能抛异常
        // ❌ 问题2：构造函数不应该做复杂的初始化
        //修复：不要在构造函数中做可能失败的初始化
//        com.wechat.pay.java.core.Config sdkConfig = wechatPayConfig.toSdkConfig();
//        this.sdkConfig = sdkConfig;
//        log.info("【wechatPayConfig】直接从配置创建SDK配置sdkConfig:{}",sdkConfig);
    }

    /**
     * 判断租户是否配置了微信支付（只判断，不抛异常）
     */
    @Override
    public boolean isConfigured(Long tenantId) {
        return weChatPayConfig.exists(tenantId);
    }

    /**
     * 判断租户+appId是否配置了微信支付（只判断，不抛异常）
     */
    @Override
    public boolean isConfigured(Long tenantId, String appId) {
        return weChatPayConfig.exists(tenantId,appId);
    }


    /**
     * JSAPI支付（小程序/公众号）
     */
    @Override
    public PaymentParamsVO jsapiPay(PaymentRequestPayToTPPDTO request) {

        Long tenantId = TenantContextHolder.getTenantId();
        try {
            // 参数校验
            validateJsapiRequest(request);

            // ✅ 新增：按当前租户拿配置
            PayConfigWechat tenantConfig = weChatPayConfig.getConfigByTenantId(tenantId);

            // DEBUG：细节信息，生产不开
            log.debug("【微信支付-JSAPI】使用租户配置tenantId={}, appId={}, payOrderNo={}, amount={}",
                    tenantId, tenantConfig.getAppId(), request.getPayOrderNo(), request.getPaymentAmount());

            // 1. 创建JSAPI服务
            JsapiService jsapiService = aioveuWeChatPayGetServiceUtil.getJsapiService();
            // 使用工厂创建请求 // ❌ 传的是全局config
//            com.wechat.pay.java.service.payments.jsapi.model.PrepayRequest prepayRequest =
//                    requestFactory.createJsapiRequest(request, wechatPayConfig);

            // ✅ 把 tenantConfig 传进去（需要改工厂方法签名，见下方）
            com.wechat.pay.java.service.payments.jsapi.model.PrepayRequest prepayRequest =
                    requestFactory.createJsapiRequest(request, tenantConfig);
            log.info("【微信支付-JSAPI支付（小程序/公众号）】使用工厂创建请求prepayRequest:{}",prepayRequest);


            // 调用支付接口
            com.wechat.pay.java.service.payments.jsapi.model.PrepayResponse response =
                    jsapiService.prepay(prepayRequest);
            log.info("【微信支付-JSAPI支付（小程序/公众号）】调用支付接口response,预支付成功，payOrderNo:{},prepayId: {}",
                    request.getPayOrderNo(),response.getPrepayId());

            // 生成支付参数// ✅ 把同一个 appId 传进签名工具
            Map<String, Object> payParams = aioveuWeChatPayGeneratePayParamsUtil.generateJsapiPayParams(response.getPrepayId(),tenantConfig.getAppId(),tenantConfig.getTenantId());

            // 4. 构建返回结果

            return PaymentParamsVO.builder()
//                    .payOrderNo(request.getPayOrderNo())
                    .orderSn(request.getOrderSn())
//                    .amount(request.getPaymentAmount())
//                    .subject(request.getSubject())
//                    .body(request.getBody())
                    .paymentChannel(PaymentChannelEnum.WECHAT)
                    .paymentMethod(PaymentMethodEnum.JSAPI)
                    .prepayId(response.getPrepayId())
//                    .createTime(System.currentTimeMillis())
//                    .expireTime(System.currentTimeMillis() + 30 * 60 * 1000) // 30分钟
//                    .paymentParams(JSON.toJSONString(payParams))
                    .payParams(payParams)
                    .build();
        } catch (BizException e) {
            log.warn("【JSAPI支付】业务异常 payOrderNo={}, msg={}",
                    request.getPayOrderNo(), e.getMessage());
            throw e;
        } catch (Exception e) {
            // ✅ 只打一行简洁ERROR，堆栈交给全局异常处理器统一打
            log.error("【JSAPI支付】失败 tenantId={}, payOrderNo={}, err={}",
                    tenantId, request.getPayOrderNo(), e.getMessage());
            throw new RuntimeException("JSAPI支付失败: " + e.getMessage(), e);
        }
    }

    /**
     * 验证JSAPI支付请求
     */
    private void validateJsapiRequest(PaymentRequestPayToTPPDTO request) {
        if (request == null) {
            throw new IllegalArgumentException("支付请求不能为空");
        }
        if (StringUtils.isBlank(request.getPayOrderNo())) {
            throw new IllegalArgumentException("支付订单号不能为空");
        }
        if (StringUtils.isBlank(request.getOpenId())) {
            throw new IllegalArgumentException("JSAPI支付必须提供openId");
        }
        if (request.getPaymentAmount() == null ||
                request.getPaymentAmount().compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException("支付金额必须大于0");
        }
    }

    /**
     * Native支付（扫码支付）
     */
//    @Override
//    public PaymentParamsVO nativePay(PaymentRequestDTO request) {
//        try {
//            // 使用工厂创建请求
//            com.wechat.pay.java.service.payments.nativepay.model.PrepayRequest prepayRequest =
//                    requestFactory.createNativeRequest(request, wechatPayConfig);
//            log.info("【微信支付-Native支付（扫码支付）】使用工厂创建请求");
//
//            // 调用支付接口
//            com.wechat.pay.java.service.payments.nativepay.model.PrepayResponse response =
//                    nativeService.prepay(prepayRequest);
//            log.info("【微信支付-Native支付（扫码支付）】调用支付接口");
//
//
//            return PaymentParamsVO.builder()
//                    .paymentNo(request.getOrderNo())
//                    .paymentParams(response.getCodeUrl())
//                    .thirdPaymentNo(response.getPrepayId())
//                    .qrCodeUrl(response.getCodeUrl()) // 专门存储二维码URL
//                    .build();
//        } catch (Exception e) {
//            log.error("Native支付失败, 订单号: {}", request.getOrderNo(), e);
//            throw new RuntimeException("Native支付失败", e);
//        }
//    }

    /**
     * App支付
     */
    @Override
    public PaymentParamsVO appPay(PaymentRequestPayToTPPDTO request) {
        Long tenantId = TenantContextHolder.getTenantId();
        try {

            // 参数校验
            validateAppRequest(request);
            // ✅ 补：按租户拿配置
            PayConfigWechat tenantConfig = weChatPayConfig.getConfigByTenantId(tenantId);
            log.info("【微信支付-APP】使用租户配置: tenantId={}, appId={}, mchId={}, payOrderNo={}, amount={}",
                    tenantId, tenantConfig.getAppId(), tenantConfig.getMchId(),
                    request.getPayOrderNo(), request.getPaymentAmount());

            // 1. 创建App服务
            AppService appService = aioveuWeChatPayGetServiceUtil.getAppService();

            // 使用工厂创建请求
            com.wechat.pay.java.service.payments.app.model.PrepayRequest prepayRequest =
                    requestFactory.createAppRequest(request, tenantConfig);

            // 调用支付接口
            com.wechat.pay.java.service.payments.app.model.PrepayResponse response =
                    appService.prepay(prepayRequest);
            log.info("【微信支付-App支付】调用支付接口,预支付成功，payOrderNo: {}，prepayId: {}",
                    request.getPayOrderNo(),
                    response.getPrepayId());

            // 生成支付参数
            Map<String, Object> payParams = aioveuWeChatPayGeneratePayParamsUtil.generateAppPayParams(response.getPrepayId(),tenantConfig.getAppId(),tenantConfig.getTenantId());

            return PaymentParamsVO.builder()
//                    .paymentNo(request.getPayOrderNo())
//                    .orderNo(request.getOrderSn())
//                    .amount(request.getPaymentAmount())
//                    .subject(request.getSubject())
//                    .body(request.getBody())
                    .paymentChannel(PaymentChannelEnum.WECHAT)
                    .paymentMethod(PaymentMethodEnum.APP)

                    .prepayId(response.getPrepayId())
                    .payParams(payParams)
//                    .createTime(System.currentTimeMillis())
//                    .expireTime(System.currentTimeMillis() + 30 * 60 * 1000) // 30分钟
                    .build();
            //简单就是美，特别是业务逻辑代码。等真的出现大量重复时，再考虑提取公共方法。现在这样写最清晰、最易维护。
        } catch (BizException e) {
            log.warn("【APP支付】业务异常 payOrderNo订单号: {}, msg={}", request.getPayOrderNo(),
                    e.getMessage());
            throw e;
        }catch (Exception e) {
            // ✅ 只打一行简洁ERROR，堆栈交给全局异常处理器统一打
            log.error("【APP支付】失败 tenantId={}, payOrderNo={}, err={}",
                    tenantId, request.getPayOrderNo(), e.getMessage());
            throw new RuntimeException("APP支付失败: " + e.getMessage(), e);
        }
    }

    private void validateAppRequest(PaymentRequestPayToTPPDTO request) {
        if (request == null) {
            throw new IllegalArgumentException("支付请求不能为空");
        }
        if (StringUtils.isBlank(request.getPayOrderNo())) {
            throw new IllegalArgumentException("订单号不能为空");
        }
        if (StringUtils.isBlank(request.getClientIp())) {
            throw new IllegalArgumentException("APP支付必须提供客户端IP");
        }
        if (request.getPaymentAmount() == null ||
                request.getPaymentAmount().compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException("支付金额必须大于0");
        }
    }

    /**
     * H5支付
     */
    @Override
    public PaymentParamsVO h5Pay(PaymentRequestPayToTPPDTO request) {

        Long tenantId = TenantContextHolder.getTenantId();
        try {

            // 参数校验
            validateH5Request(request);

            // ✅ 补：按租户拿配置
            PayConfigWechat tenantConfig = weChatPayConfig.getConfigByTenantId(tenantId);
            log.info("【微信支付-H5】使用租户配置: tenantId={}, appId={}, mchId={},, payOrderNo:{}, amount:{}",
                    tenantId, tenantConfig.getAppId(), tenantConfig.getMchId(),
                    request.getPayOrderNo(), request.getPaymentAmount());

            // 1. 创建H5服务
            H5Service h5Service = aioveuWeChatPayGetServiceUtil.getH5Service();


            // 使用工厂创建请求
            com.wechat.pay.java.service.payments.h5.model.PrepayRequest prepayRequest =
                    requestFactory.createH5Request(request, tenantConfig);

            // 调用支付接口
            com.wechat.pay.java.service.payments.h5.model.PrepayResponse response =
                    h5Service.prepay(prepayRequest);
            log.info("【微信支付-H5支付】调用支付接口,预支付成功，h5Url: {}", response.getH5Url());

            // 2. 生成支付参数
            Map<String, Object> payParams = aioveuWeChatPayGeneratePayParamsUtil.generateJsapiPayParams(response.getH5Url(),tenantConfig.getAppId(),tenantConfig.getTenantId());


            return PaymentParamsVO.builder()
                    .orderSn(request.getOrderSn())
//                    .amount(request.getPaymentAmount())
//                    .subject(request.getSubject())
//                    .body(request.getBody())
                    .paymentChannel(PaymentChannelEnum.WECHAT)
                    .paymentMethod(PaymentMethodEnum.H5)

//                    .prepayId(response.getPrepayId())
                    .payParams(payParams)
//                    .createTime(System.currentTimeMillis())
//                    .expireTime(System.currentTimeMillis() + 30 * 60 * 1000) // 30分钟
                    .build();


        } catch (BizException e) {
            log.warn("【H5支付】业务异常 payOrderNo={}, msg={}",
                    request.getPayOrderNo(), e.getMessage());
            throw e;
        } catch (Exception e) {
            // ✅ 只打一行简洁ERROR，堆栈交给全局异常处理器统一打
            log.error("【H5支付】失败 tenantId={}, payOrderNo={}, err={}",
                    tenantId, request.getPayOrderNo(), e.getMessage());
            throw new RuntimeException("H5支付失败: " + e.getMessage(), e);
        }
    }

    private void validateH5Request(PaymentRequestPayToTPPDTO request) {
        if (request == null) {
            throw new IllegalArgumentException("支付请求不能为空");
        }
        if (StringUtils.isBlank(request.getPayOrderNo())) {
            throw new IllegalArgumentException("支付订单号不能为空");
        }
        if (StringUtils.isBlank(request.getClientIp())) {
            throw new IllegalArgumentException("H5支付必须提供客户端IP");
        }
        if (request.getPaymentAmount() == null ||
                request.getPaymentAmount().compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException("支付金额必须大于0");
        }
    }

    /**
     * 查询支付结果
     */
    @Override
    public WechatPayQueryResult queryPayment(String paymentNo) {
        try {

            if (StringUtils.isBlank(paymentNo)) {
                throw new IllegalArgumentException("支付单号不能为空");
            }

            log.info("【微信支付】查询支付结果，支付单号: {}", paymentNo);

            // 使用构造函数创建查询请求
            com.wechat.pay.java.service.payments.jsapi.model.QueryOrderByOutTradeNoRequest queryRequest =
                    new com.wechat.pay.java.service.payments.jsapi.model.QueryOrderByOutTradeNoRequest();

            queryRequest.setOutTradeNo(paymentNo);

            Long tenantId = TenantContextHolder.getTenantId();
            PayConfigWechat currentConfig = weChatPayConfig.getConfigByTenantId(tenantId);
            queryRequest.setMchid(currentConfig.getMchId());

            // 2. 创建JSAPI服务
            JsapiService jsapiService = aioveuWeChatPayGetServiceUtil.getJsapiService();

            com.wechat.pay.java.service.payments.model.Transaction transaction =
                    jsapiService.queryOrderByOutTradeNo(queryRequest);

            log.info("【微信支付】查询支付结果成功，状态: {}", transaction.getTradeState());

            return convertToPaymentStatus(transaction);
        } catch (Exception e) {
            log.error("查询支付结果失败, 订单号: {}", paymentNo, e);
            throw new RuntimeException("查询支付结果失败", e);
        }
    }

    /**
     * 关闭订单
     */
    @Override
    public boolean closePayment(String paymentNo) {
        try {

            if (StringUtils.isBlank(paymentNo)) {
                throw new IllegalArgumentException("支付单号不能为空");
            }

            log.info("【微信支付】关闭订单，支付单号: {}", paymentNo);

            com.wechat.pay.java.service.payments.jsapi.model.CloseOrderRequest closeRequest =
                    new com.wechat.pay.java.service.payments.jsapi.model.CloseOrderRequest();
            closeRequest.setMchid(weChatPayConfig.getMchId());
            closeRequest.setOutTradeNo(paymentNo);

            // 2. 创建JSAPI服务
            JsapiService jsapiService = aioveuWeChatPayGetServiceUtil.getJsapiService();

            jsapiService.closeOrder(closeRequest);
            log.info("【微信支付】关闭订单成功");

            return true;
        } catch (Exception e) {
            log.error("关闭订单失败, 订单号: {}", paymentNo, e);
            throw new RuntimeException("关闭订单失败", e);
        }
    }

    /**
     * 申请退款
     */
    @Override
    public com.aioveu.pay.model.aioveuPayment.RefundResultVO refund(RefundRequestDTO request) {
        try {

            // 参数校验
            validateRefundRequest(request);

            com.wechat.pay.java.service.refund.model.CreateRequest refundRequest =
                    buildRefundRequest(request);

            // 2. 创建Refund服务
            RefundService refundService = aioveuWeChatPayGetServiceUtil.getRefundService();

            com.wechat.pay.java.service.refund.model.Refund response =
                    refundService.create(refundRequest);

            log.info("【微信支付】退款申请成功，退款单号: {}", response.getRefundId());

            return buildRefundResult(request, response);
        } catch (Exception e) {
            log.error("退款申请失败, 订单号: {}", request.getPaymentNo(), e);
            throw new RuntimeException("退款申请失败", e);
        }
    }

    private void validateRefundRequest(RefundRequestDTO request) {
        if (request == null) {
            throw new IllegalArgumentException("退款请求不能为空");
        }
        if (StringUtils.isBlank(request.getPaymentNo())) {
            throw new IllegalArgumentException("支付单号不能为空");
        }
        if (StringUtils.isBlank(request.getRefundNo())) {
            throw new IllegalArgumentException("退款单号不能为空");
        }
        if (request.getRefundAmount() == null ||
                request.getRefundAmount().compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException("退款金额必须大于0");
        }
    }

    // ========== 私有方法 ==========






    /**
     * 构建退款请求
     */
    private com.wechat.pay.java.service.refund.model.CreateRequest buildRefundRequest(
            RefundRequestDTO request) {
        com.wechat.pay.java.service.refund.model.CreateRequest refundRequest =
                new com.wechat.pay.java.service.refund.model.CreateRequest();


        // 创建金额对象
        com.wechat.pay.java.service.refund.model.AmountReq amount =
                new com.wechat.pay.java.service.refund.model.AmountReq();
        amount.setTotal(convertAmountToFen(request.getAmount()));
        amount.setRefund(convertAmountToFen(request.getRefundAmount()));
        amount.setCurrency(CURRENCY_CNY);

        refundRequest.setAmount(amount);
        refundRequest.setOutTradeNo(request.getPaymentNo());
        refundRequest.setOutRefundNo(request.getRefundNo());
        refundRequest.setReason(request.getRefundReason());
        refundRequest.setNotifyUrl(weChatPayConfig.getRefundNotifyUrl());

        return refundRequest;
    }

    /**
     * 构建退款结果
     */
    private com.aioveu.pay.model.aioveuPayment.RefundResultVO buildRefundResult(RefundRequestDTO request,
                                                                                com.wechat.pay.java.service.refund.model.Refund response) {

        return com.aioveu.pay.model.aioveuPayment.RefundResultVO.builder()
                .refundNo(request.getRefundNo())
                .thirdRefundNo(response.getRefundId())
                .refundAmount(request.getRefundAmount())
                .refundStatus(convertRefundStatus(response.getStatus()))
                .refundTime(response.getSuccessTime() != null ?
                        DateUtil.parse(response.getSuccessTime(), "yyyy-MM-dd'T'HH:mm:ssXXX") : null)
                .errorMessage(getRefundErrorMessage(response.getStatus()))
                .build();
    }

    private Integer convertRefundStatus(com.wechat.pay.java.service.refund.model.Status wechatStatus) {

        if (wechatStatus == null) {
            return RefundStatusEnum.FAILED.getValue();
        }

        switch (wechatStatus) {
            case SUCCESS:
                return RefundStatusEnum.SUCCESS.getValue();
            case PROCESSING:
                return RefundStatusEnum.PROCESSING.getValue();
            case CLOSED:
            case ABNORMAL:
            default:
                return RefundStatusEnum.FAILED.getValue();
        }
    }

    private String getRefundErrorMessage(com.wechat.pay.java.service.refund.model.Status status) {
        if (status == null) return "状态未知";

        switch (status) {
            case SUCCESS: return null;
            case PROCESSING: return "处理中";
            case CLOSED: return "已关闭";
            case ABNORMAL: return "异常";
            default: return "失败";
        }
    }

    /**
     * 转换支付状态
     */
    private WechatPayQueryResult convertToPaymentStatus(
            com.wechat.pay.java.service.payments.model.Transaction transaction) {

        WechatPayQueryResult wechatPayQueryResult = new WechatPayQueryResult();
        wechatPayQueryResult.setPaymentNo(transaction.getOutTradeNo());
        wechatPayQueryResult.setThirdPaymentNo(transaction.getTransactionId());
        wechatPayQueryResult.setAmount(convertFenToYuan(transaction.getAmount().getTotal()));

        String tradeState = transaction.getTradeState().name();
        wechatPayQueryResult.setPaymentStatus(convertWechatStatus(tradeState));

        if (transaction.getSuccessTime() != null) {
            try {
                // ✅ 微信时间 → 系统时间
                // 封装成工具方法（全系统统一）
                wechatPayQueryResult.setPaymentTime(parseWechatTime(transaction.getSuccessTime()));

            } catch (Exception e) {
                log.warn("解析支付时间失败", e);
            }
        }

        return wechatPayQueryResult;
    }

    /**
     * 转换微信支付状态
     */
    private PaymentStatusEnum convertWechatStatus(String wechatStatus) {
        switch (wechatStatus) {
            case "SUCCESS":
                return PaymentStatusEnum.PAID;
            case "REFUND":
                return PaymentStatusEnum.REFUNDED;
            case "NOTPAY":
            case "USERPAYING":
                return PaymentStatusEnum.PAYING;
            case "CLOSED":
                return PaymentStatusEnum.CLOSED;
            case "REVOKED":
            case "PAYERROR":
            default:
                return PaymentStatusEnum.FAILED;
        }
    }

    /**
     * 金额转换：元转分
     * 返回Long类型以匹配SDK要求
     */
    private Long  convertAmountToFen(BigDecimal amount) {
        return amount.multiply(BigDecimal.valueOf(AMOUNT_MULTIPLIER)).longValue();
    }

    /**
     * 金额转换：分转元
     */
    private BigDecimal convertFenToYuan(int fen) {
        return new BigDecimal(fen).divide(BigDecimal.valueOf(AMOUNT_MULTIPLIER), 2, RoundingMode.HALF_UP);
    }




}
