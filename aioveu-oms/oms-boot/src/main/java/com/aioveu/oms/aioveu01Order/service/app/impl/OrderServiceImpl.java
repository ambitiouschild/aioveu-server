package com.aioveu.oms.aioveu01Order.service.app.impl;

import cn.hutool.core.bean.BeanUtil;
import cn.hutool.core.collection.CollUtil;
import cn.hutool.core.lang.Assert;
import cn.hutool.core.util.RandomUtil;
import cn.hutool.core.util.StrUtil;
import cn.hutool.json.JSONUtil;
import com.aioveu.common.core.enums.oms.LogisticsTypeEnum;
import com.aioveu.common.core.enums.oms.OrderDeliveryStatusEnum;
import com.aioveu.common.core.enums.oms.OrderSourceEnum;
import com.aioveu.common.core.enums.oms.OrderStatusEnum;
import com.aioveu.common.core.enums.pay.PaymentBizTypeEnum;
import com.aioveu.common.core.enums.pay.PaymentChannelEnum;
import com.aioveu.common.core.enums.pay.PaymentMethodEnum;
import com.aioveu.common.core.enums.pay.PaymentSceneEnum;
import com.aioveu.common.core.enums.pay.PaymentStatusEnum;
import com.aioveu.common.core.exception.BusinessException;
import com.aioveu.common.core.result.Result;
import com.aioveu.common.core.result.ResultCode;
import com.aioveu.common.core.tenant.TenantContextHolder;
import com.aioveu.common.rabbitmq.producer.model.payment.PaymentSuccessMessage;
import com.aioveu.common.security.resource.helper.JwtSecurityUtils;
import com.aioveu.common.web.exception.BizException;
import com.aioveu.oms.aioveu01Order.constant.OrderConstants;
import com.aioveu.oms.aioveu01Order.converter.OmsOrderConverter;
import com.aioveu.oms.aioveu01Order.mapper.OmsOrderMapper;
import com.aioveu.oms.aioveu01Order.model.entity.OmsOrder;
import com.aioveu.oms.aioveu01Order.model.form.ShipOrderDTO;
import com.aioveu.oms.aioveu01Order.model.query.OrderPageQuery;
import com.aioveu.oms.aioveu01Order.model.vo.CartItemDto;
import com.aioveu.oms.aioveu01Order.model.vo.OrderBO;
import com.aioveu.oms.aioveu01Order.model.vo.OrderConfirmVO;
import com.aioveu.oms.aioveu01Order.model.vo.OrderPageVO;
import com.aioveu.oms.aioveu01Order.model.vo.OrderPageWithStatsVO;
import com.aioveu.oms.aioveu01Order.model.vo.OrderStatisticsVO;
import com.aioveu.oms.aioveu01Order.model.vo.OrderStatusCountDTO;
import com.aioveu.oms.aioveu01Order.service.CartService;
import com.aioveu.oms.aioveu01Order.service.app.OrderService;
import com.aioveu.oms.aioveu01Order.utils.DoUploadShippingUtils;
import com.aioveu.oms.aioveu01Order.utils.OrderNoGenerator;
import com.aioveu.oms.aioveu01Order.utils.WeChatApiClient;
import com.aioveu.oms.aioveu02OrderItem.converter.OmsOrderItemConverter;
import com.aioveu.oms.aioveu02OrderItem.model.entity.OmsOrderItem;
import com.aioveu.oms.aioveu02OrderItem.model.vo.OrderItemDTO;
import com.aioveu.oms.aioveu02OrderItem.service.OmsOrderItemService;
import com.aioveu.oms.aioveu03OrderDelivery.model.entity.OmsOrderDelivery;
import com.aioveu.oms.aioveu03OrderDelivery.service.OmsOrderDeliveryService;
import com.aioveu.order.model.aioveu01Order.form.OmsOrderForm;
import com.aioveu.order.model.aioveu01Order.form.OrderSubmitForm;
import com.aioveu.order.model.aioveu01Order.vo.OrderSubmitVO;
import com.aioveu.pay.api.PayFeignClient;
import com.aioveu.pay.model.aioveu01PayOrder.form.PayOrderCreateForm;
import com.aioveu.pay.model.aioveu01PayOrder.vo.PayOrderVO;
import com.aioveu.pay.model.aioveuPayment.PaymentParamsVO;
import com.aioveu.pay.model.aioveuPayment.request.PaymentRequestFEToOmsDTO;
import com.aioveu.pay.model.aioveuPayment.request.PaymentRequestOmsToPayDTO;
import com.aioveu.pms.api.SkuFeignClient;
import com.aioveu.pms.model.dto.LockSkuDTO;
import com.aioveu.pms.model.dto.SkuInfoDTO;
import com.aioveu.tenant.api.TenantFeignClient;
import com.aioveu.ums.api.MemberFeignClient;
import com.aioveu.ums.dto.MemberAddressDTO;
import com.alibaba.fastjson.JSON;
import com.alibaba.nacos.common.utils.StringUtils;
import com.alibaba.nacos.shaded.com.google.common.util.concurrent.ThreadFactoryBuilder;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.node.ObjectNode;
import feign.FeignException;
import io.seata.spring.annotation.GlobalTransactional;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.amqp.rabbit.core.RabbitTemplate;
import org.springframework.beans.BeanUtils;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.data.redis.core.script.DefaultRedisScript;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.CollectionUtils;
import org.springframework.web.context.request.RequestAttributes;
import org.springframework.web.context.request.RequestContextHolder;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Date;
import java.util.EnumSet;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.function.Function;
import java.util.stream.Collectors;


/**
 * @Description: TODO 订单业务实现类
 *                      核心功能：订单创建、支付、取消、删除等全生命周期管理
 *                      技术亮点：
 *                             - 分布式事务：使用Seata保证数据一致性
 *                             - 异步编程：使用CompletableFuture提升接口性能
 *                             - 分布式锁：使用Redisson防止重复支付
 *                             - 消息队列：使用RabbitMQ处理订单超时
 *                             - 防重提交：使用Redis Token机制
 *                        核心设计亮点总结：
 *                          🏗️ 架构设计
 *                              1.分层清晰：Controller → Service → Mapper，职责分离明确
 *                              2.异步优化：使用CompletableFuture并行处理IO密集型操作
 *                              3.分布式事务：Seata保证跨服务数据一致性
 *                          🔒 安全防护
 *                              1.防重提交：Redis Token + LUA脚本原子操作
 *                              2.分布式锁：Redisson防止重复支付
 *                              3.数据校验：订单提交前的全面业务校验
 *                          ⚡ 性能优化
 *                              1.批量操作：商品信息批量查询，避免N+1问题
 *                              2.异步处理：订单确认页面的并行数据加载
 *                              3.消息队列：订单超时使用延迟消息，避免轮询
 *                          🔄 业务流程
 *                              1.订单确认：商品校验 → 地址获取 → 令牌生成
 *                              2.订单提交：防重校验 → 库存锁定 → 订单创建 → 超时设置
 *                              3.订单支付：支付路由 → 分布式锁 → 状态更新 → 购物车清理
 *                          这个订单服务实现了一个完整的电商订单系统，涵盖了从订单创建到支付的完整业务流程，具有良好的可扩展性和容错性。
 * @Author: 雒世松
 * @Date: 2025/6/5 18:13
 * @param
 * @return:
 **/

@Service
@RequiredArgsConstructor
@Slf4j
public class OrderServiceImpl extends ServiceImpl<OmsOrderMapper, OmsOrder> implements OrderService {


    // 购物车服务
    private final CartService cartService;

    // 订单物流服务
    private final OmsOrderDeliveryService orderDeliveryService;

    // 订单项服务
    private final OmsOrderItemService orderItemService;

    // RabbitMQ消息模板，用于发送延迟消息（如订单超时关闭）
    private final RabbitTemplate rabbitTemplate;

    // Redis模板，用于防重提交和分布式锁
    private final StringRedisTemplate redisTemplate;

    // 线程池执行器，用于异步任务处理
    private final ThreadPoolExecutor threadPoolExecutor;



    // 商品服务Feign客户端
    private final SkuFeignClient skuFeignClient;


    // 添加支付微服务 Feign 客户端
    private final PayFeignClient payFeignClient;

    // 会员服务Feign客户端
    private final MemberFeignClient memberFeignClient;


    // 订单转换器
    private final OmsOrderConverter omsOrderConverter;

    // 订单项转换器
    private final OmsOrderItemConverter omsOrderItemConverter;

    private final OmsOrderItemService omsOrderItemService;

    private final OmsOrderDeliveryService omsOrderDeliveryService;

    private final WeChatApiClient weChatApiClient;

    private final TenantFeignClient tenantFeignClient;



    /**
     * TODO  订单分页列表查询
     *
     * @param queryParams 分页查询参数
     * @return 分页订单数据
     */
    @Override
    public IPage<OrderPageVO> getOrderPage(OrderPageQuery queryParams) {
        // 添加日志查看接收到的参数
        log.info("【订单分页】查询参数: {}", JSON.toJSONString(queryParams));
        log.info("【订单分页】startTime: {}, endTime: {}",
                queryParams.getStartDate(), queryParams.getEndDate());

        /*
         *   TODO   1.Java 日志里的 T：
                         你在日志里看到的 2026-05-07T00:00（带 T），仅仅是 Java 程序在打印日志时，
                         把 LocalDateTime对象默认转换成了 ISO 8601 标准字符串格式。这只是为了阅读方便，并不是传给数据库的真实值。
                    2.传给数据库的 ?：
                         注意看你的 SQL 日志下一行：Parameters: 2026-05-07T00:00(LocalDateTime), ...。
                         虽然打印出来看着像带 T的字符串，但 JDBC 驱动在底层会自动把它转换成标准的 yyyy-MM-dd HH:mm:ss格式发送给 MySQL。
        *
        *
        * */
        log.info("【Oms-Order】调用Mapper进行分页查询，返回业务对象分页");
//        Page<OrderBO> boPage = this.baseMapper.getOrderPage(
//                new Page<>(queryParams.getPageNum(), queryParams.getPageSize()),
//                queryParams);

        // 1. 构造分页
        Page<OmsOrder> page = new Page<>(queryParams.getPageNum(), queryParams.getPageSize());

        // 2. 构造查询条件
        LambdaQueryWrapper<OmsOrder> wrapper = new LambdaQueryWrapper<>();


        // 查询条件过滤
        // ✅ 必带：userId + tenantId，防止越权



        // ✅ 多状态（全部待处理）
        if (queryParams.getStatuses() != null && !queryParams.getStatuses().isEmpty()) {
            wrapper.in(OmsOrder::getStatus, queryParams.getStatuses());
        }

        // ✅ 单状态
        else if (queryParams.getStatus() != null) {
            wrapper.eq(OmsOrder::getStatus, queryParams.getStatus());
        }

        if (queryParams.getStartDate() != null) {
            wrapper.ge(OmsOrder::getCreateTime, queryParams.getStartDate());
        }

        if (queryParams.getEndDate() != null) {
            wrapper.le(OmsOrder::getCreateTime, queryParams.getEndDate());
        }

        // 排序
        wrapper.orderByDesc(OmsOrder::getCreateTime);

        // 3. 执行查询
        Page<OmsOrder> orderPage = this.page(page, wrapper);
        log.info("【Oms-Order】返回业务对象分页 orderPage:{}", orderPage);

        // ========== 下面把 OmsOrder 转成 OrderBO ==========
        Page<OrderBO> boPage = new Page<>();
        boPage.setCurrent(orderPage.getCurrent());
        boPage.setSize(orderPage.getSize());
        boPage.setTotal(orderPage.getTotal());

        log.info("【Oms-Order】返回业务对象分页boPage:{}",boPage);

        List<OrderBO> boList = orderPage.getRecords().stream().map(order -> {
            OrderBO bo = new OrderBO();
            BeanUtils.copyProperties(order, bo);
            return bo;
        }).collect(Collectors.toList());

        boPage.setRecords(boList);

        // ========== 后面的商品/物流/VO逻辑完全不动 ==========

        // ========== 下面商品/物流/VO 逻辑跟你现有方法完全一样，可以抽公共方法 ==========
        enrichOrderData(boPage);


        Page<OrderPageVO> orderPageVO=  omsOrderConverter.toVoPageForApp(boPage);
        log.info("将业务对象分页转换为前端展示的分页VO:{}",orderPageVO);
        log.info("【Oms-Order】订单分页查询完成，共查询到{}条记录", orderPageVO.getTotal());


        return orderPageVO;
    }


