/*
 Navicat Premium Dump SQL

 Source Server         : 云98
 Source Server Type    : MySQL
 Source Server Version : 80029 (8.0.29)
 Source Host           : 139.224.209.98:3309
 Source Schema         : aioveu_refund

 Target Server Type    : MySQL
 Target Server Version : 80029 (8.0.29)
 File Encoding         : 65001

 Date: 21/12/2026 18:14:21
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for refund_delivery
-- ----------------------------
DROP TABLE IF EXISTS `refund_delivery`;
CREATE TABLE `refund_delivery` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `refund_id` bigint NOT NULL COMMENT '退款申请ID',
  `delivery_type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '物流类型：1-买家发货 2-卖家发货 3-换货发货',
  `delivery_company` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '物流公司',
  `delivery_sn` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '物流单号',
  `receiver_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '收货人姓名',
  `receiver_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '收货人电话',
  `receiver_address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '收货地址',
  `delivery_time` datetime DEFAULT NULL COMMENT '发货时间',
  `receive_time` datetime DEFAULT NULL COMMENT '收货时间',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_refund_id_type` (`refund_id`,`delivery_type`) USING BTREE COMMENT '退款申请ID 和 物流类型唯一',
  KEY `idx_delivery_sn` (`delivery_sn`) USING BTREE COMMENT '物流单号索引',
  KEY `idx_tenant` (`tenant_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='退款物流信息表（用于退货）';

-- ----------------------------
-- Records of refund_delivery
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for refund_item
-- ----------------------------
DROP TABLE IF EXISTS `refund_item`;
CREATE TABLE `refund_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `refund_id` bigint NOT NULL COMMENT '退款申请ID',
  `refund_type` tinyint(1) DEFAULT NULL COMMENT '退款类型（冗余字段，与主表一致）',
  `order_item_id` bigint NOT NULL COMMENT '订单项ID',
  `spu_id` bigint NOT NULL COMMENT '商品ID',
  `spu_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商品名称',
  `sku_id` bigint NOT NULL COMMENT 'SKU ID',
  `sku_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT 'SKU名称',
  `pic_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '商品图片',
  `price` decimal(10,2) NOT NULL COMMENT '商品单价（分）',
  `quantity` int NOT NULL DEFAULT '1' COMMENT '退款数量',
  `refund_amount` decimal(10,2) NOT NULL COMMENT '退款金额（分）',
  `refund_reason` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '该商品的退款原因',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_refund_id` (`refund_id`) USING BTREE COMMENT '退款申请ID索引',
  KEY `idx_order_item_id` (`order_item_id`) USING BTREE COMMENT '订单项ID索引',
  KEY `idx_sku_id` (`sku_id`) USING BTREE COMMENT 'SKU ID索引',
  KEY `idx_tenant` (`tenant_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='退款商品明细表';

-- ----------------------------
-- Records of refund_item
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for refund_operation_log
-- ----------------------------
DROP TABLE IF EXISTS `refund_operation_log`;
CREATE TABLE `refund_operation_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `refund_id` bigint NOT NULL COMMENT '退款申请ID',
  `operation_type` tinyint NOT NULL COMMENT '操作类型：1-用户申请 2-客服审核 3-财务审核 4-商家处理 5-用户操作 6-系统自动',
  `operation_content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '操作内容',
  `operator_id` bigint DEFAULT NULL COMMENT '操作人ID',
  `operator_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '操作人名称',
  `operator_type` tinyint(1) DEFAULT '1' COMMENT '操作人类型：1-用户 2-客服 3-商家 4-系统',
  `before_status` tinyint DEFAULT NULL COMMENT '操作前状态',
  `after_status` tinyint DEFAULT NULL COMMENT '操作后状态',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_refund_id` (`refund_id`) USING BTREE COMMENT '退款申请ID索引',
  KEY `idx_create_time` (`create_time`) USING BTREE COMMENT '创建时间索引',
  KEY `idx_tenant` (`tenant_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='退款操作记录表（用于审计）';

-- ----------------------------
-- Records of refund_operation_log
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for refund_order
-- ----------------------------
DROP TABLE IF EXISTS `refund_order`;
CREATE TABLE `refund_order` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `order_id` bigint NOT NULL COMMENT '订单ID',
  `order_sn` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '订单编号',
  `refund_sn` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '退款单号',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `refund_type` tinyint(1) NOT NULL COMMENT '退款类型：1-仅退款 2-退货退款 3-换货',
  `refund_reason` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '退款原因',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '补充说明',
  `proof_images` json DEFAULT NULL COMMENT '退款凭证图片（JSON数组）',
  `refund_amount` decimal(10,2) NOT NULL COMMENT '申请退款金额（分）',
  `actual_refund_amount` decimal(10,2) DEFAULT NULL COMMENT '实际退款金额（分）',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '退款状态：0-待处理 1-审核中 2-审核通过 3-审核拒绝 4-退款中 5-退款成功 6-退款失败',
  `handle_note` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '处理备注',
  `handle_by` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '处理人',
  `handle_time` datetime DEFAULT NULL COMMENT '处理时间',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT '0' COMMENT '逻辑删除：0-正常 1-删除',
  `version` int NOT NULL DEFAULT '0' COMMENT '版本号（用于乐观锁）',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_refund_sn` (`refund_sn`) USING BTREE COMMENT '退款单号唯一',
  KEY `idx_order_id` (`order_id`) USING BTREE COMMENT '订单ID索引',
  KEY `idx_user_id` (`user_id`) USING BTREE COMMENT '用户ID索引',
  KEY `idx_create_time` (`create_time`) USING BTREE COMMENT '创建时间索引',
  KEY `idx_status` (`status`) USING BTREE COMMENT '退款状态索引',
  KEY `idx_user_status` (`user_id`,`status`) USING BTREE COMMENT '用户+退款状态复合索引',
  KEY `idx_order_status` (`order_id`,`status`) USING BTREE COMMENT '订单+退款状态复合索引',
  KEY `idx_time_status` (`create_time`,`status`) USING BTREE COMMENT '创建时间+退款状态复合索引',
  KEY `idx_tenant` (`tenant_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='订单退款申请表';

-- ----------------------------
-- Records of refund_order
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for refund_payment
-- ----------------------------
DROP TABLE IF EXISTS `refund_payment`;
CREATE TABLE `refund_payment` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `refund_id` bigint NOT NULL COMMENT '退款申请ID',
  `payment_sn` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '退款支付单号',
  `payment_type` tinyint(1) NOT NULL COMMENT '支付类型：1-微信 2-支付宝 3-银行卡 4-余额',
  `payment_amount` decimal(10,2) NOT NULL COMMENT '支付金额（分）',
  `payment_status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '支付状态：0-待支付 1-支付中 2-支付成功 3-支付失败',
  `payment_time` datetime DEFAULT NULL COMMENT '支付时间',
  `payment_channel` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '支付渠道',
  `payment_trade_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '支付交易号',
  `payment_fee` decimal(10,2) DEFAULT '0.00' COMMENT '支付手续费（分）',
  `remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_payment_sn` (`payment_sn`) USING BTREE COMMENT '退款支付单号唯一',
  KEY `idx_refund_id` (`refund_id`) USING BTREE COMMENT '退款申请ID索引',
  KEY `idx_payment_status` (`payment_status`) USING BTREE COMMENT '支付状态索引',
  KEY `idx_tenant` (`tenant_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='退款支付记录表';

-- ----------------------------
-- Records of refund_payment
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for refund_proof
-- ----------------------------
DROP TABLE IF EXISTS `refund_proof`;
CREATE TABLE `refund_proof` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `refund_id` bigint NOT NULL COMMENT '退款申请ID',
  `proof_type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '凭证类型：1-质量问题 2-物流问题 3-描述不符 4-其他',
  `image_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '图片URL',
  `image_desc` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '图片描述',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `deleted` tinyint(1) NOT NULL DEFAULT '0' COMMENT '逻辑删除',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_refund_id` (`refund_id`) USING BTREE COMMENT '退款申请ID索引',
  KEY `idx_tenant` (`tenant_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='退款凭证图片表';

-- ----------------------------
-- Records of refund_proof
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for refund_reason
-- ----------------------------
DROP TABLE IF EXISTS `refund_reason`;
CREATE TABLE `refund_reason` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `reason_type` tinyint(1) NOT NULL COMMENT '原因类型：1-仅退款原因 2-退货退款原因 3-换货原因',
  `reason_content` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '原因内容',
  `sort` int NOT NULL DEFAULT '0' COMMENT '排序',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态：0-禁用 1-启用',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_reason_type` (`reason_type`) USING BTREE COMMENT '原因类型索引',
  KEY `idx_tenant` (`tenant_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='退款原因分类表';

-- ----------------------------
-- Records of refund_reason
-- ----------------------------
BEGIN;
INSERT INTO `refund_reason` (`id`, `reason_type`, `reason_content`, `sort`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (1, 1, '拍错/不想要了', 1, 1, '2026-01-31 12:59:11', '2026-03-13 19:12:22', 1);
INSERT INTO `refund_reason` (`id`, `reason_type`, `reason_content`, `sort`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (2, 1, '商品信息描述不符', 2, 1, '2026-01-31 12:59:11', '2026-03-13 19:12:22', 1);
INSERT INTO `refund_reason` (`id`, `reason_type`, `reason_content`, `sort`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (3, 1, '质量问题', 3, 1, '2026-01-31 12:59:11', '2026-03-13 19:12:22', 1);
INSERT INTO `refund_reason` (`id`, `reason_type`, `reason_content`, `sort`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (4, 1, '快递/物流问题', 4, 1, '2026-01-31 12:59:11', '2026-03-13 19:12:22', 1);
INSERT INTO `refund_reason` (`id`, `reason_type`, `reason_content`, `sort`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (5, 1, '未按时发货', 5, 1, '2026-01-31 12:59:11', '2026-03-13 19:12:22', 1);
INSERT INTO `refund_reason` (`id`, `reason_type`, `reason_content`, `sort`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (6, 1, '其他原因', 6, 1, '2026-01-31 12:59:11', '2026-03-13 19:12:22', 1);
INSERT INTO `refund_reason` (`id`, `reason_type`, `reason_content`, `sort`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (7, 2, '商品信息描述不符', 1, 1, '2026-01-31 12:59:11', '2026-03-13 19:12:22', 1);
INSERT INTO `refund_reason` (`id`, `reason_type`, `reason_content`, `sort`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (8, 2, '质量问题', 2, 1, '2026-01-31 12:59:11', '2026-03-13 19:12:22', 1);
INSERT INTO `refund_reason` (`id`, `reason_type`, `reason_content`, `sort`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (9, 2, '收到商品破损', 3, 1, '2026-01-31 12:59:11', '2026-03-13 19:12:22', 1);
INSERT INTO `refund_reason` (`id`, `reason_type`, `reason_content`, `sort`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (10, 2, '商品错发/漏发', 4, 1, '2026-01-31 12:59:11', '2026-03-13 19:12:22', 1);
INSERT INTO `refund_reason` (`id`, `reason_type`, `reason_content`, `sort`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (11, 2, '其他原因', 5, 1, '2026-01-31 12:59:11', '2026-03-13 19:12:22', 1);
INSERT INTO `refund_reason` (`id`, `reason_type`, `reason_content`, `sort`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (12, 3, '商品信息描述不符', 1, 1, '2026-01-31 12:59:11', '2026-03-13 19:12:22', 1);
INSERT INTO `refund_reason` (`id`, `reason_type`, `reason_content`, `sort`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (13, 3, '质量问题', 2, 1, '2026-01-31 12:59:11', '2026-03-13 19:12:22', 1);
INSERT INTO `refund_reason` (`id`, `reason_type`, `reason_content`, `sort`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (14, 3, '收到商品破损', 3, 1, '2026-01-31 12:59:11', '2026-03-13 19:12:22', 1);
INSERT INTO `refund_reason` (`id`, `reason_type`, `reason_content`, `sort`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (15, 3, '商品错发/漏发', 4, 1, '2026-01-31 12:59:11', '2026-03-13 19:12:22', 1);
INSERT INTO `refund_reason` (`id`, `reason_type`, `reason_content`, `sort`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (16, 3, '尺码不合适', 5, 1, '2026-01-31 12:59:11', '2026-03-13 19:12:22', 1);
COMMIT;

-- ----------------------------
-- Table structure for undo_log
-- ----------------------------
DROP TABLE IF EXISTS `undo_log`;
CREATE TABLE `undo_log` (
  `branch_id` bigint NOT NULL COMMENT 'branch transaction id',
  `xid` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8_general_ci NOT NULL COMMENT 'global transaction id',
  `context` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8_general_ci NOT NULL COMMENT 'undo_log context,such as serialization',
  `rollback_info` longblob NOT NULL COMMENT 'rollback info',
  `log_status` int NOT NULL COMMENT '0:normal status,1:defense status',
  `log_created` datetime(6) NOT NULL COMMENT 'create datetime',
  `log_modified` datetime(6) NOT NULL COMMENT 'modify datetime',
  UNIQUE KEY `ux_undo_log` (`xid`,`branch_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='回滚日志表 AT transaction mode undo table';

-- ----------------------------
-- Records of undo_log
-- ----------------------------
BEGIN;
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