    /**
     * 用户端订单分页查询（只查自己的）
     */
    @Override
    public IPage<OrderPageVO> getUserOrderPage(OrderPageQuery queryParams) {

        // 添加日志查看接收到的参数
        log.info("【订单分页】用户端查询参数: {}", JSON.toJSONString(queryParams));
        log.info("【订单分页】用户端startTime: {}, endTime: {}",
                queryParams.getStartDate(), queryParams.getEndDate());

        // ✅ 从 Security / JWT 上下文取 memberId（你项目里怎么取的就怎么写）
        Long memberId = JwtSecurityUtils.getMemberId();
        log.info("【用户端订单分页】过滤信息：memberId: {}", memberId);
        if (memberId == null) {
            throw new BusinessException("用户未登录");
        }
        // ✅ 从 TenantContextHolder 取 tenantId
        Long tenantId = TenantContextHolder.getTenantId();
        // 1. 构造分页
        Page<OmsOrder> page = new Page<>(queryParams.getPageNum(), queryParams.getPageSize());

        // 2. 构造查询条件 —— 核心区别在这里
        LambdaQueryWrapper<OmsOrder> wrapper = new LambdaQueryWrapper<>();

        // ✅ 必带：userId + tenantId，防止越权
        wrapper.eq(OmsOrder::getMemberId, memberId);
        wrapper.eq(OmsOrder::getTenantId, tenantId);

        // 多状态
        if (queryParams.getStatuses() != null && !queryParams.getStatuses().isEmpty()) {
            wrapper.in(OmsOrder::getStatus, queryParams.getStatuses());
        }

        // 单状态
        else if (queryParams.getStatus() != null) {
            wrapper.eq(OmsOrder::getStatus, queryParams.getStatus());
        }

        if (queryParams.getStartDate() != null) {
            wrapper.ge(OmsOrder::getCreateTime, queryParams.getStartDate());
        }

        if (queryParams.getEndDate() != null) {
            wrapper.le(OmsOrder::getCreateTime, queryParams.getEndDate());
        }

        // 用户端默认按创建时间倒序
        wrapper.orderByDesc(OmsOrder::getCreateTime);

        // 3. 执行查询
        Page<OmsOrder> orderPage = this.page(page, wrapper);
        log.info("【Oms-Order】用户端查询到 {} 条订单", orderPage.getTotal());

        // ========== 转 BO ==========
        Page<OrderBO> boPage = new Page<>();
        boPage.setCurrent(orderPage.getCurrent());
        boPage.setSize(orderPage.getSize());
        boPage.setTotal(orderPage.getTotal());

        List<OrderBO> boList = orderPage.getRecords().stream().map(order -> {
            OrderBO bo = new OrderBO();
            BeanUtils.copyProperties(order, bo);
            return bo;
        }).collect(Collectors.toList());

        boPage.setRecords(boList);

        // ========== 下面商品/物流/VO 逻辑跟你现有方法完全一样，可以抽公共方法 ==========
        enrichOrderData(boPage);

        Page<OrderPageVO> voPage = omsOrderConverter.toVoPageForApp(boPage);
        log.info("【Oms-Order】用户端订单分页查询完成，共 {} 条", voPage.getTotal());

        return voPage;

    }


    /**
     * 批量填充订单的商品、物流、展示名（公共方法）
     */
    private void enrichOrderData(Page<OrderBO> boPage) {

        // 2. 如果订单不为空，查询商品
        if (!CollectionUtils.isEmpty(boPage.getRecords())) {
            // 收集订单ID
            List<Long> orderIds = boPage.getRecords().stream()
                    .map(OrderBO::getId)
                    .collect(Collectors.toList());

            // 批量查询商品
            List<OmsOrderItem> allItems = omsOrderItemService.list(
                    new LambdaQueryWrapper<OmsOrderItem>().in(OmsOrderItem::getOrderId, orderIds));

            // 批量查询物流信息
            List<OmsOrderDelivery> allDeliveries = omsOrderDeliveryService.list(
                    new LambdaQueryWrapper<OmsOrderDelivery>()
                            .in(OmsOrderDelivery::getOrderId, orderIds)
                            .orderByDesc(OmsOrderDelivery::getCreateTime) // 按创建时间降序，取最新的一条
            );


            // 关键步骤：建立订单ID -> 商品列表的映射  OrderBO.OrderItem是内部类
            Map<Long, List<OrderBO.OrderItem>> itemsByOrderId = allItems
                    .stream()
                    .map(item -> {
                        OrderBO.OrderItem bo = new OrderBO.OrderItem();
                        bo.setId(item.getId());
                        bo.setOrderId(item.getOrderId());
                        bo.setSkuId(item.getSkuId());
                        bo.setSkuSn(item.getSkuSn());
                        bo.setSkuName(item.getSkuName());
                        bo.setSpuName(item.getSpuName());
                        bo.setPicUrl(item.getPicUrl());
                        bo.setPrice(item.getPrice());
                        bo.setQuantity(item.getQuantity());
                        bo.setTotalAmount(item.getTotalAmount());
                        return bo;
                    })
                    .collect(Collectors.groupingBy(OrderBO.OrderItem::getOrderId));

            // 建立订单ID -> 物流信息的映射（每个订单取最新的物流信息）
            Map<Long, OrderBO.OrderDelivery> deliveryByOrderId = allDeliveries
                    .stream()
                    .collect(Collectors.toMap(
                            OmsOrderDelivery::getOrderId,
                            delivery -> {
                                OrderBO.OrderDelivery deliveryBo = new OrderBO.OrderDelivery();
                                BeanUtils.copyProperties(delivery, deliveryBo);
                                return deliveryBo;
                            },
                            (oldDelivery, newDelivery) -> newDelivery // 如果同一个订单有多个物流记录，取最新的
                    ));



            // 3. 将商品设置到对应的订单中，并设置展示名
            boPage.getRecords().forEach(order -> {
                List<OrderBO.OrderItem> items = itemsByOrderId.getOrDefault(order.getId(),
                        Collections.emptyList());

                log.info("通过映射得到的商品各项: {}", items);
                // 设置商品列表
                order.setOrderItems(items);


                // 设置物流信息
                OrderBO.OrderDelivery delivery = deliveryByOrderId.get(order.getId());
                if (delivery != null) {
                    order.setOrderDelivery(delivery);
                    log.info("订单{}的物流信息: {}", order.getOrderSn(), delivery);
                } else {
                    // 如果没有物流信息，设置默认值或为空
                    log.info("订单{}暂无物流信息", order.getOrderSn());
                    order.setOrderDelivery(new OrderBO.OrderDelivery());
                }


                log.info("前端展示的订单信息: {}", order);


                // 设置订单展示名：取第一个商品的名称
                if (!items.isEmpty()) {
                    OrderBO.OrderItem firstItem = items.get(0);
                    log.info("第一个商品详情: {}", firstItem);
                    // 设置到订单的 spuName 字段
                    order.setSpuName(firstItem.getSpuName());
                    log.info("第一个商品spuName值: {}", firstItem.getSpuName());
                    // 也可以设置第一个商品的图片
                    order.setPicUrl(firstItem.getPicUrl());
                    log.info("第一个商品picUrl值: {}", firstItem.getPicUrl());
                } else {
                    // 如果没有商品，设置默认值
                    order.setSpuName("我的订单");
                    order.setPicUrl("https://minio.aioveu.com/aioveu/20251128/9dc40c944d044c8d8ae37b14a35b8b83.png");
                }
            });
        }

    }


    /**
     *  TODO        订单确认 → 进入创建订单页面
     *          获取购买商品明细、用户默认收货地址、防重提交唯一token
     *                  进入订单创建页面有两个入口：
     *                  1. 立即购买：传入skuId参数
     *                  2. 购物车结算：不传skuId参数
     *
     * @param skuId 商品ID(直接购买传值，购物车结算传null)
     * @return {@link OrderConfirmVO} 订单确认页面需要的数据
     */
    @Override
    public OrderConfirmVO confirmOrder(Long skuId) {


        Long memberId = JwtSecurityUtils.getMemberId();
        log.info("【订单确认】开始处理，用户ID: {}, SKU ID: {}", memberId, skuId);


        RequestAttributes attributes = RequestContextHolder.getRequestAttributes();
        RequestContextHolder.setRequestAttributes(attributes, true);
        // 解决子线程无法获取HttpServletRequest请求对象中数据的问题
        log.info("解决子线程无法获取HttpServletRequest请求对象中数据的问题");
        log.info("将当前请求属性保存，以便在异步线程中继续使用");
        log.info("【上下文保存】已保存请求上下文用于异步线程");

        log.info("使用CompletableFuture进行异步并行处理，提升接口响应速度");


        log.info("【异步任务1】开始获取订单商品");
        CompletableFuture<List<OrderItemDTO>> getOrderItemsFuture = CompletableFuture.supplyAsync(
                        () ->
                                this.getOrderItems(skuId, memberId),


                        threadPoolExecutor)
                .exceptionally(ex -> {
                    log.info("异常处理：如果获取商品信息失败，返回空列表并记录错误日志");
                    log.error("Failed to get order items: {}", ex.toString());
                    return Collections.emptyList();
                });


        // 用户收货地址
        log.info("异步任务2：获取用户收货地址");
        CompletableFuture<List<MemberAddressDTO>> getMemberAddressFuture = CompletableFuture.supplyAsync(() -> {


            //在异步线程中尝试访问已回收的请求对象
            //但在 Spring 的线程池中，请求上下文可能已经被清理了。

            // 关键：在异步线程中恢复请求上下文
            RequestContextHolder.setRequestAttributes(attributes, true);


            log.info("通过Feign客户端调用会员服务获取地址列表");
            Result<List<MemberAddressDTO>> getMemberAddressResult = memberFeignClient.listMemberAddresses(memberId);
            if (Result.isSuccess(getMemberAddressResult)) {
                return getMemberAddressResult.getData();
            }
            return null;
        }, threadPoolExecutor).exceptionally(ex -> {
            log.info("异常处理：地址获取失败时记录日志并返回空列表");
            log.error("Failed to get addresses for memberId {} : {}", memberId, ex.toString());
            return Collections.emptyList();
        });

        // 生成唯一令牌,防止重复提交(原理：提交会消耗令牌，令牌被消耗无法再次提交)
        log.info("异步任务3：生成防重提交令牌");
        log.info("生成唯一令牌,防止重复提交(原理：提交会消耗令牌，令牌被消耗无法再次提交)");
        CompletableFuture<String> generateOrderTokenFuture = CompletableFuture.supplyAsync(() -> {

            log.info("生成唯一的订单令牌，防止重复提交");
            String orderToken = this.generateTradeNo(memberId);


            log.info("将令牌存入Redis，设置过期时间（需要在提交时验证和删除）");
            redisTemplate.opsForValue().set(OrderConstants.ORDER_TOKEN_PREFIX + orderToken, orderToken);
            return orderToken;
        }, threadPoolExecutor).exceptionally(ex -> {

            log.info("异常处理：令牌生成失败记录日志");
            log.error("Failed to generate order token .");
            return null;
        });

        log.info("等待所有异步任务完成");
        CompletableFuture.allOf(getOrderItemsFuture, getMemberAddressFuture, generateOrderTokenFuture).join();

        log.info("等待所有异步任务完成，获取订单商品信息:{}" ,getOrderItemsFuture);
        log.info("等待所有异步任务完成，获取用户收货地址：{}" ,getMemberAddressFuture);
        log.info("等待所有异步任务完成，生成防重提交令牌：{}" ,generateOrderTokenFuture);

        log.info("构建返回结果");
        OrderConfirmVO orderConfirmVO = new OrderConfirmVO();
        log.info("订单商品列表");
        orderConfirmVO.setOrderItems(getOrderItemsFuture.join());  // 订单商品列表
        log.info("收货地址列表");
        orderConfirmVO.setAddresses(getMemberAddressFuture.join());   // 收货地址列表
        log.info("防重提交令牌");
        orderConfirmVO.setOrderToken(generateOrderTokenFuture.join());   // 防重提交令牌

        log.info("Order confirm response for skuId {}: {}", skuId, orderConfirmVO);
        return orderConfirmVO;
    }

    /**
     *      TODO            订单提交
     *                  核心业务流程：1. 参数校验 -> 2. 防重提交校验 → 3. 商品信息校验
     *                  → 4. 库存预检查  → 5. 锁定库存 -> 6. 创建订单 ->  7. 清理购物车
     *
     * @param submitForm {@link OrderSubmitForm} 订单提交表单数据
     * @return 订单编号
     */
    //orderService.submitOrder()方法中抛出的 BusinessException被捕获但没有正确传播到 Controller 层。
    @Override
    @GlobalTransactional(name = "submitOrder", rollbackFor = Exception.class, timeoutMills = 30000)
    // 确保捕获异常
    //需要检查事务传播行为
    //配置 Seata 不包装异常
    //seata 全局事务拦截器包装了你的业务异常，需要解开这个包装，让真正的 BusinessException能够被全局异常处理器捕获和处理。
    public OrderSubmitVO submitOrder(OrderSubmitForm submitForm,
                                     String clientId) throws BusinessException{

        long startTime = System.currentTimeMillis();
        String orderSn = null;



        // ✅ 重点：在 Service 内部获取 clientId
        // 这个值是由你的 Auth 微服务/拦截器从 Header 里取出来放到 ThreadLocal 里的
        // ✅ 推荐：直接从 ThreadLocal 获取
        // 这个值是由 Gateway 保证存在的

        /*
        * ❌ 不能保证一定能取到
        * ✅ 必须显式从请求头里拿，或者由 Controller 传进来
        * */
//        String clientId = ClientContextHolder.getClientId();

        // 或者：TenantContext.getCurrentClientId();

        // 如果拦截器没取到，直接抛异常（防止脏数据）
        if (StringUtils.isBlank(clientId)) {
            // 理论上 Gateway 会兜底，这里做个防御性编程
            throw new BusinessException("【Oms-submitOrder】系统异常：无法识别客户端");
        }
        log.info("【Oms-submitOrder】订单提交，ClientId: {}", clientId);

//        log.info("【Oms-submitOrder】开始查询clientId: {}", clientId);
//        // 这里需要你实现数据库查询
//        Result<Long> result =
//                tenantFeignClient.getTenantIdByClientId(clientId);
//        log.info("【Oms-submitOrder】查询到的result: {}", result);
//        Long tenantId = result.getData();
//        log.info("【Oms-submitOrder】查询到的tenantId: {}", tenantId);
//        if (tenantId == null) {
//            throw new RuntimeException("【Oms-submitOrder】租户不存在，clientId=" + clientId);
//        }


        // ✅ 固化 clientId 到订单（这一步是必须的）
        submitForm.setClientId(clientId);


        try {
            log.info("【订单提交】开始处理，订单令牌: {}", submitForm.getOrderToken());
            log.info("【订单提交】提交参数: {}", JSONUtil.toJsonStr(submitForm));

            String orderToken = submitForm.getOrderToken();
            List<OrderSubmitForm.OrderItem> orderItems = submitForm.getOrderItems();

            // ==================== 1. 参数校验 ====================
            validateSubmitForm(submitForm);

            // ==================== 2. 防重提交校验 ====================
            validateOrderToken(orderToken);

            // ==================== 3. 商品信息校验 ====================
            List<SkuInfoDTO> latestSkuInfos = validateAndGetSkuInfos(orderItems);

            // ==================== 4. 库存预检查 ====================
            preCheckStock(orderItems, latestSkuInfos);

            // ==================== 5. 锁定库存 ====================
            lockStockWithRetry(orderItems, orderToken, 2);

            // ==================== 6. 创建订单 ====================
            OmsOrder omsOrder = createOrder(submitForm, orderItems, latestSkuInfos);

            // ==================== 7. 调用支付服务（Feign）创建支付订单 ====================
            // 2. 调用支付微服务
            PayOrderCreateForm formData =  new PayOrderCreateForm();
            formData.setUserId(omsOrder.getMemberId());
            formData.setOrderSn(omsOrder.getOrderSn());
            formData.setBizType(PaymentBizTypeEnum.ORDER_PAY);
            formData.setPaymentChannel(omsOrder.getPaymentChannel());
            formData.setPaymentMethod(omsOrder.getPaymentMethod());
            formData.setPaymentScene(PaymentSceneEnum.ORDER);
            formData.setPaymentAmount(
                    BigDecimal.valueOf(omsOrder.getTotalAmount())
            );

            //订单服务里「只负责调用」（✅ 正确）


            /*
            *  TODO     ✅ 100% 正确的地方
                        ✅ 订单服务不生成 paymentNo
                        ✅ 订单服务只传“订单号 + 金额”
                        ✅ paymentNo 由支付服务返回
                        ✅ Feign 调用，边界清晰
                        👉 这就是标准支付中台写法
                        * paymentNo 是后续微信回调的唯一凭证
            *
            * */
            String  paymentNo = payFeignClient.createPayOrder(formData);
            if (paymentNo == null) {
                throw new BusinessException("创建支付订单失败");
            }

            // ✅ 写回到 outTradeNo
            omsOrder.setOutTradeNo(paymentNo);
            this.baseMapper.updateById(omsOrder);

            log.info("【订单提交】调用支付服务（Feign）创建支付订单成功，orderNo={}, paymentNo={}",
                    omsOrder.getOrderSn(), paymentNo);


            // ==================== 8. 清理购物车 ====================
            //从 submitOrder 删掉，挪到"支付成功回调"
            //清除购物车的会员应从mq消费后的订单里获取
//            clearCartItems(orderItems, omsOrder.getMemberId());

            long duration = System.currentTimeMillis() - startTime;
            log.info("【订单提交】成功，后端返回的是 paymentNo，不是 orderSn,支付订单号paymentNo: {}, 耗时: {}ms", paymentNo, duration);

            /*
            *   ✅ orderSn 从订单来
                ✅ paymentNo 从支付来
                ✅ 前端一个不少
            * */
            // ✅ 关键：两个号一起返回
            return new OrderSubmitVO(
                    omsOrder.getOrderSn(),
                    paymentNo,
                    omsOrder.getPaymentAmount()
            );

        } catch (BusinessException e) {

            //1.第一个 catch (BusinessException e)捕获了业务异常
            //2.你 throw e重新抛出
            //3.但 Seata 的拦截器捕获了这个异常，把它包装成了 RuntimeException: try to proceed invocation error
            //4.这个包装后的 RuntimeException不会被 catch (BusinessException e)捕获
            //5.而是被 catch (Exception e)捕获
            //6.在 catch (Exception e)中，你检查 e.getCause() instanceof BusinessException是 true
            //7.你解包并重新抛出 throw be
            //8.但实际上，这个重新抛出的 be又会被 Seata 包装一次！
            //这是一个死循环。

            // 记录原始异常
            log.error("【订单提交】异常: ", e);

            // 直接抛出，不要做任何包装
            // Seata 会包装它，但我们会在 Controller 或全局异常处理器中解开
            throw e;  // 直接抛出，让 Seata 处理
            //但异常被 Seata 的 GlobalTransactionalInterceptor包装了
        } catch (Exception e) {

            // 如果是 Seata 包装的异常，需要解包
            if (e.getCause() instanceof BusinessException) {
                BusinessException be = (BusinessException) e.getCause();
                log.error("【订单提交】业务异常: {}", be.getMessage());
                throw be;
            }

            log.error("【订单提交】系统异常: ", e);
            throw new BusinessException("订单提交失败，请稍后重试", ResultCode.Order_submission_system_exception);
        }


    }


    /**
     * 参数校验
     */
    private void validateSubmitForm(OrderSubmitForm submitForm) {
        log.info("【参数校验】开始校验提交参数");

        Assert.notNull(submitForm, "订单提交参数不能为空");
//        Assert.hasLength(submitForm.getOrderToken(), "订单令牌不能为空");

        List<OrderSubmitForm.OrderItem> orderItems = submitForm.getOrderItems();
        Assert.notEmpty(orderItems, "订单商品不能为空");

//        Assert.notNull(submitForm.getMemberId(), "用户ID不能为空");
        Assert.notNull(submitForm.getShippingAddress(), "收货地址不能为空");
        Assert.notNull(submitForm.getPaymentAmount(), "支付金额不能为空");

        // 校验商品数量
        for (OrderSubmitForm.OrderItem item : orderItems) {
            Assert.notNull(item.getSkuId(), "商品ID不能为空");
            Assert.notNull(item.getQuantity(), "商品数量不能为空");
            Assert.isTrue(item.getQuantity() > 0, "商品数量必须大于0");
            Assert.notNull(item.getPrice(), "商品价格不能为空");

            //item.getPrice()返回的是 Long类型，而不是 BigDecimal类型
//            Assert.isTrue(item.getPrice().compareTo(BigDecimal.ZERO) > 0, "商品价格必须大于0");
            Assert.isTrue(item.getPrice() > 0, "商品价格必须大于0");

        }

        log.info("【参数校验】参数校验通过，商品数量: {}", orderItems.size());
    }

    /**
     * 防重提交校验
     */
    private void validateOrderToken(String orderToken) {
        log.info("【防重校验】开始校验订单令牌: {}", orderToken);

        // 使用LUA脚本保证原子性

        String lockAcquireScript =
                "if redis.call('get', KEYS[1]) == ARGV[1] then " +
                        "    return redis.call('del', KEYS[1]) " +
                        "else " +
                        "    return 0 " +
                        "end";

        // 1. 判断订单是否重复提交(LUA脚本保证获取和删除的原子性，成功返回1，否则返回0)
        log.info("1. 防重提交校验：使用LUA脚本保证原子性（获取和删除在同一个原子操作中）");
        log.info("1. 判断订单是否重复提交(LUA脚本保证获取和删除的原子性，成功返回1，否则返回0");

        Long lockAcquired = this.redisTemplate.execute(
                new DefaultRedisScript<>(lockAcquireScript, Long.class),
                Collections.singletonList(OrderConstants.ORDER_TOKEN_PREFIX + orderToken),
                orderToken
        );

        if (lockAcquired == null || !lockAcquired.equals(1L)) {
            log.warn("【防重校验】如果令牌不存在或删除失败，说明订单重复提交，令牌: {}", orderToken);
//            Assert.isTrue(lockAcquired != null && lockAcquired.equals(1L), "订单重复提交，请刷新页面后重试");
            throw new BusinessException("订单重复提交，请刷新页面后重试");
        }

        log.info("【防重校验】令牌校验通过");
    }

    /**
     * 商品信息校验并获取最新信息
     */
    private List<SkuInfoDTO> validateAndGetSkuInfos(List<OrderSubmitForm.OrderItem> orderItems) {
        // 2. 订单商品校验 (PS：校验进入订单确认页面到提交过程商品(价格、上架状态)变化)
        log.info("【商品校验】：校验从订单确认到提交过程中商品信息是否发生变化");
        log.info("【商品校验】开始校验商品信息，商品数量: {}", orderItems.size());

        // 提取SKU ID
        List<Long> skuIds = orderItems.stream()
                .map(OrderSubmitForm.OrderItem::getSkuId)
                .distinct()
                .collect(Collectors.toList());

        log.info("【商品查询】批量查询商品信息，提取所有商品SKU IDs: {}", skuIds);

        // 批量查询商品最新信息
        List<SkuInfoDTO> skuList;
        try {

            skuList = skuFeignClient.getSkuInfoList(skuIds);

            if (skuList == null) {
                log.error("【商品查询】获取商品信息失败");
                throw new BusinessException("获取商品信息失败");
            }

        } catch (FeignException e) {
            log.error("【商品查询】Feign调用异常: {}", e.getMessage());
            throw new BusinessException("商品服务暂时不可用，请稍后重试");
        } catch (Exception e) {
            log.error("【商品查询】查询异常: {}", e.getMessage(), e);
            throw new BusinessException("商品信息获取失败");
        }

        // 构建SKU映射，方便查找
        Map<Long, SkuInfoDTO> skuMap = skuList.stream()
                .collect(Collectors.toMap(SkuInfoDTO::getId, Function.identity()));

        // 逐个校验商品
        for (OrderSubmitForm.OrderItem item : orderItems) {

            //查找对应的商品信息
//            SkuInfoDTO skuInfo = skuList.stream().filter(sku -> sku.getId().equals(item.getSkuId()))
//                    .findFirst()
//                    .orElse(null);

            SkuInfoDTO skuInfo = skuMap.get(item.getSkuId());

            if (skuInfo == null) {
                log.warn("【商品校验】商品不存在，SKU ID: {}", item.getSkuId());
                throw new BusinessException(String.format("商品【%s】已下架或删除", item.getSkuName()));
            }

//            // 检查商品状态
//            if (skuInfo.getStatus() != 1) {
//                log.warn("【商品校验】商品已下架，SKU ID: {}, 状态: {}", item.getSkuId(), skuInfo.getStatus());
//                throw new BusinessException(String.format("商品【%s】已下架", item.getSkuName()));
//            }

            // 检查商品价格
            if (item.getPrice().compareTo(skuInfo.getPrice()) != 0) {
                log.warn("【商品校验】商品价格变动，SKU ID: {}, 原价: {}, 现价: {}",
                        item.getSkuId(), item.getPrice(), skuInfo.getPrice());
                throw new BusinessException(String.format("商品【%s】价格已变动，请刷新页面", item.getSkuName()));
            }

            // 检查商品库存
            if (skuInfo.getStock() < item.getQuantity()) {
                log.warn("【商品校验】商品库存不足，SKU ID: {}, 库存: {}, 需要: {}",
                        item.getSkuId(), skuInfo.getStock(), item.getQuantity());
                throw new BusinessException(String.format("商品【%s】库存不足，当前库存%s件",
                        item.getSkuName(), skuInfo.getStock()));
            }

            log.info("【商品校验】商品 {} 校验通过，库存: {}/{}",
                    item.getSkuName(), skuInfo.getStock(), item.getQuantity());
        }

        log.info("【商品校验】所有商品校验通过");
        return skuList;
    }

    /**
     * 库存预检查
     */
    private void preCheckStock(List<OrderSubmitForm.OrderItem> orderItems, List<SkuInfoDTO> skuInfos) {
        log.info("【库存预检】开始库存预检查");

        Map<Long, Integer> skuStockMap = skuInfos.stream()
                .collect(Collectors.toMap(SkuInfoDTO::getId, SkuInfoDTO::getStock));

        for (OrderSubmitForm.OrderItem item : orderItems) {
            Integer stock = skuStockMap.get(item.getSkuId());
            if (stock == null) {
                log.warn("【库存预检】商品库存信息不存在，SKU ID: {}", item.getSkuId());
                throw new BusinessException("商品库存信息异常");
            }

            if (stock < item.getQuantity()) {
                log.warn("【库存预检】库存不足，SKU ID: {}, 需要: {}, 库存: {}",
                        item.getSkuId(), item.getQuantity(), stock);
                throw new BusinessException(String.format("商品【%s】库存不足，当前剩余%s件",
                        item.getSkuName(), stock));
            }
        }

        log.info("【库存预检】库存预检查通过");
    }

    /**
     * 带重试的库存锁定
     */
    private void lockStockWithRetry(List<OrderSubmitForm.OrderItem> orderItems, String orderToken, int maxRetries) {
        log.info("【库存锁定】开始锁定库存，重试次数: {}", maxRetries);

        List<LockSkuDTO> lockSkuList = orderItems.stream()
                .map(item -> new LockSkuDTO(item.getSkuId(), item.getQuantity()))
                .collect(Collectors.toList());

        int retryCount = 0;
        while (retryCount <= maxRetries) {
            try {
                log.info("【库存锁定】第{}次尝试锁定", retryCount + 1);

                Boolean result = skuFeignClient.lockStock(orderToken, lockSkuList);

                if (result) {
                    log.info("【库存锁定】库存锁定成功");
                    return;
                } else {
                    log.warn("【库存锁定】锁定失败: {}");

                    if (retryCount < maxRetries) {
                        retryCount++;
                        Thread.sleep(500L * retryCount); // 指数退避
                        continue;
                    }

                    throw new BusinessException("库存锁定失败: ");
                }

            } catch (FeignException e) {
                log.error("【库存锁定】Feign调用异常，状态码: {}, 消息: {}", e.status(), e.getMessage());

                if (e.status() == 400) {
                    // 400错误通常是库存不足
                    String errorMsg = "商品库存不足";
                    try {
                        // 尝试解析错误消息
                    } catch (Exception ignored) {
                    }
                    throw new BusinessException(errorMsg);
                } else if (e.status() == 503 || e.status() == 504) {
                    // 服务不可用，重试
                    if (retryCount < maxRetries) {
                        retryCount++;
                        log.warn("【库存锁定】服务暂时不可用，等待重试");
                        //Thread.sleep()方法会抛出 InterruptedException，需要进行异常处理
//                        Thread.sleep(1000L * retryCount);
                        continue;
                    }
                    throw new BusinessException("库存服务暂时不可用，请稍后重试");
                } else {
                    throw new BusinessException("库存锁定异常，请稍后重试");
                }

            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                throw new BusinessException("库存锁定被中断");
            } catch (Exception e) {
                log.error("【库存锁定】系统异常: ", e);
                throw new BusinessException("库存锁定失败，请稍后重试");
            }
        }

        throw new BusinessException("库存锁定失败，已达到最大重试次数");
    }


    /**
     * 创建订单
     */
    private OmsOrder createOrder(OrderSubmitForm submitForm,
                               List<OrderSubmitForm.OrderItem> orderItems,
                               List<SkuInfoDTO> skuInfos) {
        log.info("【创建订单】开始创建订单");

        try {

            // 构建订单实体
            OmsOrder order = new OmsOrder();

            Long memberId =  JwtSecurityUtils.getMemberId();
            log.info("【创建订单】8.上下文获取会员ID: {}", memberId);

            // 生成订单号
//            String orderSn = OrderNoGenerator.generateOrderNo(submitForm.getMemberId());
            String orderSn = OrderNoGenerator.generateOrderNoRandom(memberId);
            log.info("【创建订单】2.生成订单号: {}", orderSn);

            // 订单总额
            Long totalAmount = calculateOrderAmount(orderItems);
            log.info("【创建订单】3.订单总额: {}", totalAmount);

            // 商品总数
            int  totalQuantity = orderItems.size();
            log.info("【创建订单】4.商品总数: {}", totalAmount);

            // 订单来源
            OrderSourceEnum source = OrderSourceEnum.WX;
            log.info("【创建订单】5.订单来源: {}", source);

            // 订单状态
            OrderStatusEnum status = OrderStatusEnum.UNPAID;
            log.info("【创建订单】6.订单状态: {}", status);

            // 订单备注
            String  remark = submitForm.getRemark();
            log.info("【创建订单】7.订单备注: {}", remark);

            // 使用的优惠券
            Long  couponId = submitForm.getCouponId();
            log.info("【创建订单】9.使用的优惠券: {}", couponId);

            // 优惠券抵扣金额
            Long  couponAmount = submitForm.getCouponAmount() != null ? submitForm.getCouponAmount() : 0;
            log.info("【创建订单】10.优惠券抵扣金额: {}", couponAmount);

            // 运费金额
            Long  freightAmount = submitForm.getFreightAmount() != null ? submitForm.getFreightAmount() : 0;
            log.info("【创建订单】11.运费金额: {}", freightAmount);

            // 应付总额
            Long  paymentAmount = submitForm.getPaymentAmount() != null ? submitForm.getPaymentAmount() : 0;
            log.info("【创建订单】12.应付总额: {}", paymentAmount);

            // 支付时间
            LocalDateTime paymentTime= submitForm.getPaymentTime() != null ? submitForm.getPaymentTime() : LocalDateTime.now();
            log.info("【创建订单】13.支付时间: {}", paymentTime);

            // 支付渠道
            PaymentChannelEnum paymentChannel= submitForm.getPaymentChannel() != null ? submitForm.getPaymentChannel() : PaymentChannelEnum.WECHAT;
            log.info("【创建订单】14.支付渠道: {}", paymentChannel);

            // 支付方式
            PaymentMethodEnum paymentMethod= submitForm.getPaymentMethod() != null ? submitForm.getPaymentMethod() : PaymentMethodEnum.JSAPI;
            log.info("【创建订单】15.支付方式: {}", paymentMethod);

            // 前端指定 clientId
            String clientId= submitForm.getClientId() != null ? submitForm.getClientId() : "订单创建时必须“选定一个 clientId”";
            log.info("【创建订单】16.前端指定 clientId: {}", clientId);


            // 17. 物流类型（从提交表单中取，没传则默认物流配送）
            LogisticsTypeEnum logisticsType = submitForm.getLogisticsType() != null
                    ? submitForm.getLogisticsType()
                    : LogisticsTypeEnum.SELF_PICKUP; // 默认物流配送
            log.info("【创建订单】17.物流类型: {}", logisticsType);

            log.info("【创建订单】开始赋值===========");

            order.setOrderSn(orderSn);
//            order.setOrderToken(submitForm.getOrderToken());
            order.setTotalAmount(totalAmount);
            order.setTotalQuantity(totalQuantity);
            order.setSource(source);
            order.setStatus(status);
            order.setRemark(remark);
            order.setMemberId(memberId);
            order.setCouponId(couponId);
            order.setCouponAmount(couponAmount);
            order.setFreightAmount(freightAmount);
            order.setPaymentAmount(paymentAmount);
            order.setPaymentTime(paymentTime);
            order.setPaymentChannel(paymentChannel);
            order.setPaymentMethod(paymentMethod);
            order.setLogisticsType(logisticsType);
            //订单创建时就绑定微信身份
            // 发货时不再依赖 tenant 查 client
            order.setClientId(clientId);

            //支付时间
            //支付方式
            //支付第三方商户订单号
//            order.setPaymentMethod(submitForm.getPaymentMethod());


            // 保存订单
            boolean saveResult = this.save(order);
            Assert.isTrue(saveResult, "订单保存失败");

            // 使用LambdaWrapper查询
            LambdaQueryWrapper<OmsOrder> queryWrapper = new LambdaQueryWrapper<>();
            queryWrapper.eq(OmsOrder::getOrderSn, orderSn);

            OmsOrder omsOrder = this.getOne(queryWrapper);

            // 设置订单收货地址
            // 构建订单配送实体
            OmsOrderDelivery orderDelivery = new OmsOrderDelivery();
            OrderSubmitForm.ShippingAddress shippingAddress = submitForm.getShippingAddress();

            // 订单id
            Long orderId = omsOrder.getId();
            log.info("【创建订单物流】2.订单Id: {}", orderId);

            // 收货人姓名
            String consigneeName = shippingAddress.getConsigneeName();
            log.info("【创建订单物流】5.收货人姓名: {}", consigneeName);

            String receiverPhone = shippingAddress.getConsigneeMobile();
            log.info("【创建订单物流】6.收货人电话: {}", receiverPhone);

            String receiverProvince = shippingAddress.getProvince();
            log.info("【创建订单物流】7.收货人省份: {}", receiverProvince);

            String receiverCity = shippingAddress.getCity();
            log.info("【创建订单物流】8.收货人城市: {}", receiverCity);

            String receiverRegion = shippingAddress.getDistrict();
            log.info("【创建订单物流】9.收货人城市: {}", receiverRegion);

            String receiverDetailAddress = shippingAddress.getDetailAddress();
            log.info("【创建订单物流】10.收货人详细地址: {}", receiverDetailAddress);

            orderDelivery.setOrderId(orderId);
            orderDelivery.setReceiverName(consigneeName);
            orderDelivery.setReceiverPhone(receiverPhone);
            orderDelivery.setReceiverProvince(receiverProvince);
            orderDelivery.setReceiverCity(receiverCity);
            orderDelivery.setReceiverRegion(receiverRegion);
            orderDelivery.setReceiverDetailAddress(receiverDetailAddress);

            //保存物流信息
            boolean saveOrderDeliveryResult =orderDeliveryService.save(orderDelivery);
            log.info("【保存配送信息】成功：{}" , saveOrderDeliveryResult);

            // 保存订单商品
            saveOrderItems(order.getId(), orderItems, skuInfos);

            // 发送订单创建事件
//            sendOrderCreatedEvent(order);

            log.info("【创建订单】订单创建成功，订单号: {}", orderSn);
            return order;

        } catch (Exception e) {
            log.error("【创建订单】创建失败: ", e);
            throw new BusinessException("订单创建失败，请稍后重试");
        }
    }

    /**
     * 计算订单金额  使用 reduce 方法
     */
    private Long calculateOrderAmount(List<OrderSubmitForm.OrderItem> orderItems) {
        return orderItems.stream()
                .map(item -> {
                    Long price = item.getPrice() != null ? item.getPrice() : 0L;
                    Integer quantity = item.getQuantity() != null ? item.getQuantity() : 0;
                    return price * quantity;
                })
                .reduce(0L, Long::sum);
    }

    /**
     * 保存订单商品
     */
    private void saveOrderItems(Long orderId,
                                List<OrderSubmitForm.OrderItem> orderItems,
                                List<SkuInfoDTO> skuInfos) {
        Map<Long, SkuInfoDTO> skuMap = skuInfos.stream()
                .collect(Collectors.toMap(SkuInfoDTO::getId, Function.identity()));

        log.info("保存订单明细（订单商品项）");
        List<OmsOrderItem> orderItemList = orderItems.stream()
                .map(item -> {
                    OmsOrderItem orderItem = new OmsOrderItem();
                    log.info("设置订单ID关联");
                    orderItem.setOrderId(orderId);
//                    orderItem.setOrderSn(OrderNoGenerator.generateOrderNo(null)); // 临时订单号
                    orderItem.setSpuName(item.getSpuName());

                    log.info("订单商品提交项的商品名：{}",item.getSpuName());
                    orderItem.setSkuId(item.getSkuId());
                    orderItem.setSkuName(item.getSkuName());

                    SkuInfoDTO skuInfo = skuMap.get(item.getSkuId());
                    if (skuInfo != null) {
                        orderItem.setPicUrl(skuInfo.getPicUrl());
                        orderItem.setSkuSn(skuInfo.getSkuSn());
                    }

                    orderItem.setPrice(item.getPrice());
                    orderItem.setQuantity(item.getQuantity());
                    orderItem.setTotalAmount(item.getPrice() * item.getQuantity());
//                    orderItem.setSkuSpec(item.getSpec() != null ? item.getSpec() : "");

                    return orderItem;
                })
                .collect(Collectors.toList());

        // 批量保存
        orderItemService.saveBatch(orderItemList);
        log.info("【创建订单】保存{}个订单商品", orderItemList.size());

    }


    /**
     * 清理购物车
     */
    private void clearCartItems(List<OrderSubmitForm.OrderItem> orderItems, Long memberId) {
        if (CollectionUtils.isEmpty(orderItems) || memberId == null) {
            return;
        }

        List<Long> skuIds = orderItems.stream()
                .map(OrderSubmitForm.OrderItem::getSkuId)
                .collect(Collectors.toList());
        try {

            cartService.removeCartItemsBySkuIds(skuIds);
            log.info("【清理购物车】购物车清理成功");
        } catch (Exception e) {
            log.error("清理购物车失败，memberId={}, skuIds={}", memberId, skuIds, e);
            // ⚠️ 不抛异常，避免影响订单创建
        }
    }

//    /**
//     * 发送订单创建事件
//     */
//    private void sendOrderCreatedEvent(OmsOrder order) {
//        try {
//            OrderCreatedEvent event = new OrderCreatedEvent();
//            event.setOrderId(order.getId());
//            event.setOrderSn(order.getOrderSn());
//            event.setMemberId(order.getMemberId());
//            event.setTotalAmount(order.getTotalAmount());
//            event.setCreateTime(LocalDateTime.now());
//
//            applicationEventPublisher.publishEvent(event);
//            log.info("【事件发布】订单创建事件已发布，订单号: {}", order.getOrderSn());
//
//        } catch (Exception e) {
//            log.error("【事件发布】发布订单创建事件失败: ", e);
//        }
//    }














    /**
     * 支付后更新订单
     */
    private void updateOrderAfterPayment(String orderSn, PaymentChannelEnum paymentMethod, boolean success) {
        if (success) {
            // 支付成功，更新订单状态
            this.update(new LambdaUpdateWrapper<OmsOrder>()
                    .set(OmsOrder::getStatus, 2)  // 2=待发货
                    .set(OmsOrder::getPaymentMethod, paymentMethod.getValue())
                    .set(OmsOrder::getPaymentTime, new Date())
                    .eq(OmsOrder::getOrderSn, orderSn));

            log.info("【支付】订单支付成功，订单号: {}", orderSn);
        } else {
            // 支付失败，记录日志
            log.warn("【支付】订单支付失败，订单号: {}", orderSn);
        }
    }


    /**
     *          TODO            余额支付处理
     *                      业务流程：扣减余额 → 扣减库存 → 更新订单状态 → 清理购物车
     *
     * @param order 订单实体
     * @return 支付是否成功
     */
    private Boolean balancePay(OmsOrder order) {
        // 扣减余额

        log.info("1. 扣减用户余额");
        Long memberId = order.getMemberId();
        Long payAmount = order.getPaymentAmount();
        Result<?> deductBalanceResult = memberFeignClient.deductBalance(memberId, payAmount);
        Assert.isTrue(Result.isSuccess(deductBalanceResult), "扣减账户余额失败");

        // 扣减库存
        log.info("2. 扣减商品库存");
        skuFeignClient.deductStock(order.getOrderSn());

        // 更新订单状态
        log.info("3. 更新订单状态为已支付");
        order.setStatus(OrderStatusEnum.PAID);
        order.setPaymentChannel(PaymentChannelEnum.BALANCE);
        order.setPaymentMethod(PaymentMethodEnum.JSAPI);
        order.setPaymentTime(LocalDateTime.now());
        this.updateById(order);


        // 支付成功删除购物车已勾选的商品
        log.info("4. 支付成功删除购物车中已勾选的商品");
        cartService.removeCheckedItem();
        return Boolean.TRUE;
    }


    /**
     *       TODO     支付成功后续操作
     *
     */
    private Result aftrtPay(String appId, String orderSn, Long paymentAmount) {
        return null;

    }

    /**
     *            TODO              关闭未支付订单
     *                          通常由定时任务或用户手动触发
     *
     * @param orderSn 订单编号
     * @return 是否关闭成功
     */
    @Override
    public boolean closeOrder(String orderSn) {


        log.info(" 只关闭待支付状态的订单");
        return this.update(new LambdaUpdateWrapper<OmsOrder>()
                .eq(OmsOrder::getOrderSn, orderSn)
                .eq(OmsOrder::getStatus, OrderStatusEnum.UNPAID.getValue())
                .set(OmsOrder::getStatus, OrderStatusEnum.CANCELLED.getValue())   // 更新为已取消状态
        );
    }

    /**
     *      TODO                    删除订单
     *                          只有已取消或待支付的订单可以删除
     *
     * @param orderId 订单ID
     * @return 是否删除成功
     */
    @Override
    public boolean deleteOrder(Long orderId) {

        log.info(" 查询订单是否存在");
        OmsOrder order = this.getById(orderId);
        Assert.isTrue(order != null, "删除失败,订单不存在！");

        log.info(" 校验订单状态：只有已取消或待支付的订单可以删除");
        Assert.isTrue(
                OrderStatusEnum.CANCELLED.getValue().equals(order.getStatus())
                        || OrderStatusEnum.UNPAID.getValue().equals(order.getStatus())
                ,
                "当前状态订单不能删除"
        );

        log.info(" 物理删除订单");
        return this.removeById(orderId);
    }


    /**
     * 根据orderSn获取到订单
     */
    @Override
    public OmsOrderForm getOmsOrderByOrderNo(String orderSn) {
        OmsOrder omsOrder = this.getOne(new
                LambdaQueryWrapper<OmsOrder>()
                .eq(OmsOrder::getOrderSn, orderSn));
        Assert.isTrue(omsOrder != null, "订单不存在");
        log.info("根据订单号查询订单OmsOrder:{}",omsOrder);

        OmsOrderForm omsOrderForm = omsOrderConverter.toForm(omsOrder);

        return omsOrderForm;

    }





    /**
     *           TODO               获取订单的商品明细信息
     *                          根据不同的下单方式获取商品信息：
     *                          1. 直接购买：传入skuId，数量为1
     *                          2. 购物车结算：不传skuId，获取购物车中选中的商品
     *
     * @param skuId 直接购买的商品ID，购物车结算时为null
     * @param memberId 用户ID
     * @return 订单商品明细列表
     */
    private List<OrderItemDTO> getOrderItems(Long skuId, Long memberId) {
        List<OrderItemDTO> orderItems;
        if (skuId != null) {  // 直接购买


            orderItems = new ArrayList<>();
            log.info("直接购买流程");


            SkuInfoDTO skuInfoDTO = skuFeignClient.getSkuInfo(skuId);
            log.info("查询商品详细信息:{}", skuInfoDTO);

            OrderItemDTO orderItemDTO = new OrderItemDTO();
            orderItemDTO.setSkuId(skuId);


            log.info("拷贝商品属性到订单项");
            BeanUtil.copyProperties(skuInfoDTO, orderItemDTO);
            orderItemDTO.setSkuId(skuInfoDTO.getId());

            log.info("直接购买商品的数量固定为1");
            orderItemDTO.setQuantity(1); // 直接购买商品的数量为1
            orderItems.add(orderItemDTO);
        } else { // 购物车结算

            log.info("购物车结算流程");

            List<CartItemDto> cartItems = cartService.listCartItems(memberId);
            log.info("获取用户购物车中的所有商品cartItems:{}",cartItems);

            orderItems = cartItems.stream()
                    .filter(CartItemDto::getChecked)    // 只处理选中的商品
                    .map(cartItem -> {
                        OrderItemDTO orderItemDTO = new OrderItemDTO();

                        //传递购买数量
                        orderItemDTO.setQuantity(cartItem.getCount());

                        BeanUtil.copyProperties(cartItem, orderItemDTO);
                        return orderItemDTO;
                    }).collect(Collectors.toList());
            log.info("过滤出选中的商品，并转换为订单项orderItems:{}",orderItems);
        }

        return orderItems;
    }

    /**
     *     TODO         生成商户订单号（防重复）
     *              订单号生成规则：时间戳(13位) + 3位随机数 + 用户ID后5位
     *              总长度：13 + 3 + 5 = 21位
     *              设计思路参考美团点评订单号生成方案，保证唯一性和可读性
     *
     * @param memberId 会员ID
     * @return 唯一的订单编号
     */
    private String generateTradeNo(Long memberId) {
        // 用户id前补零保证五位，对超出五位的保留后五位

        log.info("用户id前补零保证五位，对超出五位的保留后五位");
        String userIdFilledZero = String.format("%05d", memberId);
        String fiveDigitsUserId = userIdFilledZero.substring(userIdFilledZero.length() - 5);
        // 在前面加上wxo（wx order）等前缀是为了人工可以快速分辨订单号是下单还是退款、来自哪家支付机构等
        // 将时间戳+3位随机数+五位id组成商户订单号，规则参考自<a href="https://tech.meituan.com/2016/11/18/dianping-order-db-sharding.html">大众点评</a>

        // 订单号组成：时间戳 + 3位随机数 + 用户ID后5位
        // 优点：
        // 1. 时间戳保证趋势递增，利于数据库分页查询
        // 2. 随机数防止同一毫秒内的冲突
        // 3. 用户ID后5位便于人工识别订单归属
        log.info("订单号组成：时间戳 + 3位随机数 + 用户ID后5位");
        log.info("1. 时间戳保证趋势递增，利于数据库分页查询");
        log.info("2. 随机数防止同一毫秒内的冲突");
        log.info("3. 用户ID后5位便于人工识别订单归属");
        return System.currentTimeMillis() + RandomUtil.randomNumbers(3) + fiveDigitsUserId;
    }


    //-------------------------------------------------------------

    /**
     * 获取订单统计信息
     */
    @Override
    @Cacheable(
            value = "order:statistics",
            key = "T(java.util.Objects).toString(#query?.startDate,'') + '_' + T(java.util.Objects).toString(#query?.endDate,'')"
    )
    public OrderStatisticsVO  getOrderStatistics(OrderPageQuery queryParams) {

        OrderStatisticsVO result = new OrderStatisticsVO();

        try {
            // 1. 查询各状态订单数量  状态统计（数据库是数字） // 1. 状态统计（@MapKey 返回）

            List<OrderStatusCountDTO> dtoList = baseMapper.getOrderStatusCounts(queryParams);

            Map<Integer, Integer> statusCountsMap =
                    dtoList.stream()
                            .collect(Collectors.toMap(
                                    OrderStatusCountDTO::getStatus,
                                    OrderStatusCountDTO::getCount
                            ));

            // 2. 初始化统计结果 转换成枚举名
            Map<String, Integer> statusCounts = new HashMap<>();
            int total = 0;


            // 3. 转换结果格式
            for (Map.Entry<Integer, Integer> entry : statusCountsMap.entrySet()) {
                Integer statusCode = entry.getKey();
                Integer count = entry.getValue();
                OrderStatusEnum statusEnum = OrderStatusEnum.of(statusCode);
                statusCounts.put(statusEnum.name(), count);
                total += count;
            }

            // 4. 设置总数
            result.setStatusCounts(statusCounts);
            result.setTotal(total);

            // 5. 查询今日数据
            Integer todayOrderCount = getTodayOrderCount(queryParams);
            Integer pendingCount = getPendingOrderCount(queryParams);
            Long todayIncome = getTodayIncome(queryParams);

            // 2. 今日订单数
            result.setTodayOrderCount(todayOrderCount);
            // 3. 待处理订单数
            result.setPendingCount(pendingCount);
            // 4. 今日收入
            result.setTodayIncome(todayIncome);

            log.info("获取订单统计信息: {}", result);

        } catch (Exception e) {
            log.error("查询订单统计失败", e);
            throw new BusinessException("统计查询失败");
        }

        return result;
    }

    /**
     * 查询今日订单数量
     */
    private Integer getTodayOrderCount(OrderPageQuery queryParams) {
        // 创建今天的查询条件
        OrderPageQuery todayQuery = new OrderPageQuery();
        BeanUtils.copyProperties(queryParams, todayQuery);

        // 设置今天的时间范围
        LocalDate today = LocalDate.now();
//        todayQuery.setStartTime(today.atStartOfDay()); // 今天 00:00:00
//        todayQuery.setEndTime(today.atTime(23, 59, 59));  // 今天 23:59:59
        todayQuery.setStartDate(today); // 今天 00:00:00
        todayQuery.setEndDate(today);  // 今天 23:59:59

        return this.baseMapper.selectCountByQuery(todayQuery);
    }

    /**
     * 查询待处理订单数量
     */
    private Integer getPendingOrderCount(OrderPageQuery queryParams) {
        // 待处理订单：待付款 + 待发货
        OrderPageQuery pendingQuery = new OrderPageQuery();
        BeanUtils.copyProperties(queryParams, pendingQuery);

        // 重置状态，查询特定状态
        pendingQuery.setStatus(null);

        return this.baseMapper.selectCountByCondition(
                pendingQuery,
                Arrays.asList(OrderStatusEnum.UNPAID.getValue(), OrderStatusEnum.PAID.getValue())  // 待付款(0)和待发货(1)
        );
    }

    /**
     * 查询今日收入
     */
    private Long getTodayIncome(OrderPageQuery queryParams) {
        try {
                OrderPageQuery todayQuery = new OrderPageQuery();
                BeanUtils.copyProperties(queryParams, todayQuery);

                LocalDate today = LocalDate.now();
//                todayQuery.setStartTime(today.atStartOfDay()); // 今天 00:00:00
//                todayQuery.setEndTime(today.atTime(23, 59, 59));  // 今天 23:59:59
                todayQuery.setStartDate(today); // 今天 00:00:00
                todayQuery.setEndDate(today);  // 今天 23:59:59

                log.info("查询今日收入，时间范围: {} - {}", todayQuery.getStartDate(), todayQuery.getEndDate());

                // 调用 Mapper
                Long todayIncome = this.baseMapper.selectTodayIncome(queryParams);

                log.info("今日收入查询结果: {}", todayIncome);

                // 处理 null 值
                return todayIncome != null ? todayIncome : 0;

        } catch (Exception e) {
            log.error("查询今日收入失败", e);
            throw new BusinessException("查询今日收入失败");
        }
    }

    //-------------------------------------------------------------

    // 创建专门的线程池用于并行查询
    private static final ExecutorService queryExecutor = Executors.newFixedThreadPool(
            5,
            new ThreadFactoryBuilder()
                    .setNameFormat("order-query-thread-%d")
                    .build()
    );

    /**
     * 获取订单分页和统计信息（业务编排） 一个接口干两件事，违反单一职责
     */
    @Override
    public OrderPageWithStatsVO getOrderPageWithStatistics(OrderPageQuery queryParams) {
        log.info("开始查询订单分页和统计信息，参数：{}", queryParams);
        OrderPageWithStatsVO result = new OrderPageWithStatsVO();

        // 并行查询分页数据和统计信息
        CompletableFuture<IPage<OrderPageVO>> pageFuture =
                CompletableFuture.supplyAsync(() ->
                        {
                            log.info("开始查询订单分页数据");
                            return this.getOrderPage(queryParams);
                        }, queryExecutor)
                        .exceptionally(e -> {
                        log.error("查询订单分页数据失败", e);
                        return null;
                });

        CompletableFuture<OrderStatisticsVO> statsFuture =
                CompletableFuture.supplyAsync(() ->
                        {
                            log.info("开始查询订单统计信息");
                            return this.getOrderStatistics(queryParams);
                        }, queryExecutor)
                        .exceptionally(e -> {
                        log.error("查询订单统计信息失败", e);
                        return new OrderStatisticsVO();
                });

        // 等待结果
        CompletableFuture.allOf(pageFuture, statsFuture)
                .completeOnTimeout(null, 10, TimeUnit.SECONDS)
                .join();

        try {
            IPage<OrderPageVO> pageResult = pageFuture.get(5, TimeUnit.SECONDS);
            OrderStatisticsVO statistics = statsFuture.get(5, TimeUnit.SECONDS);

            if (pageResult == null) {
                log.error("订单分页查询结果为null");
                throw new BusinessException("订单查询失败");
            }

            // 设置分页信息
            result.setList(pageResult.getRecords());
            result.setPageNum(pageResult.getCurrent());
            result.setPageSize(pageResult.getSize());
            result.setTotal(pageResult.getTotal());
            result.setPages(pageResult.getPages());
            result.setHasNextPage(pageResult.getCurrent() < pageResult.getPages());

            // 设置统计信息
            if (statistics != null) {
                result.setStatusCounts(statistics.getStatusCounts());
                result.setTodayOrderCount(statistics.getTodayOrderCount());
                result.setPendingCount(statistics.getPendingCount());
                result.setTodayIncome(statistics.getTodayIncome());
            }

            log.info("订单分页和统计信息查询成功，共{}条记录", result.getTotal());

        } catch (Exception e) {
            log.error("查询订单分页和统计信息失败", e);
            throw new BusinessException("查询失败");
        }

        return result;
    }


    /**
     * 更新订单支付状态
     */
    @Transactional(rollbackFor = Exception.class)
    public boolean updateOrderPaymentStatus(OmsOrder order, PaymentSuccessMessage message) {
        try {
            // 更新订单状态
            order.setStatus(OrderStatusEnum.PAID);  // 已支付,待发货
            order.setTransactionId(message.getTransactionId());
            order.setOutTradeNo(message.getPaymentNo());           // ✅ 补支付单号
            order.setPaymentTime(
                    message.getPaymentTime()
                            .atZone(ZoneId.systemDefault())
                            .toLocalDateTime()
            );

            order.setUpdateTime(LocalDateTime.now());

            int rows = this.baseMapper.updateById(order);

            if (rows <= 0) {
                log.error("更新订单状态失败: OrderSn={}", order.getOrderSn());
                return false;
            }

            log.info("订单状态更新成功: orderSn={}, status={}->{}, payStatus={}->{}",
                    order.getOrderSn(),
                    OrderStatusEnum.UNPAID.getLabel(),
                    OrderStatusEnum.PAID.getLabel()
//                    PayStatusEnum.UNPAID.getDesc(),
//                    PayStatusEnum.PAID.getDesc()
            );

            return true;

        } catch (Exception e) {
            log.error("更新订单状态异常: orderNo={}", order.getOrderSn(), e);
            throw new BusinessException("更新订单状态失败");
        }
    }


    /**
     * 根据订单号查询订单
     */
    @Override
    public OmsOrder getByOrderNo(String orderNo) {
        if (!StringUtils.hasText(orderNo)) {
            log.warn("查询订单：订单号为空");
            return null;
        }

        try {
            // 查询订单
//            OmsOrder order = this.baseMapper.selectByOrderNo(orderNo);

            OmsOrder order = this.baseMapper.selectByOrderNo(orderNo);

            if (order == null) {
                log.warn("查询订单：订单不存在，orderNo={}", orderNo);
                return null;
            }

            log.debug("查询订单成功：orderNo={}, status={}", orderNo, order.getStatus());
            return order;

        } catch (Exception e) {
            log.error("查询订单异常：orderNo={}", orderNo, e);
            throw new BusinessException("查询订单失败");
        }
    }


    /**
     * 根据订单号获取订单ID
     */
    @Override
    public Long getOrderIdByOrderNo(String orderSn) {

        if (org.springframework.util.StringUtils.isEmpty(orderSn)) {
            throw new IllegalArgumentException("订单号不能为空");
        }

        LambdaQueryWrapper<OmsOrder> wrapper =
                new LambdaQueryWrapper<>();

        wrapper
                .eq(OmsOrder::getOrderSn, orderSn)
                .eq(OmsOrder::getDeleted, 0)
                .select(OmsOrder::getId)
                .last("limit 1");

        OmsOrder order = this.baseMapper.selectOne(wrapper);

        if (order == null) {
            throw new RuntimeException(
                    "订单不存在，orderSn=" + orderSn
            );
        }

        return order.getId();
    }



    //微信发货管理服务实现（生产级）-----------------------------------------------------------------------------


    /**
     * 状态变为【已发货】
     * ✅ **业务驱动**
     * ✅ **事务保护**
     */
    @Override
    @Transactional
    public void markAsShipped(String orderSn,ShipOrderDTO dto) {

        OmsOrder order = this.getByOrderNo(orderSn);

        if (order == null) {
            throw new BusinessException("订单不存在");
        }

        if (!OrderStatusEnum.PAID.equals(order.getStatus())) {
            throw new BusinessException("订单状态异常");
        }

        // 1️微信发货
        JsonNode json = this.uploadShipping(orderSn,dto);

        if (json.has("errcode") && json.get("errcode").asInt() == 0) {

            // 2️本地状态变更
            order.setStatus(OrderStatusEnum.SHIPPED);
            this.baseMapper.updateById(order);

            log.info("✅ 订单发货成功 orderSn={}", orderSn);
        } else {
            throw new BusinessException("微信发货失败");
        }
    }



    /**
     * 1. 录入发货信息（以自有系统为准） 人工发货（完整完善版）
     * @param orderSn 自家系统的订单orderSn
     */
    @Override
    public JsonNode uploadShipping(String orderSn, ShipOrderDTO dto) {

        // ====== Step 1: 从自家数据库取订单 （唯一真理源）======
        OmsOrder order = this.getByOrderNo(orderSn);
        if (order == null) {
            throw new RuntimeException("订单不存在，orderSn: " + orderSn);
        }

        Long orderId = order.getId(); // ✅ 直接用

        if (orderId == null) {
            throw new RuntimeException("订单不存在，orderId: " + orderId);
        }

        // ====== Step 2: 取发货信息 查下单时已保存的发货信息 "查"是一定有的，"写"是在微信成功之后。======

        /*
        *       下单✅ 订单服务
                发货❌ 只读地址
                发货✅ 回填物流信息
        * */
        OmsOrderDelivery delivery = omsOrderDeliveryService.selectByOrderId(orderId);

        if (delivery == null) {
            throw new RuntimeException("发货信息不存在，订单ID: " + orderId);
        }

        // 	 * 物流状态只回填物流字段 ======
        if (delivery.getDeliveryStatus() == OrderDeliveryStatusEnum.SYNCED) {
            log.warn("订单已同步微信，跳过。orderId={}", orderId);
            ObjectNode skipNode = weChatApiClient.createObjectNode();
            skipNode.put("code", "SKIPPED");
            skipNode.put("msg", "already synced");
            return skipNode;
        }

        // 回填前端传来的物流信息 回填物流信息（人工）
        delivery.setDeliveryCompany(dto.getLogisticsCompany());
        delivery.setDeliverySn(dto.getTrackingNo());
        delivery.setRemark(dto.getRemark());
        delivery.setDeliveryStatus(OrderDeliveryStatusEnum.PENDING);        // 未同步
        delivery.setDeliveryTime(new Date()); // 发货时间
        omsOrderDeliveryService.updateById(delivery);

        // ✅ 微信发货
        return doUploadShipping(order, delivery,dto);


    }


    /**
     * 自动发货（定时任务 / 支付回调 / MQ 消费 调用）
     * 所有参数从 DB 读取，不需要前端 DTO
     */
    @Transactional(rollbackFor = Exception.class)
    @Override
    public JsonNode autoUploadShipping(String orderSn) {

        log.info("【自动发货】开始，orderSn={}", orderSn);

        OmsOrder order = getByOrderNo(orderSn);
        if (order == null) {
            throw new RuntimeException("订单不存在");
        }

        OmsOrderDelivery delivery =
                omsOrderDeliveryService.selectByOrderId(order.getId());

        if (delivery == null) {
            throw new RuntimeException("发货信息不存在");
        }

        if (StrUtil.hasBlank(
                delivery.getDeliveryCompany(),
                delivery.getDeliverySn())) {
            throw new RuntimeException("物流信息不完整");
        }

        if (delivery.getDeliveryStatus() == OrderDeliveryStatusEnum.SYNCED) {
            log.info("微信发货已同步，跳过 orderSn={}", orderSn);
            return buildSkippedResult();
        }

        // ✅ 直接从 DB 构造 ShipOrderDTO，复用手动发货逻辑
        ShipOrderDTO dto = new ShipOrderDTO();
        dto.setTrackingNo(delivery.getDeliverySn());
        dto.setLogisticsCompany(delivery.getDeliveryCompany());
        dto.setLogisticsType(order.getLogisticsType().getCode()); // 从订单上取，可能为 null

        // ✅ 微信发货
        // 发货时直接使用 clientId（✅ 正确）   // ✅ 直接调已有的手动发货方法，不用再写一套
        return doUploadShipping(order, delivery,dto);
    }


    /**
     * 微信发货【真正执行微信侧发货同步的核心方法】
     *
     * 职责说明：
     * 1. 组装微信发货所需的所有参数
     * 2. 调用微信发货接口
     * 3. 成功后更新本地发货状态
     *
     * ⚠️ 注意：
     * - 此方法不应包含 Seata 全局事务
     * - 失败直接抛异常，由外层决定是否回滚订单状态
     * doUploadShipping的参数应该用 ShipOrderDTO（或专门的 UploadShippingDTO），不直接用 OmsOrderDelivery。
     */
    private JsonNode doUploadShipping(OmsOrder omsOrder,OmsOrderDelivery delivery, ShipOrderDTO shipOrderDTO){


        log.info("【微信发货】开始处理订单发货同步，OrderSn={}",
                omsOrder.getOrderSn());


        // ========================
        // Step 1: 查询订单商品信息
        // ========================
        List<OmsOrderItem> orderItems=  omsOrderItemService.listByOrderId(omsOrder.getId());
        if (CollUtil.isEmpty(orderItems)) {
            log.error("【微信发货】订单商品为空，无法生成商品描述，OrderSn={}", omsOrder.getOrderSn());
            throw new RuntimeException("订单商品为空，无法同步微信发货");
        }
//        String itemDesc = orderItems.stream()
//                .map(i -> i.getSpuName()
//                        + (org.apache.commons.lang3.StringUtils.isNotBlank(i.getSkuName())
//                        ? "【" + i.getSkuName() + "】"
//                        : "")
//                        + " x" + i.getQuantity())
//                .collect(Collectors.joining("；"));

        // ========================
        // Step 2: 生成微信商品概述（item_desc）
        // 示例：iPhone 15 Pro【黑色 256G】 x1；官方硅胶壳【午夜色】 x2
        // ========================
        List<WeChatApiClient.ItemDesc>  itemDescs = orderItems.stream()
                .map(item -> new WeChatApiClient.ItemDesc(
                        item.getSpuName() + "【" + item.getSkuName() + "】",
                        item.getQuantity()
                ))
                .collect(Collectors.toList());

        //iPhone 15 Pro【黑色 256G】 x1；官方硅胶壳【午夜色】 x2
        log.info("【微信发货】生成 itemDescs（微信推荐格式）:{}",itemDescs);

        // ========================
        // Step 3: 获取用户 OpenID
        // ========================
        Long memberId = omsOrder.getMemberId();
        // 2. 根据 memberId 远程调用或查库获取用户信息,获取用户的微信OpenID
        log.info("【微信发货】开始获取用户OpenID，memberId={}", memberId);
        Result<String> openIdResult = memberFeignClient.getOpenIdByMemberId(memberId);
        if (openIdResult == null || openIdResult.getData() == null) {
            log.error("【微信发货】获取用户OpenID失败，memberId={}", memberId);
            throw new RuntimeException("获取用户OpenID失败，memberId=" + memberId);
        }


        String openId = openIdResult.getData();
        log.info("【微信发货】用户OpenID获取成功，openId={}", openId);

        if (StrUtil.isBlank(openId)) {
            log.error("【微信发货】用户OpenID为空，memberId={}", memberId);
            throw new RuntimeException("用户openid不存在，memberId=" + memberId);
        }


        // ========================
        // 1. 校验 outTradeNo
        if (StringUtils.isBlank(omsOrder.getOutTradeNo())) {

            log.warn("【微信发货】订单outTradeNo为空，尝试从pay_order反查，orderSn={}", omsOrder.getOrderSn());

        }

        // 2. 从OmsOrder服务获取微信支付单号
        String transactionId = omsOrder.getTransactionId();

//        String transactionId =
//                payFeignClient.getThirdTransactionNoByOmsOrderSn(omsOrder.getOutTradeNo());
//        log.info("【微信发货】调用Pay获取transactionId, oms中的OrderSn={}, oms中的outTradeNo={}, Pay中的transactionId={}",
//                omsOrder.getOrderSn(),
//                omsOrder.getOutTradeNo(),
//                transactionId);

        // 3. 校验 transactionId,微信 transaction_id是 420000+ 16位随机数字，
        // 总共 28 位左右，但你没必要在校验里写死前缀——万一以后微信换格式了呢。
        if (StringUtils.isBlank(transactionId)) {
            throw new BusinessException("【微信发货】微信支付单号未回写，无法发货");
        }
        if (!transactionId.startsWith("420000")&& transactionId.length() < 10) {
            throw new BusinessException("【微信发货】微信支付单号格式非法");
        }


        // 4. 判断发货方式（从订单/配置读取）
        LogisticsTypeEnum logisticsType = DoUploadShippingUtils.determineLogisticsType(omsOrder,shipOrderDTO);


        List<WeChatApiClient.ShippingItem> shippingItems = new ArrayList<>();
        log.info("【微信发货】logisticsType={}, shippingItems size={}, trackingNo={}, expressCode={}",
                logisticsType,
                shippingItems != null ? shippingItems.size() : "null",
                shipOrderDTO != null ? shipOrderDTO.getTrackingNo() : "N/A",
                shipOrderDTO != null ? shipOrderDTO.getLogisticsCompanyCode() : "N/A");

        if (logisticsType == LogisticsTypeEnum.LOCAL_DELIVERY) {
            // 物流配送：从订单物流表读取真实单号
            OmsOrderDelivery orderDelivery = orderDeliveryService.selectByOrderId(omsOrder.getId());
            shippingItems.add(new WeChatApiClient.ShippingItem(
                    orderDelivery.getDeliverySn(),
                    orderDelivery.getDeliveryCompanyCode(), // 必须是微信编码，如 "SF"
                    DoUploadShippingUtils.maskPhone(delivery.getReceiverPhone()) // 可选脱敏
            ));
        }
        // logisticsType=2 时 shippingItems 留空，builder 里会自动处理

        // 5. 构建请求体
        ObjectNode requestBody = weChatApiClient.buildShippingRequestBody(
                omsOrder.getTransactionId(), // 或者 transaction_id，取决于你存的是哪个。 order.getOutTradeNo()（即 PAY20260726000016）——这是个商户订单号！
                logisticsType,
                shippingItems,
                itemDescs,
                openId
        );

        log.info("【微信发货】微信请求体组装完成，OrderSn={}, transactionId={}, trackingNo={}，请求体requestBody: {}",
                omsOrder.getOrderSn(),
                transactionId,
                delivery.getDeliverySn(),
                requestBody);

        // ========================
        // Step 5: 调用微信发货接口
        // ========================
        log.info("【微信发货】开始调用微信发货接口，orderSn={}", omsOrder.getOrderSn());
        JsonNode result = weChatApiClient.uploadShippingInfo(
                omsOrder.getClientId(),
                requestBody
        );

        log.info("【微信发货】微信发货接口返回，orderSn={}, result={}",
                omsOrder.getOrderSn(), result);

        // ✅ 成功才标记
        if (result.has("errcode") && result.get("errcode").asInt() == 0) {

            log.info("【微信发货】微信发货成功，开始更新本地发货状态，orderSn={}", omsOrder.getOrderSn());

            delivery.setDeliveryStatus(OrderDeliveryStatusEnum.SYNCED);
            delivery.setDeliveryTime(new Date());
            omsOrderDeliveryService.updateById(delivery);

            log.info("【微信发货】本地发货状态更新成功，orderSn={}, deliverySn={}",
                    omsOrder.getOrderSn(), delivery.getDeliverySn());
        }else {
            int errCode = result.has("errcode") ? result.get("errcode").asInt() : -1;
            String errMsg = result.has("errmsg") ? result.get("errmsg").asText() : "unknown";

            log.error("【微信发货】微信发货失败，orderSn={}, errcode={}, errmsg={}",
                    omsOrder.getOrderSn(), errCode, errMsg);

            throw new RuntimeException(
                    "微信发货失败，errcode=" + errCode + ", errmsg=" + errMsg
            );
        }

        return result;
    }

    /*
    * 公共跳过返回（幂等）
    * */
    private JsonNode buildSkippedResult() {
        ObjectNode node = weChatApiClient.createObjectNode();
        node.put("code", "SKIPPED");
        node.put("msg", "already synced");
        return node;
    }


    /**
     * 2. 提醒用户确认收货
     * @param orderSn 自家系统的订单orderSn
     */
    @Override
    public JsonNode notifyConfirmReceive(String orderSn) {

        // ====== Step 1: 从自家数据库取订单 ======
        OmsOrder order = this.getByOrderNo(orderSn);
        if (order == null) {
            throw new RuntimeException("订单不存在，orderSn: " + orderSn);
        }

        ObjectNode body = weChatApiClient.createObjectNode();

        ObjectNode orderKey = body.putObject("order_key");
        orderKey.put("order_number_type", 2);
        orderKey.put("transaction_id", order.getTransactionId());

        // 秒级时间戳
        body.put("received_time", System.currentTimeMillis() / 1000);

        return weChatApiClient.notifyConfirmReceive(order.getClientId(), body);
    }

    /**
     * 3. 查询订单状态
     * @param orderSn 自家系统的订单orderSn
     */
    @Override
    public JsonNode queryOrder( String orderSn) {

        // ====== Step 1: 从自家数据库取订单 ======
        OmsOrder order = this.getByOrderNo(orderSn);
        if (order == null) {
            throw new RuntimeException("订单不存在，orderSn: " + orderSn);
        }


        ObjectNode body = weChatApiClient.createObjectNode();
        body.put("transaction_id", order.getTransactionId());

        return weChatApiClient.getOrderStatus(order.getClientId(), body);
    }

    //-----------------------------------------------------------------------------

    /*
     * 订单支付
     * */
    @Override
    @GlobalTransactional
    public PaymentParamsVO payOrder(PaymentRequestFEToOmsDTO form) {

        // 1. 校验订单状态（OMS 职责）
        OmsOrderForm order = this.getOmsOrderByOrderNo(form.getOrderSn());
        if (!OrderStatusEnum.UNPAID.equals(order.getStatus())) {
            throw new BizException("订单不可支付");
        }

        // 7. 获取用户的微信OpenID
        Long memberId = JwtSecurityUtils.getMemberId();
        Result<String> openIdResult = memberFeignClient.getOpenIdByMemberId(memberId);
        String openId = openIdResult.getData();
        log.info("【payOrder】获取用户OpenID，会员ID: {},openId:{}", memberId,openId);


        BigDecimal  reqAmountYuan = form.getPaymentAmount();
        Long payAmountFen = yuanToFen(reqAmountYuan); // ✅ 元转分   BigDecimal元 转 BIGINT 分


        //构建PaymentRequestOmsToPayDTO
        PaymentRequestOmsToPayDTO paymentRequestOmsToPayDTO = new PaymentRequestOmsToPayDTO();
        paymentRequestOmsToPayDTO.setOrderSn(form.getOrderSn());
        paymentRequestOmsToPayDTO.setBizType(PaymentBizTypeEnum.ORDER_PAY);
        paymentRequestOmsToPayDTO.setUserId(memberId);
        paymentRequestOmsToPayDTO.setPaymentAmount(payAmountFen);
        paymentRequestOmsToPayDTO.setPaymentChannel(form.getPaymentChannel());
        paymentRequestOmsToPayDTO.setPaymentMethod(form.getPaymentMethod());
        paymentRequestOmsToPayDTO.setOpenId(openId);
        log.info("【Oms-payOrder】构建paymentRequestOmsToPayDTO：{}",paymentRequestOmsToPayDTO);


        // 2. 调用 Pay（只调一次）
        return payFeignClient.createPaymentOmsToPay(paymentRequestOmsToPayDTO);

    }


    /**
     * BigDecimal 元 → Long 分
     */
    private Long yuanToFen(BigDecimal amountYuan) {
        return amountYuan
                .setScale(2, RoundingMode.HALF_UP)
                .multiply(BigDecimal.valueOf(100))
                .longValueExact();
    }


    /*
     * 处理订单支付后
     * */
    @Override
    public void handleOrderPaid(String paymentNo, String orderSn) {

        // 1. 查订单（以 orderNo 为主键）
        OmsOrder omsOrder = baseMapper.selectByOrderNo(orderSn);
        if (omsOrder == null) {
            throw new BusinessException("订单不存在");
        }

        // 2. 状态机校验（已支付直接返回）
        // 2. 幂等校验（订单维度）
        if (OrderStatusEnum.PAID.equals(omsOrder.getStatus())) {
            return;
        }

        // 3. 二次确认支付结果（关键）
        PayOrderVO payOrder = payFeignClient.getPayOrderByOmsOrderSn(orderSn);
        if (!PaymentStatusEnum.PAID.equals(payOrder.getPaymentStatus())) {
            throw new BusinessException("支付未完成");
        }

        // 4. 校验订单与支付单匹配
        if (!paymentNo.equals(omsOrder.getOutTradeNo())) {
            throw new BusinessException("支付单与订单不匹配");
        }

        // 5. 更新订单状态（只改订单）
        this.markPaid(orderSn);

        // 6. 发货 / 开通权益
//        deliverService.deliver(orderSn);
    }


    /*
     * 标记已支付
     * */
    @Override
    public void markPaid(String orderSn) {

        boolean updated = update(
                new LambdaUpdateWrapper<OmsOrder>()
                        .eq(OmsOrder::getOrderSn, orderSn)
                        .eq(OmsOrder::getStatus, OrderStatusEnum.UNPAID)
                        .eq(OmsOrder::getDeleted, 0)
                        .set(OmsOrder::getStatus, OrderStatusEnum.PAID)
                        .set(OmsOrder::getPaymentTime, LocalDateTime.now())
                        .set(OmsOrder::getUpdateTime, LocalDateTime.now())
        );

        if (!updated) {
            // 同上逻辑
            OmsOrder order = getOne(
                    Wrappers.<OmsOrder>lambdaQuery()
                            .eq(OmsOrder::getOrderSn, orderSn)
                            .last("LIMIT 1")
            );
            if (order != null && OrderStatusEnum.PAID.equals(order.getStatus())) {
                log.info("订单已支付，幂等忽略, orderSn={}", orderSn);
                return;
            }
            throw new BizException("订单支付失败，状态异常");
        }
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void cancelOrder(String orderSn) {

        // 1. 获取租户 ID
        Long tenantId = JwtSecurityUtils.getTenantId();
        if (tenantId == null) {
            throw new BusinessException("租户信息不存在");
        }


        // 2. 查询订单（带租户隔离）
        OmsOrder order = this.baseMapper.selectOne(
                Wrappers.<OmsOrder>lambdaQuery()
                        .eq(OmsOrder::getOrderSn, orderSn)
                        .eq(OmsOrder::getTenantId, tenantId)
        );

        if (order == null) {
            throw new BusinessException("订单不存在");
        }

        // 2. 校验订单状态（只有待付款才能取消）
        if (!OrderStatusEnum.UNPAID.equals(order.getStatus())) {
            throw new BusinessException("当前订单状态无法取消");
        }

        // 3. 更新订单状态为已取消
        order.setStatus(OrderStatusEnum.CANCELLED);
        order.setUpdateTime(LocalDateTime.now());
        this.baseMapper.updateById(order);
        log.info("订单取消成功, orderSn={}", orderSn);
    }


    @Override
    @Transactional(rollbackFor = Exception.class)
    public void confirmReceipt(String orderSn) {
        // 1. 获取租户
        Long tenantId = JwtSecurityUtils.getTenantId();
        if (tenantId == null) {
            throw new BusinessException("租户信息不存在");
        }

        // 2. 查询订单
        OmsOrder order = this.baseMapper.selectOne(
                Wrappers.<OmsOrder>lambdaQuery()
                        .eq(OmsOrder::getOrderSn, orderSn)
                        .eq(OmsOrder::getTenantId, tenantId)
        );

        if (order == null) {
            throw new BusinessException("订单不存在");
        }

        // 3. 校验状态（只有已发货才能确认收货）
        if (!OrderStatusEnum.SHIPPED.equals(order.getStatus())) {
            throw new BusinessException("当前订单状态无法确认收货");
        }

        // 4. 乐观锁更新：SHIPPED → COMPLETE
        OmsOrder updateEntity = new OmsOrder();
        updateEntity.setId(order.getId());
        updateEntity.setStatus(OrderStatusEnum.COMPLETED);
        updateEntity.setReceiveTime(LocalDateTime.now());  // 确认收货时间
        updateEntity.setUpdateTime(LocalDateTime.now());

        int rows = this.baseMapper.update(
                updateEntity,
                Wrappers.<OmsOrder>lambdaUpdate()
                        .eq(OmsOrder::getId, order.getId())
                        .eq(OmsOrder::getStatus, OrderStatusEnum.SHIPPED)
                        .eq(OmsOrder::getTenantId, tenantId)
        );

        if (rows == 0) {
            throw new BusinessException("订单已被处理，请刷新后重试");
        }

        log.info("确认收货成功, orderSn={}", orderSn);

        // 5. （可选）触发后续动作
        // - 发送消息通知商家
        // - 启动售后倒计时（7天可退货窗口）
        // - 积分发放
    }


    /**
     * 删除订单详情
     *
     * @param orderSns 订单详情ID，多个以英文逗号(,)分割
     * @return 是否删除成功
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void deleteOrders(String orderSns) {
        Assert.isTrue(StrUtil.isNotBlank(orderSns), "删除的订单详情数据为空");

        Long tenantId = JwtSecurityUtils.getTenantId();
        if (tenantId == null) {
            throw new BusinessException("租户信息不存在");
        }

        List<String> orderSnList = StrUtil.splitTrim(orderSns, ',');


        // 查询这些订单（带租户隔离）
        List<OmsOrder> orders = this.baseMapper.selectList(
                Wrappers.<OmsOrder>lambdaQuery()
                        .in(OmsOrder::getOrderSn, orderSnList)
                        .eq(OmsOrder::getTenantId, tenantId)
                        .eq(OmsOrder::getDeleted, 0)
        );

        if (orders.isEmpty()) {
            throw new BusinessException("订单不存在");
        }

        // 校验状态：只有已取消、已完成、已关闭才能删
        //用 EnumSet（性能最好，语义最清晰）
        EnumSet<OrderStatusEnum> allowedStatuses = EnumSet.of(
                OrderStatusEnum.CANCELLED,
                OrderStatusEnum.COMPLETED,
                OrderStatusEnum.CLOSED
        );

        // 校验时
        for (OmsOrder order : orders) {
            if (!allowedStatuses.stream().map(OrderStatusEnum::getValue)
                    .collect(Collectors.toList()).contains(order.getStatus())) {
                throw new BusinessException("订单[" + order.getOrderSn() + "]当前状态不允许删除");
            }
        }
        // 逻辑删除（MyBatis-Plus 会自动设置 deleted=1）
        List<Long> idList = orders.stream().map(OmsOrder::getId).toList();

        this.removeByIds(idList);
    }

}
