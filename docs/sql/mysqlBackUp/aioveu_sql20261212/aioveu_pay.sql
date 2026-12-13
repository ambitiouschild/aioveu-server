/*
 Navicat Premium Data Transfer

 Source Server         : localhost_3308
 Source Server Type    : MySQL
 Source Server Version : 80029
 Source Host           : localhost:3308
 Source Schema         : aioveu_pay

 Target Server Type    : MySQL
 Target Server Version : 80029
 File Encoding         : 65001

 Date: 12/12/2026 23:58:03
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for mq_compensation_task
-- ----------------------------
DROP TABLE IF EXISTS `mq_compensation_task`;
CREATE TABLE `mq_compensation_task`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tenant_id` bigint NOT NULL DEFAULT 0 COMMENT '租户ID，0表示平台默认',
  `task_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务类型:send_retry',
  `biz_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '业务ID',
  `biz_data` json NULL COMMENT '业务数据',
  `status` tinyint NOT NULL DEFAULT 0 COMMENT '状态:0-待处理,1-处理中,2-成功,3-失败',
  `retry_count` int NULL DEFAULT 0 COMMENT '重试次数',
  `next_execute_time` datetime NULL DEFAULT NULL COMMENT '下次执行时间',
  `execute_result` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '执行结果',
  `error_msg` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '错误信息',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `tenant_id`(`tenant_id` ASC) USING BTREE,
  INDEX `idx_biz_id`(`biz_id` ASC) USING BTREE,
  INDEX `idx_status_time`(`status` ASC, `next_execute_time` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'MQ补偿任务表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of mq_compensation_task
-- ----------------------------

-- ----------------------------
-- Table structure for mq_send_record
-- ----------------------------
DROP TABLE IF EXISTS `mq_send_record`;
CREATE TABLE `mq_send_record`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tenant_id` bigint NOT NULL DEFAULT 0 COMMENT '租户ID，0表示平台默认',
  `message_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '消息ID',
  `biz_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '业务ID(支付单号)',
  `biz_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '业务类型:payment_success',
  `topic` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'Topic',
  `tag` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Tag',
  `sharding_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '分片Key',
  `message_body` json NOT NULL COMMENT '消息体(JSON格式)',
  `send_status` tinyint NOT NULL DEFAULT 0 COMMENT '发送状态:0-未发送,1-发送中,2-发送成功,3-发送失败',
  `retry_count` int NULL DEFAULT 0 COMMENT '重试次数',
  `max_retry` int NULL DEFAULT 5 COMMENT '最大重试次数',
  `next_retry_time` datetime NULL DEFAULT NULL COMMENT '下次重试时间',
  `send_time` datetime NULL DEFAULT NULL COMMENT '发送时间',
  `confirm_time` datetime NULL DEFAULT NULL COMMENT '确认时间',
  `error_msg` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '错误信息',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `exchange` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '交换机名称',
  `routing_key` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '路由键',
  `correlation_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'RabbitMQ关联ID',
  `message_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '消息类型',
  `cost_time` bigint NULL DEFAULT NULL COMMENT '发送耗时（毫秒）',
  `broker_ack_time` datetime NULL DEFAULT NULL COMMENT 'Broker确认时间',
  `network_cost_time` bigint NULL DEFAULT NULL COMMENT '网络传输耗时',
  `broker_process_cost_time` bigint NULL DEFAULT NULL COMMENT 'Broker处理耗时',
  `payment_scene` int NOT NULL COMMENT '支付场景',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_message_id`(`message_id` ASC) USING BTREE,
  INDEX `tenant_id`(`tenant_id` ASC) USING BTREE,
  INDEX `idx_biz_id`(`biz_id` ASC) USING BTREE,
  INDEX `idx_topic_status`(`topic` ASC, `send_status` ASC) USING BTREE,
  INDEX `idx_retry_time`(`next_retry_time` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE,
  INDEX `idx_exchange`(`exchange` ASC) USING BTREE,
  INDEX `idx_routing_key`(`routing_key` ASC) USING BTREE,
  INDEX `idx_exchange_routing`(`exchange` ASC, `routing_key` ASC) USING BTREE,
  INDEX `idx_cost_time`(`cost_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 37 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = 'MQ消息发送记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of mq_send_record
-- ----------------------------
INSERT INTO `mq_send_record` VALUES (1, 3, 'PAY_PAY1778317956207874129_PAY_20260526195002577_03_0000_259', 'PAY1778317956207874129', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605090000102614\", \"memberId\": 10, \"tenantId\": 3, \"paymentNo\": \"PAY1778317956207874129\", \"retryCount\": 0, \"paymentTime\": \"2026-05-26T19:50:02.580681900\"}', 1, 0, 5, NULL, NULL, NULL, NULL, 0, '2026-05-26 19:50:03', '2026-05-26 19:50:03', 'payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (2, 3, 'PAY_PAY1778317956207874129_PAY_20260526200111007_03_0000_124', 'PAY1778317956207874129', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605090000102614\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": null, \"paymentNo\": \"PAY1778317956207874129\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-26T20:01:11.0093374\", \"transactionId\": null}', 1, 0, 5, NULL, NULL, NULL, NULL, 0, '2026-05-26 20:01:11', '2026-05-26 20:01:11', 'payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (3, 3, 'PAY_PAY1778317956207874129_PAY_20260526205010726_03_0001_922', 'PAY1778317956207874129', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605090000102614\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": null, \"paymentNo\": \"PAY1778317956207874129\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-26T20:50:10.7273356\", \"transactionId\": null}', 1, 0, 5, NULL, NULL, NULL, NULL, 0, '2026-05-26 20:50:11', '2026-05-26 20:50:11', 'payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (4, 3, 'PAY_PAY1778317956207874129_PAY_20260526205100858_03_0000_121', 'PAY1778317956207874129', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605090000102614\", \"memberId\": 10, \"tenantId\": 3, \"paymentNo\": \"PAY1778317956207874129\", \"retryCount\": 0, \"paymentTime\": \"2026-05-26T20:51:00.861588300\"}', 1, 0, 5, NULL, NULL, NULL, NULL, 0, '2026-05-26 20:51:01', '2026-05-26 20:51:01', 'payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (5, 3, 'PAY_PAY1778317956207874129_PAY_20260526211351975_03_0000_788', 'PAY1778317956207874129', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605090000102614\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": null, \"paymentNo\": \"PAY1778317956207874129\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-26T21:13:51.979543\", \"transactionId\": null}', 1, 0, 5, NULL, NULL, NULL, NULL, 0, '2026-05-26 21:13:52', '2026-05-26 21:13:52', 'payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (6, 3, 'PAY_PAY1778317956207874129_PAY_20260526213840455_03_0000_458', 'PAY1778317956207874129', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605090000102614\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": null, \"paymentNo\": \"PAY1778317956207874129\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-26T21:38:40.4579059\", \"transactionId\": null}', 1, 0, 5, NULL, NULL, NULL, NULL, 0, '2026-05-26 21:38:40', '2026-05-26 21:38:40', 'payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (7, 3, 'PAY_PAY1778317956207874129_PAY_20260526225103741_03_0000_588', 'PAY1778317956207874129', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605090000102614\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": null, \"paymentNo\": \"PAY1778317956207874129\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-26T22:51:03.7437965\", \"transactionId\": null}', 3, 1, 5, '2026-05-26 22:52:06', NULL, NULL, 'RabbitMQ发送失败: null', 0, '2026-05-26 22:51:04', '2026-05-26 22:51:07', 'payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (8, 3, 'PAY_PAY1778317956207874129_PAY_20260526225714383_03_0000_222', 'PAY1778317956207874129', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605090000102614\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": null, \"paymentNo\": \"PAY1778317956207874129\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-26T22:57:14.385319\", \"transactionId\": null}', 3, 1, 5, '2026-05-26 22:58:17', NULL, NULL, 'RabbitMQ发送失败: null', 0, '2026-05-26 22:57:14', '2026-05-26 22:57:17', 'payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (9, 3, 'PAY_PAY1778317956207874129_PAY_20260526230537890_03_0000_646', 'PAY1778317956207874129', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605090000102614\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": null, \"paymentNo\": \"PAY1778317956207874129\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-26T23:05:37.8933368\", \"transactionId\": null}', 3, 1, 5, '2026-05-26 23:06:40', NULL, NULL, NULL, 0, '2026-05-26 23:05:38', '2026-05-26 23:05:41', 'payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (10, 3, 'PAY_PAY1778317956207874129_PAY_20260526231929490_03_0000_488', 'PAY1778317956207874129', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605090000102614\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": null, \"paymentNo\": \"PAY1778317956207874129\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-26T23:19:29.4937641\", \"transactionId\": null}', 3, 1, 5, '2026-05-26 23:20:32', NULL, NULL, NULL, 0, '2026-05-26 23:19:30', '2026-05-26 23:19:33', 'payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (11, 3, 'PAY_PAY1778317956207874129_PAY_20260526232106577_03_0000_415', 'PAY1778317956207874129', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605090000102614\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": null, \"paymentNo\": \"PAY1778317956207874129\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-26T23:21:06.5789321\", \"transactionId\": null}', 3, 1, 5, '2026-05-26 23:22:09', NULL, NULL, NULL, 0, '2026-05-26 23:21:07', '2026-05-26 23:21:10', 'payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (12, 3, 'PAY_PAY1778317956207874129_PAY_20260526232311079_03_0000_773', 'PAY1778317956207874129', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605090000102614\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": null, \"paymentNo\": \"PAY1778317956207874129\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-26T23:23:11.0831129\", \"transactionId\": null}', 3, 1, 5, '2026-05-26 23:24:14', NULL, NULL, NULL, 0, '2026-05-26 23:23:11', '2026-05-26 23:23:14', 'payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (13, 3, 'PAY_PAY1778317956207874129_PAY_20260526233358074_03_0000_241', 'PAY1778317956207874129', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605090000102614\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": null, \"paymentNo\": \"PAY1778317956207874129\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-26T23:33:58.077991\", \"transactionId\": null}', 3, 1, 5, '2026-05-26 23:35:01', NULL, NULL, NULL, 0, '2026-05-26 23:33:58', '2026-05-26 23:34:01', 'payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (14, 3, 'PAY_PAY1778317956207874129_PAY_20260526233759330_03_0000_194', 'PAY1778317956207874129', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605090000102614\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": null, \"paymentNo\": \"PAY1778317956207874129\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-26T23:37:59.3330027\", \"transactionId\": null}', 2, 0, 5, NULL, NULL, '2026-05-26 23:38:02', NULL, 0, '2026-05-26 23:37:59', '2026-05-26 23:38:02', 'payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (15, 3, 'PAY_PAY1777649505535382378_PAY_20260526235703927_03_0000_165', 'PAY1777649505535382378', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605010000100733\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY1777649505535382378_PAY_20260526235703927_03_0000_165\", \"paymentNo\": \"PAY1777649505535382378\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-26T23:57:03.9301293\", \"transactionId\": null}', 2, 0, 5, NULL, NULL, '2026-05-26 23:57:07', NULL, 0, '2026-05-26 23:57:04', '2026-05-26 23:57:07', 'payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (16, 3, 'PAY_PAY1777649505535382378_PAY_20260528213510532_03_0000_597', 'PAY1777649505535382378', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605010000100733\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY1777649505535382378_PAY_20260528213510532_03_0000_597\", \"paymentNo\": \"PAY1777649505535382378\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-28T21:35:10.5346984\", \"transactionId\": null}', 2, 0, 5, NULL, NULL, '2026-05-28 21:35:14', NULL, 0, '2026-05-28 21:35:11', '2026-05-28 21:35:14', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (17, 3, 'PAY_PAY1778317956207874129_PAY_20260528221134329_03_0000_577', 'PAY1778317956207874129', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605090000102614\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY1778317956207874129_PAY_20260528221134329_03_0000_577\", \"paymentNo\": \"PAY1778317956207874129\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-28T22:11:34.3325122\", \"transactionId\": null}', 2, 0, 5, NULL, NULL, '2026-05-28 22:11:38', NULL, 0, '2026-05-28 22:11:34', '2026-05-28 22:11:38', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (18, 3, 'PAY_PAY1777649505535382378_PAY_20260528222949429_03_0000_581', 'PAY1777649505535382378', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605010000100733\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY1777649505535382378_PAY_20260528222949429_03_0000_581\", \"paymentNo\": \"PAY1777649505535382378\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-28T22:29:49.4330549\", \"transactionId\": \"MOCK_PAY1777649505535382378_1779978589410\"}', 2, 0, 5, NULL, NULL, '2026-05-28 22:29:52', NULL, 0, '2026-05-28 22:29:49', '2026-05-28 22:29:52', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (19, 3, 'PAY_PAY1777649505535382378_PAY_20260528231405737_03_0000_406', 'PAY1777649505535382378', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605010000100733\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY1777649505535382378_PAY_20260528231405737_03_0000_406\", \"paymentNo\": \"PAY1777649505535382378\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-28T23:14:05.7400045\", \"transactionId\": \"MANUAL_PAY1777649505535382378_1779981245737\"}', 2, 0, 5, NULL, NULL, '2026-05-28 23:14:09', NULL, 0, '2026-05-28 23:14:06', '2026-05-28 23:14:09', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (20, 3, 'PAY_PAY1777649505535382378_PAY_20260528232048185_03_0000_767', 'PAY1777649505535382378', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605010000100733\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY1777649505535382378_PAY_20260528232048185_03_0000_767\", \"paymentNo\": \"PAY1777649505535382378\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-28T23:20:48.1880063\", \"transactionId\": \"MANUAL_PAY1777649505535382378_1779981648185\"}', 2, 0, 5, NULL, NULL, '2026-05-28 23:20:51', NULL, 0, '2026-05-28 23:20:48', '2026-05-28 23:20:51', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (21, 3, 'PAY_PAY1777649505535382378_PAY_20260528232425637_03_0000_629', 'PAY1777649505535382378', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605010000100733\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY1777649505535382378_PAY_20260528232425637_03_0000_629\", \"paymentNo\": \"PAY1777649505535382378\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-28T23:24:25.6404937\", \"transactionId\": \"MANUAL_PAY1777649505535382378_1779981865636\"}', 2, 0, 5, NULL, NULL, '2026-05-28 23:24:29', NULL, 0, '2026-05-28 23:24:26', '2026-05-28 23:24:29', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (22, 3, 'PAY_PAY1777649505535382378_PAY_20260529003408971_03_0000_380', 'PAY1777649505535382378', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.01, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605010000100733\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY1777649505535382378_PAY_20260529003408971_03_0000_380\", \"paymentNo\": \"PAY1777649505535382378\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": null, \"transactionId\": \"MANUAL_PAY1777649505535382378_1779986048970\"}', 2, 0, 5, NULL, NULL, '2026-05-29 00:34:12', NULL, 0, '2026-05-29 00:34:09', '2026-05-29 00:34:12', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (23, 3, 'PAY_PAY1778317956207874129_PAY_20260529164134566_03_0000_153', 'PAY1778317956207874129', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.01, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605090000102614\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY1778317956207874129_PAY_20260529164134566_03_0000_153\", \"paymentNo\": \"PAY1778317956207874129\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-29T16:41:34.5666073\", \"transactionId\": \"MANUAL_PAY1778317956207874129_1780044094566\"}', 2, 0, 5, NULL, NULL, '2026-05-29 16:41:38', NULL, 0, '2026-05-29 16:41:35', '2026-05-29 16:41:38', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (24, 3, 'PAY_PAY1778317956207874129_PAY_20260529170220202_03_0001_169', 'PAY1778317956207874129', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.01, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605090000102614\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY1778317956207874129_PAY_20260529170220202_03_0001_169\", \"paymentNo\": \"PAY1778317956207874129\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-29T17:02:20.2025562\", \"transactionId\": \"MANUAL_PAY1778317956207874129_1780045340202\"}', 2, 0, 5, NULL, NULL, '2026-05-29 17:02:23', NULL, 0, '2026-05-29 17:02:20', '2026-05-29 17:02:23', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (25, 3, 'PAY_PAY1778317956207874129_PAY_20260529214014283_03_0000_372', 'PAY1778317956207874129', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 0.0, \"bizType\": \"PAYMENT\", \"channel\": \"channel\", \"orderNo\": \"202605090000102614\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY1778317956207874129_PAY_20260529214014283_03_0000_372\", \"paymentNo\": \"PAY1778317956207874129\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-05-29T21:40:14.2845513\", \"transactionId\": \"MOCK_PAY1778317956207874129\"}', 2, 0, 5, NULL, NULL, '2026-05-29 21:40:17', NULL, 0, '2026-05-29 21:40:14', '2026-05-29 21:40:17', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 0);
INSERT INTO `mq_send_record` VALUES (26, 3, 'PAY_PAY20260726000014_PAY_20260726221428845_03_0000_982', 'PAY20260726000014', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 10.0, \"bizType\": \"PAYMENT\", \"channel\": \"WECHAT\", \"orderNo\": \"202607260000105941\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY20260726000014_PAY_20260726221428845_03_0000_982\", \"paymentNo\": \"PAY20260726000014\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-07-26T22:14:22\", \"transactionId\": \"4200003183202607260328568166\"}', 2, 0, 5, NULL, NULL, '2026-07-26 22:14:32', NULL, 0, '2026-07-26 22:14:29', '2026-07-26 22:14:32', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 1);
INSERT INTO `mq_send_record` VALUES (27, 3, 'PAY_PAY20260726000015_PAY_20260726223409856_03_0000_752', 'PAY20260726000015', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 10.0, \"bizType\": \"PAYMENT\", \"channel\": \"WECHAT\", \"orderNo\": \"202607260000104380\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY20260726000015_PAY_20260726223409856_03_0000_752\", \"paymentNo\": \"PAY20260726000015\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-07-26T22:34:04\", \"transactionId\": \"4500000306202607265045856576\"}', 2, 0, 5, NULL, NULL, '2026-07-26 22:34:13', NULL, 0, '2026-07-26 22:34:10', '2026-07-26 22:34:13', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 1);
INSERT INTO `mq_send_record` VALUES (28, 3, 'PAY_PAY20260726000016_PAY_20260726230002421_03_0001_561', 'PAY20260726000016', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 10.0, \"bizType\": \"PAYMENT\", \"channel\": \"WECHAT\", \"orderNo\": \"202607260000109253\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY20260726000016_PAY_20260726230002421_03_0001_561\", \"paymentNo\": \"PAY20260726000016\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-07-26T22:59:55\", \"transactionId\": \"4200003205202607263432636709\"}', 2, 0, 5, NULL, NULL, '2026-07-26 23:00:05', NULL, 0, '2026-07-26 23:00:02', '2026-07-26 23:00:05', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 1);
INSERT INTO `mq_send_record` VALUES (29, 3, 'PAY_PAY20260727000001_PAY_20260727183750704_01_0000_731', 'PAY20260727000001', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 10.0, \"bizType\": \"PAYMENT\", \"channel\": \"WECHAT\", \"orderNo\": \"202607270000107213\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY20260727000001_PAY_20260727183750704_01_0000_731\", \"paymentNo\": \"PAY20260727000001\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-07-27T18:37:43\", \"transactionId\": \"4500000249202607275847092371\"}', 2, 0, 5, NULL, NULL, '2026-07-27 18:37:54', NULL, 0, '2026-07-27 18:37:51', '2026-07-27 18:37:54', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 1);
INSERT INTO `mq_send_record` VALUES (30, 3, 'PAY_PAY20260727000002_PAY_20260727185023269_01_0001_588', 'PAY20260727000002', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 10.0, \"bizType\": \"PAYMENT\", \"channel\": \"WECHAT\", \"orderNo\": \"202607270000105137\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY20260727000002_PAY_20260727185023269_01_0001_588\", \"paymentNo\": \"PAY20260727000002\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-07-27T18:50:16\", \"transactionId\": \"4200003131202607276029745232\"}', 2, 0, 5, NULL, NULL, '2026-07-27 18:50:26', NULL, 0, '2026-07-27 18:50:23', '2026-07-27 18:50:26', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 1);
INSERT INTO `mq_send_record` VALUES (31, 3, 'PAY_PAY20260727000003_PAY_20260727185419326_01_0002_688', 'PAY20260727000003', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 10.0, \"bizType\": \"PAYMENT\", \"channel\": \"WECHAT\", \"orderNo\": \"202607270000105901\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY20260727000003_PAY_20260727185419326_01_0002_688\", \"paymentNo\": \"PAY20260727000003\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-07-27T18:54:03\", \"transactionId\": \"4500000272202607277807395844\"}', 2, 0, 5, NULL, NULL, '2026-07-27 18:54:22', NULL, 0, '2026-07-27 18:54:19', '2026-07-27 18:54:22', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 1);
INSERT INTO `mq_send_record` VALUES (32, 3, 'PAY_PAY20260727000004_PAY_20260727190348073_01_0003_205', 'PAY20260727000004', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 10.0, \"bizType\": \"PAYMENT\", \"channel\": \"WECHAT\", \"orderNo\": \"202607270000103357\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY20260727000004_PAY_20260727190348073_01_0003_205\", \"paymentNo\": \"PAY20260727000004\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-07-27T19:03:40\", \"transactionId\": \"4200003130202607271860175230\"}', 2, 0, 5, NULL, NULL, '2026-07-27 19:03:51', NULL, 0, '2026-07-27 19:03:48', '2026-07-27 19:03:51', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 1);
INSERT INTO `mq_send_record` VALUES (33, 3, 'PAY_PAY20260727000005_PAY_20260727191651435_01_0004_175', 'PAY20260727000005', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 10.0, \"bizType\": \"PAYMENT\", \"channel\": \"WECHAT\", \"orderNo\": \"202607270000100432\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY20260727000005_PAY_20260727191651435_01_0004_175\", \"paymentNo\": \"PAY20260727000005\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-07-27T19:16:43\", \"transactionId\": \"4200003179202607279461251337\"}', 2, 0, 5, NULL, NULL, '2026-07-27 19:16:54', NULL, 0, '2026-07-27 19:16:51', '2026-07-27 19:16:54', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 1);
INSERT INTO `mq_send_record` VALUES (34, 3, 'PAY_PAY20260727000006_PAY_20260727191818224_01_0005_289', 'PAY20260727000006', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 10.0, \"bizType\": \"PAYMENT\", \"channel\": \"WECHAT\", \"orderNo\": \"202607270000107794\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY20260727000006_PAY_20260727191818224_01_0005_289\", \"paymentNo\": \"PAY20260727000006\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-07-27T19:18:11\", \"transactionId\": \"4200003183202607274998460192\"}', 2, 0, 5, NULL, NULL, '2026-07-27 19:18:21', NULL, 0, '2026-07-27 19:18:18', '2026-07-27 19:18:21', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 1);
INSERT INTO `mq_send_record` VALUES (35, 3, 'PAY_PAY20260727000007_PAY_20260727192105646_01_0006_582', 'PAY20260727000007', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 10.0, \"bizType\": \"PAYMENT\", \"channel\": \"WECHAT\", \"orderNo\": \"202607270000108176\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY20260727000007_PAY_20260727192105646_01_0006_582\", \"paymentNo\": \"PAY20260727000007\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-07-27T19:20:58\", \"transactionId\": \"4200003130202607277360990424\"}', 2, 0, 5, NULL, NULL, '2026-07-27 19:21:09', NULL, 0, '2026-07-27 19:21:06', '2026-07-27 19:21:09', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 1);
INSERT INTO `mq_send_record` VALUES (36, 3, 'PAY_PAY20260822000002_PAY_20260822131256216_03_0000_768', 'PAY20260822000002', 'PAYMENT', 'payment.success', NULL, NULL, '{\"topic\": \"payment.success\", \"amount\": 10.0, \"bizType\": \"PAYMENT\", \"channel\": \"WECHAT\", \"orderNo\": \"202608220000101620\", \"timeEnd\": null, \"version\": null, \"bankType\": null, \"memberId\": 10, \"tenantId\": 3, \"extParams\": null, \"messageId\": \"PAY_PAY20260822000002_PAY_20260822131256216_03_0000_768\", \"paymentNo\": \"PAY20260822000002\", \"createTime\": null, \"memberName\": null, \"retryCount\": 0, \"paymentTime\": \"2026-08-22T13:12:44\", \"transactionId\": \"4500000359202608227936970266\"}', 2, 0, 5, NULL, NULL, '2026-08-22 13:12:59', NULL, 0, '2026-08-22 13:12:56', '2026-08-22 13:12:59', 'aivoeu-common.payment.exchange', 'payment.success', NULL, NULL, NULL, NULL, NULL, NULL, 1);

-- ----------------------------
-- Table structure for pay_account
-- ----------------------------
DROP TABLE IF EXISTS `pay_account`;
CREATE TABLE `pay_account`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `account_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '账户编号',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `account_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '账户类型：USER-用户账户 MERCHANT-商户账户 PLATFORM-平台账户',
  `balance` decimal(15, 2) NOT NULL DEFAULT 0.00 COMMENT '账户余额',
  `frozen_balance` decimal(15, 2) NOT NULL DEFAULT 0.00 COMMENT '冻结余额',
  `available_balance` decimal(15, 2) GENERATED ALWAYS AS ((`balance` - `frozen_balance`)) VIRTUAL COMMENT '可用余额' NULL,
  `total_income` decimal(15, 2) NOT NULL DEFAULT 0.00 COMMENT '总收入',
  `total_expend` decimal(15, 2) NOT NULL DEFAULT 0.00 COMMENT '总支出',
  `currency` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'CNY' COMMENT '币种',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '账户状态：0-冻结 1-正常 2-注销',
  `version` int NOT NULL DEFAULT 0 COMMENT '版本号，用于乐观锁',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_account_no`(`account_no` ASC) USING BTREE COMMENT '账户编号唯一',
  UNIQUE INDEX `uk_user_account_type`(`user_id` ASC, `account_type` ASC) USING BTREE COMMENT '用户ID 和 账户类型 唯一',
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE COMMENT '用户ID索引',
  INDEX `idx_status`(`status` ASC) USING BTREE COMMENT '账户状态索引',
  INDEX `idx_tenant`(`tenant_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '支付账户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_account
-- ----------------------------

-- ----------------------------
-- Table structure for pay_account_flow
-- ----------------------------
DROP TABLE IF EXISTS `pay_account_flow`;
CREATE TABLE `pay_account_flow`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `flow_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '流水号',
  `account_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '账户编号',
  `biz_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '业务单号',
  `biz_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '业务类型：PAYMENT-支付 REFUND-退款 RECHARGE-充值 WITHDRAW-提现',
  `flow_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '流水类型：INCOME-收入 EXPEND-支出 FREEZE-冻结 UNFREEZE-解冻',
  `amount` decimal(15, 2) NOT NULL DEFAULT 0.00 COMMENT '变动金额',
  `balance_before` decimal(15, 2) NOT NULL DEFAULT 0.00 COMMENT '变动前余额',
  `balance_after` decimal(15, 2) NOT NULL DEFAULT 0.00 COMMENT '变动后余额',
  `frozen_before` decimal(15, 2) NULL DEFAULT 0.00 COMMENT '变动前冻结',
  `frozen_after` decimal(15, 2) NULL DEFAULT 0.00 COMMENT '变动后冻结',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_flow_no`(`flow_no` ASC) USING BTREE COMMENT '流水号唯一',
  INDEX `idx_account_no`(`account_no` ASC) USING BTREE COMMENT '账户编号索引',
  INDEX `idx_biz_no`(`biz_no` ASC) USING BTREE COMMENT '业务单号索引',
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE COMMENT '创建时间索引',
  INDEX `idx_tenant`(`tenant_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '账户流水表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_account_flow
-- ----------------------------

-- ----------------------------
-- Table structure for pay_callback_record
-- ----------------------------
DROP TABLE IF EXISTS `pay_callback_record`;
CREATE TABLE `pay_callback_record`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `tenant_id` bigint NOT NULL DEFAULT 0 COMMENT '租户ID，0表示平台',
  `payment_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '内部支付单号',
  `order_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '业务订单号',
  `transaction_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '支付渠道交易号（微信transaction_id / 支付宝trade_no）',
  `channel` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '支付渠道：WECHAT / ALIPAY / UNION',
  `source` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'UNKNOWN' COMMENT '触发来源: WECHAT_CALLBACK / POLLING / MANUAL / JOB_RETRY',
  `notify_status` tinyint NOT NULL DEFAULT 0 COMMENT '回调状态：0-接收 1-处理成功 2-处理失败',
  `notify_count` int NOT NULL DEFAULT 1 COMMENT '回调次数（防风暴）',
  `last_notify_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '最后一次回调时间',
  `paid_amount` decimal(10, 2) NULL DEFAULT NULL COMMENT '实际支付金额',
  `mch_id` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '商户号',
  `app_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '应用ID',
  `raw_data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '原始回调报文（XML / JSON）',
  `error_msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '处理失败原因',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_transaction_channel`(`transaction_id` ASC, `channel` ASC) USING BTREE,
  INDEX `idx_tenant_id`(`tenant_id` ASC) USING BTREE,
  INDEX `idx_payment_no`(`payment_no` ASC) USING BTREE,
  INDEX `idx_order_no`(`order_no` ASC) USING BTREE,
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '支付回调记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of pay_callback_record
-- ----------------------------
INSERT INTO `pay_callback_record` VALUES (1, 3, 'PAY1778317956207874129', '202605090000102614', 'MOCK_PAY1778317956207874129', 'WECHAT', 'UNKNOWN', 1, 1, '2026-05-29 21:40:14', NULL, NULL, NULL, '{\"transaction_id\":\"MOCK_PAY1778317956207874129\",\"nonce_str\":\"test_nonce\",\"out_trade_no\":\"PAY1778317956207874129\",\"bank_type\":\"CFT\",\"openid\":\"oUpF8uMuAJO_M2pxb1Q9zNjWeS6o\",\"appid\":\"wx1234567890\",\"total_fee\":\"100\",\"sign\":\"test_sign\",\"result_code\":\"SUCCESS\",\"time_end\":\"20260211123000\",\"mch_id\":\"1234567890\",\"return_code\":\"SUCCESS\"}', NULL, 0, '2026-05-29 21:40:14', '2026-05-29 21:40:14');
INSERT INTO `pay_callback_record` VALUES (2, 3, 'PAY20260726000013', '202607260000109045', '4200003215202607263538151144', 'POLLING', 'UNKNOWN', 2, 1, '2026-07-26 21:25:18', NULL, NULL, NULL, '{\"amount\":0.10,\"paymentNo\":\"PAY20260726000013\",\"paymentStatus\":\"PAID\",\"paymentTime\":\"2026-07-26T21:25:18\",\"thirdPaymentNo\":\"4200003215202607263538151144\"}', NULL, 0, '2026-07-26 21:25:25', '2026-07-26 21:25:25');
INSERT INTO `pay_callback_record` VALUES (3, 3, 'PAY20260726000014', '202607260000105941', '4200003183202607260328568166', 'WECHAT', 'POLLING', 2, 2, '2026-07-26 22:14:22', NULL, NULL, NULL, '{\"amount\":0.10,\"paymentNo\":\"PAY20260726000014\",\"paymentStatus\":\"PAID\",\"paymentTime\":\"2026-07-26T22:14:22\",\"thirdPaymentNo\":\"4200003183202607260328568166\"}', NULL, 0, '2026-07-26 22:14:27', '2026-07-26 22:14:28');
INSERT INTO `pay_callback_record` VALUES (4, 3, 'PAY20260726000015', '202607260000104380', '4500000306202607265045856576', 'WECHAT', 'POLLING', 2, 1, '2026-07-26 22:34:04', NULL, NULL, NULL, '{\"amount\":0.10,\"paymentNo\":\"PAY20260726000015\",\"paymentStatus\":\"PAID\",\"paymentTime\":\"2026-07-26T22:34:04\",\"thirdPaymentNo\":\"4500000306202607265045856576\"}', NULL, 0, '2026-07-26 22:34:10', '2026-07-26 22:34:10');
INSERT INTO `pay_callback_record` VALUES (5, 3, 'PAY20260726000016', '202607260000109253', '4200003205202607263432636709', 'WECHAT', 'POLLING', 2, 1, '2026-07-26 22:59:55', NULL, NULL, NULL, '{\"amount\":0.10,\"paymentNo\":\"PAY20260726000016\",\"paymentStatus\":\"PAID\",\"paymentTime\":\"2026-07-26T22:59:55\",\"thirdPaymentNo\":\"4200003205202607263432636709\"}', NULL, 0, '2026-07-26 23:00:02', '2026-07-26 23:00:02');
INSERT INTO `pay_callback_record` VALUES (6, 3, 'PAY20260727000001', '202607270000107213', '4500000249202607275847092371', 'WECHAT', 'POLLING', 2, 1, '2026-07-27 18:37:43', NULL, NULL, NULL, '{\"amount\":0.10,\"paymentNo\":\"PAY20260727000001\",\"paymentStatus\":\"PAID\",\"paymentTime\":\"2026-07-27T18:37:43\",\"thirdPaymentNo\":\"4500000249202607275847092371\"}', NULL, 0, '2026-07-27 18:37:51', '2026-07-27 18:37:51');
INSERT INTO `pay_callback_record` VALUES (7, 3, 'PAY20260727000002', '202607270000105137', '4200003131202607276029745232', 'WECHAT', 'POLLING', 2, 1, '2026-07-27 18:50:16', NULL, NULL, NULL, '{\"amount\":0.10,\"paymentNo\":\"PAY20260727000002\",\"paymentStatus\":\"PAID\",\"paymentTime\":\"2026-07-27T18:50:16\",\"thirdPaymentNo\":\"4200003131202607276029745232\"}', NULL, 0, '2026-07-27 18:50:23', '2026-07-27 18:50:23');
INSERT INTO `pay_callback_record` VALUES (8, 3, 'PAY20260727000003', '202607270000105901', '4500000272202607277807395844', 'WECHAT', 'POLLING', 2, 1, '2026-07-27 18:54:03', NULL, NULL, NULL, '{\"amount\":0.10,\"paymentNo\":\"PAY20260727000003\",\"paymentStatus\":\"PAID\",\"paymentTime\":\"2026-07-27T18:54:03\",\"thirdPaymentNo\":\"4500000272202607277807395844\"}', NULL, 0, '2026-07-27 18:54:19', '2026-07-27 18:54:19');
INSERT INTO `pay_callback_record` VALUES (9, 3, 'PAY20260727000004', '202607270000103357', '4200003130202607271860175230', 'WECHAT', 'POLLING', 2, 1, '2026-07-27 19:03:40', NULL, NULL, NULL, '{\"amount\":0.10,\"paymentNo\":\"PAY20260727000004\",\"paymentStatus\":\"PAID\",\"paymentTime\":\"2026-07-27T19:03:40\",\"thirdPaymentNo\":\"4200003130202607271860175230\"}', NULL, 0, '2026-07-27 19:03:48', '2026-07-27 19:03:48');
INSERT INTO `pay_callback_record` VALUES (10, 3, 'PAY20260727000005', '202607270000100432', '4200003179202607279461251337', 'WECHAT', 'POLLING', 2, 1, '2026-07-27 19:16:43', NULL, NULL, NULL, '{\"amount\":0.10,\"paymentNo\":\"PAY20260727000005\",\"paymentStatus\":\"PAID\",\"paymentTime\":\"2026-07-27T19:16:43\",\"thirdPaymentNo\":\"4200003179202607279461251337\"}', NULL, 0, '2026-07-27 19:16:51', '2026-07-27 19:16:51');
INSERT INTO `pay_callback_record` VALUES (11, 3, 'PAY20260727000006', '202607270000107794', '4200003183202607274998460192', 'WECHAT', 'POLLING', 2, 1, '2026-07-27 19:18:11', NULL, NULL, NULL, '{\"amount\":0.10,\"paymentNo\":\"PAY20260727000006\",\"paymentStatus\":\"PAID\",\"paymentTime\":\"2026-07-27T19:18:11\",\"thirdPaymentNo\":\"4200003183202607274998460192\"}', NULL, 0, '2026-07-27 19:18:18', '2026-07-27 19:18:18');
INSERT INTO `pay_callback_record` VALUES (12, 3, 'PAY20260727000007', '202607270000108176', '4200003130202607277360990424', 'WECHAT', 'POLLING', 2, 1, '2026-07-27 19:20:58', NULL, NULL, NULL, '{\"amount\":0.10,\"paymentNo\":\"PAY20260727000007\",\"paymentStatus\":\"PAID\",\"paymentTime\":\"2026-07-27T19:20:58\",\"thirdPaymentNo\":\"4200003130202607277360990424\"}', NULL, 0, '2026-07-27 19:21:06', '2026-07-27 19:21:06');
INSERT INTO `pay_callback_record` VALUES (13, 3, 'PAY20260822000002', '202608220000101620', '4500000359202608227936970266', 'WECHAT', 'POLLING', 2, 1, '2026-08-22 13:12:44', NULL, NULL, NULL, '{\"amount\":0.10,\"paymentNo\":\"PAY20260822000002\",\"paymentStatus\":\"PAID\",\"paymentTime\":\"2026-08-22T13:12:44\",\"thirdPaymentNo\":\"4500000359202608227936970266\"}', NULL, 0, '2026-08-22 13:12:56', '2026-08-22 13:12:56');

-- ----------------------------
-- Table structure for pay_channel_config
-- ----------------------------
DROP TABLE IF EXISTS `pay_channel_config`;
CREATE TABLE `pay_channel_config`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `channel_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '渠道编码：ALIPAY-支付宝 WECHAT-微信 UNIONPAY-银联',
  `channel_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '渠道名称',
  `channel_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '渠道类型：ONLINE-线上 OFFLINE-线下',
  `config_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '配置键',
  `config_value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '配置值',
  `config_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '配置类型：CERT-证书 KEY-密钥 URL-地址',
  `config_desc` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '配置描述',
  `is_enabled` tinyint(1) NOT NULL DEFAULT 1 COMMENT '是否启用：0-禁用 1-启用',
  `is_default` tinyint(1) NULL DEFAULT 0 COMMENT '是否默认：0-否 1-是',
  `priority` int NULL DEFAULT 0 COMMENT '优先级，数值越大优先级越高',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建人',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新人',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_channel_config`(`channel_code` ASC, `config_key` ASC) USING BTREE COMMENT '渠道编码 和 配置键唯一',
  INDEX `idx_channel_code`(`channel_code` ASC) USING BTREE COMMENT '渠道编码索引',
  INDEX `idx_is_enabled`(`is_enabled` ASC) USING BTREE COMMENT '逻辑删除索引',
  INDEX `idx_tenant`(`tenant_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '支付渠道配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_channel_config
-- ----------------------------
INSERT INTO `pay_channel_config` VALUES (1, 'ALIPAY', '支付宝', 'ONLINE', 'app_id', 'your_app_id', 'STRING', '应用ID', 1, 1, 100, 0, '', '', '2026-02-02 16:45:14', '2026-03-13 19:10:29', 1);
INSERT INTO `pay_channel_config` VALUES (2, 'ALIPAY', '支付宝', 'ONLINE', 'private_key', 'your_private_key', 'SECRET', '应用私钥', 1, 1, 100, 0, '', '', '2026-02-02 16:45:14', '2026-03-13 19:10:29', 1);
INSERT INTO `pay_channel_config` VALUES (3, 'ALIPAY', '支付宝', 'ONLINE', 'alipay_public_key', 'your_public_key', 'SECRET', '支付宝公钥', 1, 1, 100, 0, '', '', '2026-02-02 16:45:14', '2026-03-13 19:10:29', 1);
INSERT INTO `pay_channel_config` VALUES (4, 'ALIPAY', '支付宝', 'ONLINE', 'gateway_url', 'https://openapi.alipay.com/gateway.do', 'URL', '网关地址', 1, 1, 100, 0, '', '', '2026-02-02 16:45:14', '2026-03-13 19:10:29', 1);
INSERT INTO `pay_channel_config` VALUES (5, 'WECHAT', '微信支付', 'ONLINE', 'app_id', 'your_app_id', 'STRING', '应用ID', 1, 0, 90, 0, '', '', '2026-02-02 16:45:14', '2026-03-13 19:10:29', 1);
INSERT INTO `pay_channel_config` VALUES (6, 'WECHAT', '微信支付', 'ONLINE', 'mch_id', 'your_mch_id', 'STRING', '商户号', 1, 0, 90, 0, '', '', '2026-02-02 16:45:14', '2026-03-13 19:10:29', 1);

-- ----------------------------
-- Table structure for pay_config
-- ----------------------------
DROP TABLE IF EXISTS `pay_config`;
CREATE TABLE `pay_config`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  `config_code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '配置编码（唯一标识）',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '配置名称',
  `platform_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '支付平台类型: WECHAT-微信支付, ALIPAY-支付宝, DUMMY-模拟支付',
  `pay_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '支付类型: APP-APP支付, JSAPI-公众号支付, NATIVE-扫码支付, MWEB-H5支付, MINIPROGRAM-小程序支付, FACE-刷脸支付',
  `enabled` tinyint(1) NOT NULL DEFAULT 1 COMMENT '是否启用: 0-禁用, 1-启用',
  `is_default` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否默认配置: 0-否, 1-是',
  `sort` int NOT NULL DEFAULT 0 COMMENT '排序',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_by` bigint NULL DEFAULT NULL COMMENT '创建人ID',
  `update_by` bigint NULL DEFAULT NULL COMMENT '更新人ID',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_tenant_config_code`(`tenant_id` ASC, `config_code` ASC) USING BTREE COMMENT '租户+配置编码唯一索引',
  INDEX `idx_tenant_platform`(`tenant_id` ASC, `platform_type` ASC) USING BTREE COMMENT '租户+平台类型索引',
  INDEX `idx_tenant_pay_type`(`tenant_id` ASC, `pay_type` ASC) USING BTREE COMMENT '租户+支付类型索引',
  INDEX `idx_enabled`(`enabled` ASC) USING BTREE COMMENT '启用状态索引',
  INDEX `idx_is_default`(`is_default` ASC) USING BTREE COMMENT '默认配置索引'
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '支付配置主表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of pay_config
-- ----------------------------
INSERT INTO `pay_config` VALUES (1, 1, 'aa', '', 'wechat', 'app', 1, 1, 1, '', 0, '2026-03-28 17:54:35', '2026-03-28 17:54:35', NULL, NULL);
INSERT INTO `pay_config` VALUES (2, 3, 'XINHUAN_PAY', '可我不敌心欢支付配置', 'wechat', 'app', 1, 1, 1, '', 0, '2026-05-01 23:28:10', '2026-05-01 23:28:10', NULL, NULL);

-- ----------------------------
-- Table structure for pay_config_alipay
-- ----------------------------
DROP TABLE IF EXISTS `pay_config_alipay`;
CREATE TABLE `pay_config_alipay`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `config_id` bigint NOT NULL COMMENT '支付配置主表ID',
  `tenant_id` bigint NOT NULL COMMENT '所属租户ID',
  `app_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '阿里应用ID',
  `merchant_private_key` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '应用私钥',
  `alipay_public_key` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '支付宝公钥',
  `alipay_root_cert` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '支付宝根证书',
  `app_cert_public_key` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '应用公钥证书',
  `notify_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '异步通知地址',
  `return_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '同步通知地址',
  `encrypt_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'AES加密密钥',
  `sign_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'RSA2' COMMENT '签名类型: RSA/RSA2',
  `charset` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'UTF-8' COMMENT '字符编码',
  `format` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'JSON' COMMENT '数据格式',
  `gateway_url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'https://openapi.alipay.com/gateway.do' COMMENT '网关地址',
  `sandbox_gateway_url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'https://openapi.alipaydev.com/gateway.do' COMMENT '沙箱网关地址',
  `sandbox` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否沙箱环境: 0-否, 1-是',
  `encrypt_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'AES' COMMENT '加密方式: AES',
  `connect_timeout` int NOT NULL DEFAULT 10 COMMENT '连接超时时间(秒)',
  `read_timeout` int NOT NULL DEFAULT 10 COMMENT '读取超时时间(秒)',
  `proxy_host` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '代理主机',
  `proxy_port` int NULL DEFAULT NULL COMMENT '代理端口',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_by` bigint NULL DEFAULT NULL COMMENT '创建人ID',
  `update_by` bigint NULL DEFAULT NULL COMMENT '更新人ID',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_config_id`(`config_id` ASC) USING BTREE COMMENT '支付配置ID唯一索引',
  INDEX `idx_tenant_id`(`tenant_id` ASC) USING BTREE COMMENT '租户索引',
  INDEX `idx_app_id`(`app_id` ASC) USING BTREE COMMENT '应用ID索引',
  INDEX `idx_sandbox`(`sandbox` ASC) USING BTREE COMMENT '沙箱环境索引'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '支付宝支付配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of pay_config_alipay
-- ----------------------------

-- ----------------------------
-- Table structure for pay_config_dummy
-- ----------------------------
DROP TABLE IF EXISTS `pay_config_dummy`;
CREATE TABLE `pay_config_dummy`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `config_id` bigint NOT NULL COMMENT '支付配置主表ID',
  `tenant_id` bigint NOT NULL COMMENT '所属租户ID',
  `success_rate` int NOT NULL DEFAULT 100 COMMENT '支付成功率(0-100)',
  `mock_delay` int NOT NULL DEFAULT 0 COMMENT '模拟延迟(毫秒)',
  `callback_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '模拟回调地址',
  `callback_delay` int NOT NULL DEFAULT 0 COMMENT '回调延迟(毫秒)',
  `success_response` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '成功响应模板',
  `fail_response` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '失败响应模板',
  `simulate_error` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否模拟异常: 0-否, 1-是',
  `error_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '模拟错误码',
  `error_msg` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '模拟错误信息',
  `auto_refund` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否自动退款: 0-否, 1-是',
  `refund_delay` int NOT NULL DEFAULT 0 COMMENT '退款延迟(毫秒)',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_by` bigint NULL DEFAULT NULL COMMENT '创建人ID',
  `update_by` bigint NULL DEFAULT NULL COMMENT '更新人ID',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_config_id`(`config_id` ASC) USING BTREE COMMENT '支付配置ID唯一索引',
  INDEX `idx_tenant_id`(`tenant_id` ASC) USING BTREE COMMENT '租户ID索引',
  INDEX `idx_simulate_error`(`simulate_error` ASC) USING BTREE COMMENT '模拟错误索引'
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '模拟支付配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of pay_config_dummy
-- ----------------------------

-- ----------------------------
-- Table structure for pay_config_wechat
-- ----------------------------
DROP TABLE IF EXISTS `pay_config_wechat`;
CREATE TABLE `pay_config_wechat`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `config_id` bigint NOT NULL COMMENT '支付配置主表ID',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  `app_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '微信应用ID(公众号/小程序/APP等)',
  `mch_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '微信商户号(10位数字)',
  `mch_key` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '商户API密钥V2',
  `api_v3_key` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'APIv3密钥(32位字符)',
  `mch_serial_no` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商户证书序列号',
  `private_key` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '商户私钥内容(PKCS#8格式)',
  `private_key_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '商户私钥文件路径',
  `wechatpay_public_key_id` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '微信支付公钥ID',
  `wechatpay_public_key` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '微信支付公钥内容',
  `wechatpay_public_key_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '微信支付公钥文件路径',
  `platform_cert_serial_no` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '平台证书序列号',
  `platform_cert_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '平台证书文件路径',
  `api_domain` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'https://api.mch.weixin.qq.com' COMMENT '网关地址',
  `connect_timeout` int NOT NULL DEFAULT 10 COMMENT '连接超时时间(秒)',
  `read_timeout` int NOT NULL DEFAULT 10 COMMENT '读取超时时间(秒)',
  `notify_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '支付异步通知地址',
  `refund_notify_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '退款异步通知地址',
  `sandbox` tinyint(1) NOT NULL DEFAULT 0 COMMENT '是否沙箱环境: 0-否, 1-是',
  `sign_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'RSA' COMMENT '签名类型: RSA, HMAC-SHA256',
  `cert_store_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'STRING' COMMENT '证书存储方式: FILE-文件, STRING-字符串, CLOUD-云存储',
  `auto_download_cert` tinyint(1) NOT NULL DEFAULT 1 COMMENT '是否自动下载平台证书: 0-否, 1-是',
  `sub_app_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '子商户应用ID',
  `sub_mch_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '子商户号',
  `profit_sharing` tinyint(1) NULL DEFAULT 0 COMMENT '是否支持分账: 0-否, 1-是',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_by` bigint NULL DEFAULT NULL COMMENT '创建人ID',
  `update_by` bigint NULL DEFAULT NULL COMMENT '更新人ID',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_config_id`(`config_id` ASC) USING BTREE COMMENT '支付配置ID唯一',
  INDEX `idx_tenant_id`(`tenant_id` ASC) USING BTREE COMMENT '租户ID索引',
  INDEX `idx_app_id`(`app_id` ASC) USING BTREE COMMENT '应用ID索引',
  INDEX `idx_mch_id`(`mch_id` ASC) USING BTREE COMMENT '商户号索引',
  INDEX `idx_sandbox`(`sandbox` ASC) USING BTREE COMMENT '沙箱环境索引'
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '微信支付配置表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of pay_config_wechat
-- ----------------------------
INSERT INTO `pay_config_wechat` VALUES (1, 1, 1, 'wxe510ad6d4d60bfa8', '1107195457', '', 'dCzmYhzYcCEyRyiHp9Z9MTVMRYoSYwVj', '239431EB597A2C00B8356D7C3043E0FC8D04CEE8', 'MIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQC31Edi9nwLNMwL       BibV+d3lypSXUqnA3S4jC3f75SyvyVmFu1EPS5H0lGfSg2rE8yriLdt25PKEseax       wOz7ARIkqo+pBVtyIaLfvrftUpRFUvxG/8AxQZ2rmeVm9RVRZtGzVdRuNXBwOnnV       /fOf0zRB168dE1K+jJa47wx39TB6f8AqDpm/bzfCnwMqUwFihxUoU5Od4QK1Y6cb       ZugB5VSpxOp2RDLXovj92Du9c/MwfipD/ZvObEfbPXcdpKQ5yBtzNmEjC4o5PrFK       LK2QMPw1JwCotj004TVxaoXSannAKG6ZtXahb1I4rx/DTZ3m12KqcDQQRn0wY5U9       5TqZSmEbAgMBAAECggEAbDleWaXRO2u24JqbjIfRGnLcbgYtiCzu95TN649tcoQw       3yl7PGz6HaqtQOM7nX2ndocW2HVLTdHKhkWVfuSPgOSlNRXBU3z3/Y+zitV+Ex4b       BdWVmaoOoDM3Ohj5lvXYaSMTsFpnurrCdbhPkH1wG39WSeDRavsr1O5vQcQo6USB       669iYR5LLhIRPELxQjSLPfDDKllu48rcS3j365inQPc2QTvbZ63LVKHAs1MQvPvA       dBohlxbvUMIB/5YlYnkgJwwVBONmBfbj6u+f/5Os2W5Z6A3L3+LuvhApNPlUTolo       1jvVpJkHAklowZ8q8AsOm36pfMnH5M+2pjGIRDoP+QKBgQDv8TwKQS/87MDDgmOt       BTzZKPZ2lGsfn+/3Ql7Z/ob6yfMrvOt6EhyG5tTa4TSpBdq9Ar2EphilaYszoKHv       PTBWL8xWA1Tfn0E/vc6j+Hxri6Fd76vJPP8U61KmH+s7/x/HpWEzVV2PYLkkk3k+       gA2P0RmkwvrcZ6bgOSjXNyvgBwKBgQDEIbKE+tr3NWeQx9CqYVNNL4pvzUG6NCrM       4x1v19okYpRowDF1PIzJ6JZURDoB/zBYe0UbzPO1gIRS/ZBK3JT+MpD4iF2IIv2z       /ilSjNv0XBVDIrnPpZcRNcvrr5ZbGgt56VSWvJNObfuuL9mY7QxvZ+dRE1K/5FW8       GUUo9ppJTQKBgQC2V1EVSey5/QGQkipFdlGDhkmmW6v84IJwGRQT/gV92LLfbjZV       EiZzrj/cBoEKYdSVBtwXTlI0gjyzA0OMl6eAF9rlEqsRNelUE15R5ahH4ljDFjwq       NhxzPVIVxPPzKDJyeg+f/yOWrh6E2T2ubYng3TrrpvEVRf/fLhEHXHoPSQKBgEXr       CVv0nYiRJjlrsgx7I5oZf415q5u4qyVdNYpAdciQx/1LvpXfnwT/gE/L/q3ljhOM       5kcR2jNy/DkloYG+fvLbjei7nDRC3RSEX7DI/ERxazcCsyC+FEuTVP3RG5WghETS       lFAkK5NDC/y9nCGzJ8KzVLgHXnF/8bxbedcvijLlAoGBANtrk99k2X1ZVxh3WLUM       i7+6d5dGTed6mYzD7qjC1yCgu6ATrLF/L1qgfVkdpEcwqOB5dZzZX3eAjvXytCtV       xR9s+OqECoujURHY1QlmD0wGuNKDkusmlAqqV1xDCZzsoCdtKgjk+Rytee9BVW6t       Kdi+4BE0vnA+MDgHdUflDtbF', '', 'PUB_KEY_ID_0111071954572026030800292321000401', '-----BEGIN PUBLIC KEY-----         MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAwzm4THV3l2aUkyl/dQln         vzs07PMP6iopZmcWXDvY2hu/N5iAlRwF5iYsKQQw0gRDeRMWlui+HkS7B7udE5T3         quK6i2XablINSRMSNVLtSbBebfvdj2JzmYmV4Z5D2t9DQrsYs22nwQTrojA61lYr         rdpukp0YH3p0IDxzRDzGIkmWT4/DhZ7eL87rB7o9Kvt0tzmg/ybdEsp80tv0h57R         5PGpbPyS28vGyNnqTK/3IgDMkf2AyiQxNqahjAj97pS8WI2uc1lTb076eEmJA4l+         VKmSHVGDOfQE8jReTE/jvjpTP5SxoFyvG/sp+tcLbk8BGjpVZnc6ynzO3AyHbFDp         LQIDAQAB         -----END PUBLIC KEY-----', '', '', '', '', 10, 10, 'https://192.168.1.5:6699/api/v1/pay-order/callback/wechat', 'https://aioveu.com/api/payment/wechat/refund/notify', 0, '', '', 1, '', '', 0, 0, '2026-03-28 18:51:56', '2026-03-29 18:00:14', NULL, NULL);
INSERT INTO `pay_config_wechat` VALUES (2, 2, 3, 'wxe0e6720ed2db3937', '1107195457', '', 'dCzmYhzYcCEyRyiHp9Z9MTVMRYoSYwVj', '239431EB597A2C00B8356D7C3043E0FC8D04CEE8', 'MIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQC31Edi9nwLNMwL BibV+d3lypSXUqnA3S4jC3f75SyvyVmFu1EPS5H0lGfSg2rE8yriLdt25PKEseax wOz7ARIkqo+pBVtyIaLfvrftUpRFUvxG/8AxQZ2rmeVm9RVRZtGzVdRuNXBwOnnV /fOf0zRB168dE1K+jJa47wx39TB6f8AqDpm/bzfCnwMqUwFihxUoU5Od4QK1Y6cb ZugB5VSpxOp2RDLXovj92Du9c/MwfipD/ZvObEfbPXcdpKQ5yBtzNmEjC4o5PrFK LK2QMPw1JwCotj004TVxaoXSannAKG6ZtXahb1I4rx/DTZ3m12KqcDQQRn0wY5U9 5TqZSmEbAgMBAAECggEAbDleWaXRO2u24JqbjIfRGnLcbgYtiCzu95TN649tcoQw 3yl7PGz6HaqtQOM7nX2ndocW2HVLTdHKhkWVfuSPgOSlNRXBU3z3/Y+zitV+Ex4b BdWVmaoOoDM3Ohj5lvXYaSMTsFpnurrCdbhPkH1wG39WSeDRavsr1O5vQcQo6USB 669iYR5LLhIRPELxQjSLPfDDKllu48rcS3j365inQPc2QTvbZ63LVKHAs1MQvPvA dBohlxbvUMIB/5YlYnkgJwwVBONmBfbj6u+f/5Os2W5Z6A3L3+LuvhApNPlUTolo 1jvVpJkHAklowZ8q8AsOm36pfMnH5M+2pjGIRDoP+QKBgQDv8TwKQS/87MDDgmOt BTzZKPZ2lGsfn+/3Ql7Z/ob6yfMrvOt6EhyG5tTa4TSpBdq9Ar2EphilaYszoKHv PTBWL8xWA1Tfn0E/vc6j+Hxri6Fd76vJPP8U61KmH+s7/x/HpWEzVV2PYLkkk3k+ gA2P0RmkwvrcZ6bgOSjXNyvgBwKBgQDEIbKE+tr3NWeQx9CqYVNNL4pvzUG6NCrM 4x1v19okYpRowDF1PIzJ6JZURDoB/zBYe0UbzPO1gIRS/ZBK3JT+MpD4iF2IIv2z /ilSjNv0XBVDIrnPpZcRNcvrr5ZbGgt56VSWvJNObfuuL9mY7QxvZ+dRE1K/5FW8 GUUo9ppJTQKBgQC2V1EVSey5/QGQkipFdlGDhkmmW6v84IJwGRQT/gV92LLfbjZV EiZzrj/cBoEKYdSVBtwXTlI0gjyzA0OMl6eAF9rlEqsRNelUE15R5ahH4ljDFjwq NhxzPVIVxPPzKDJyeg+f/yOWrh6E2T2ubYng3TrrpvEVRf/fLhEHXHoPSQKBgEXr CVv0nYiRJjlrsgx7I5oZf415q5u4qyVdNYpAdciQx/1LvpXfnwT/gE/L/q3ljhOM 5kcR2jNy/DkloYG+fvLbjei7nDRC3RSEX7DI/ERxazcCsyC+FEuTVP3RG5WghETS lFAkK5NDC/y9nCGzJ8KzVLgHXnF/8bxbedcvijLlAoGBANtrk99k2X1ZVxh3WLUM i7+6d5dGTed6mYzD7qjC1yCgu6ATrLF/L1qgfVkdpEcwqOB5dZzZX3eAjvXytCtV xR9s+OqECoujURHY1QlmD0wGuNKDkusmlAqqV1xDCZzsoCdtKgjk+Rytee9BVW6t Kdi+4BE0vnA+MDgHdUflDtbF', '', 'PUB_KEY_ID_0111071954572026030800292321000401', '-----BEGIN PUBLIC KEY----- MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAwzm4THV3l2aUkyl/dQln vzs07PMP6iopZmcWXDvY2hu/N5iAlRwF5iYsKQQw0gRDeRMWlui+HkS7B7udE5T3 quK6i2XablINSRMSNVLtSbBebfvdj2JzmYmV4Z5D2t9DQrsYs22nwQTrojA61lYr rdpukp0YH3p0IDxzRDzGIkmWT4/DhZ7eL87rB7o9Kvt0tzmg/ybdEsp80tv0h57R 5PGpbPyS28vGyNnqTK/3IgDMkf2AyiQxNqahjAj97pS8WI2uc1lTb076eEmJA4l+ VKmSHVGDOfQE8jReTE/jvjpTP5SxoFyvG/sp+tcLbk8BGjpVZnc6ynzO3AyHbFDp LQIDAQAB -----END PUBLIC KEY-----', '', '', '', '', 10, 10, 'https://crushapi.aioveu.com/api/v1/pay-order/wxpay/notify', 'https://aioveu.com/api/payment/wechat/refund/notify', 0, '', '', 1, '', '', 0, 0, '2026-05-01 23:30:19', '2026-05-29 22:45:02', NULL, NULL);

-- ----------------------------
-- Table structure for pay_flow
-- ----------------------------
DROP TABLE IF EXISTS `pay_flow`;
CREATE TABLE `pay_flow`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `flow_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '流水号',
  `payment_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '支付单号',
  `refund_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '退款单号',
  `order_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '业务订单号',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `flow_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '流水类型：PAYMENT-支付 REFUND-退款 SETTLEMENT-结算 ADJUST-调账',
  `flow_direction` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '资金方向：IN-入金 OUT-出金',
  `amount` decimal(15, 2) NOT NULL DEFAULT 0.00 COMMENT '流水金额',
  `balance_before` decimal(15, 2) NULL DEFAULT 0.00 COMMENT '交易前余额',
  `balance_after` decimal(15, 2) NULL DEFAULT 0.00 COMMENT '交易后余额',
  `channel_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '渠道编码',
  `third_flow_no` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '第三方流水号',
  `flow_status` tinyint NOT NULL DEFAULT 0 COMMENT '流水状态：0-处理中 1-成功 2-失败',
  `trade_time` datetime NOT NULL COMMENT '交易时间',
  `complete_time` datetime NULL DEFAULT NULL COMMENT '完成时间',
  `error_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '错误代码',
  `error_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '错误信息',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建人',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新人',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_flow_no`(`flow_no` ASC) USING BTREE COMMENT '流水号唯一',
  UNIQUE INDEX `uk_third_flow`(`channel_code` ASC, `third_flow_no` ASC, `flow_type` ASC) USING BTREE COMMENT '渠道编码 和 第三方流水号 和 流水类型唯一',
  INDEX `idx_payment_no`(`payment_no` ASC) USING BTREE COMMENT '支付单号索引',
  INDEX `idx_refund_no`(`refund_no` ASC) USING BTREE COMMENT '退款单号索引',
  INDEX `idx_order_no`(`order_no` ASC) USING BTREE COMMENT '业务订单号索引',
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE COMMENT '用户ID索引',
  INDEX `idx_trade_time`(`trade_time` ASC) USING BTREE COMMENT '交易时间索引',
  INDEX `idx_flow_type`(`flow_type` ASC) USING BTREE COMMENT '流水类型索引',
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE COMMENT '创建时间索引',
  INDEX `idx_tenant`(`tenant_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '支付流水表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_flow
-- ----------------------------
INSERT INTO `pay_flow` VALUES (1, '202605290000100001', 'PAY1778317956207874129', NULL, '202605090000102614', 10, '0', '0', 1.00, 0.00, 0.00, 'WECHAT', 'MOCK_PAY1778317956207874129', 1, '2026-05-29 21:40:14', '2026-05-29 21:40:14', NULL, NULL, '支付回调成功', 0, 'system', 'system', '2026-05-29 21:40:14', '2026-05-29 21:40:14', 3);
INSERT INTO `pay_flow` VALUES (2, '202607260000100001', 'PAY20260726000013', NULL, '202607260000109045', 10, 'PAYMENT', 'IN', 10.00, 0.00, 0.00, 'WECHAT', '4200003215202607263538151144', 1, '2026-07-26 21:25:25', '2026-07-26 21:25:25', NULL, NULL, '支付回调成功', 0, 'system', 'system', '2026-07-26 21:25:25', '2026-07-26 21:25:25', 3);
INSERT INTO `pay_flow` VALUES (4, '202607260000100002', 'PAY20260726000014', NULL, '202607260000105941', 10, 'PAYMENT', 'IN', 10.00, 0.00, 0.00, 'WECHAT', '4200003183202607260328568166', 1, '2026-07-26 22:14:29', '2026-07-26 22:14:29', NULL, NULL, '支付回调成功', 0, 'system', 'system', '2026-07-26 22:14:29', '2026-07-26 22:14:29', 3);
INSERT INTO `pay_flow` VALUES (5, 'FL202607260000109160', 'PAY20260726000015', NULL, '202607260000104380', 10, 'PAYMENT', 'IN', 10.00, 0.00, 0.00, 'WECHAT', '4500000306202607265045856576', 1, '2026-07-26 22:34:10', '2026-07-26 22:34:10', NULL, NULL, '支付回调成功', 0, 'system', 'system', '2026-07-26 22:34:10', '2026-07-26 22:34:10', 3);
INSERT INTO `pay_flow` VALUES (6, 'FL202607260000105034', 'PAY20260726000016', NULL, '202607260000109253', 10, 'PAYMENT', 'IN', 10.00, 0.00, 0.00, 'WECHAT', '4200003205202607263432636709', 1, '2026-07-26 23:00:02', '2026-07-26 23:00:02', NULL, NULL, '支付回调成功', 0, 'system', 'system', '2026-07-26 23:00:02', '2026-07-26 23:00:02', 3);
INSERT INTO `pay_flow` VALUES (7, 'FL202607270000107341', 'PAY20260727000001', NULL, '202607270000107213', 10, 'PAYMENT', 'IN', 10.00, 0.00, 0.00, 'WECHAT', '4500000249202607275847092371', 1, '2026-07-27 18:37:51', '2026-07-27 18:37:51', NULL, NULL, '支付回调成功', 0, 'system', 'system', '2026-07-27 18:37:51', '2026-07-27 18:37:51', 3);
INSERT INTO `pay_flow` VALUES (8, 'FL202607270000108563', 'PAY20260727000002', NULL, '202607270000105137', 10, 'PAYMENT', 'IN', 10.00, 0.00, 0.00, 'WECHAT', '4200003131202607276029745232', 1, '2026-07-27 18:50:23', '2026-07-27 18:50:23', NULL, NULL, '支付回调成功', 0, 'system', 'system', '2026-07-27 18:50:23', '2026-07-27 18:50:23', 3);
INSERT INTO `pay_flow` VALUES (9, 'FL202607270000104977', 'PAY20260727000003', NULL, '202607270000105901', 10, 'PAYMENT', 'IN', 10.00, 0.00, 0.00, 'WECHAT', '4500000272202607277807395844', 1, '2026-07-27 18:54:19', '2026-07-27 18:54:19', NULL, NULL, '支付回调成功', 0, 'system', 'system', '2026-07-27 18:54:19', '2026-07-27 18:54:19', 3);
INSERT INTO `pay_flow` VALUES (10, 'FL202607270000106961', 'PAY20260727000004', NULL, '202607270000103357', 10, 'PAYMENT', 'IN', 10.00, 0.00, 0.00, 'WECHAT', '4200003130202607271860175230', 1, '2026-07-27 19:03:48', '2026-07-27 19:03:48', NULL, NULL, '支付回调成功', 0, 'system', 'system', '2026-07-27 19:03:48', '2026-07-27 19:03:48', 3);
INSERT INTO `pay_flow` VALUES (11, 'FL202607270000107142', 'PAY20260727000005', NULL, '202607270000100432', 10, 'PAYMENT', 'IN', 10.00, 0.00, 0.00, 'WECHAT', '4200003179202607279461251337', 1, '2026-07-27 19:16:51', '2026-07-27 19:16:51', NULL, NULL, '支付回调成功', 0, 'system', 'system', '2026-07-27 19:16:51', '2026-07-27 19:16:51', 3);
INSERT INTO `pay_flow` VALUES (12, 'FL202607270000104229', 'PAY20260727000006', NULL, '202607270000107794', 10, 'PAYMENT', 'IN', 10.00, 0.00, 0.00, 'WECHAT', '4200003183202607274998460192', 1, '2026-07-27 19:18:18', '2026-07-27 19:18:18', NULL, NULL, '支付回调成功', 0, 'system', 'system', '2026-07-27 19:18:18', '2026-07-27 19:18:18', 3);
INSERT INTO `pay_flow` VALUES (13, 'FL202607270000106541', 'PAY20260727000007', NULL, '202607270000108176', 10, 'PAYMENT', 'IN', 10.00, 0.00, 0.00, 'WECHAT', '4200003130202607277360990424', 1, '2026-07-27 19:21:06', '2026-07-27 19:21:06', NULL, NULL, '支付回调成功', 0, 'system', 'system', '2026-07-27 19:21:06', '2026-07-27 19:21:06', 3);
INSERT INTO `pay_flow` VALUES (14, 'FL202608220000103842', 'PAY20260822000002', NULL, '202608220000101620', 10, 'PAYMENT', 'IN', 10.00, 0.00, 0.00, 'WECHAT', '4500000359202608227936970266', 1, '2026-08-22 13:12:56', '2026-08-22 13:12:56', NULL, NULL, '支付回调成功', 0, 'system', 'system', '2026-08-22 13:12:56', '2026-08-22 13:12:56', 3);

-- ----------------------------
-- Table structure for pay_notify
-- ----------------------------
DROP TABLE IF EXISTS `pay_notify`;
CREATE TABLE `pay_notify`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `notify_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '通知编号',
  `payment_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '支付单号',
  `refund_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '退款单号',
  `notify_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '通知类型：PAYMENT-支付 REFUND-退款',
  `notify_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '通知地址',
  `request_data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '请求数据',
  `response_data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '响应数据',
  `notify_status` tinyint NOT NULL DEFAULT 0 COMMENT '通知状态：0-待通知 1-通知中 2-通知成功 3-通知失败',
  `notify_count` int NOT NULL DEFAULT 0 COMMENT '通知次数',
  `max_notify_count` int NOT NULL DEFAULT 5 COMMENT '最大通知次数',
  `next_notify_time` datetime NOT NULL COMMENT '下次通知时间',
  `last_notify_time` datetime NULL DEFAULT NULL COMMENT '最后通知时间',
  `success_time` datetime NULL DEFAULT NULL COMMENT '成功时间',
  `error_message` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '错误信息',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_notify_no`(`notify_no` ASC) USING BTREE COMMENT '通知编号唯一',
  INDEX `idx_payment_no`(`payment_no` ASC) USING BTREE COMMENT '支付单号索引',
  INDEX `idx_refund_no`(`refund_no` ASC) USING BTREE COMMENT '退款单号索引',
  INDEX `idx_notify_status`(`notify_status` ASC) USING BTREE COMMENT '通知状态索引',
  INDEX `idx_next_notify_time`(`next_notify_time` ASC) USING BTREE COMMENT '下次通知时间索引',
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE COMMENT '创建时间索引',
  INDEX `idx_tenant`(`tenant_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '支付通知表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_notify
-- ----------------------------

-- ----------------------------
-- Table structure for pay_order
-- ----------------------------
DROP TABLE IF EXISTS `pay_order`;
CREATE TABLE `pay_order`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `payment_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '支付单号，唯一，格式：PAYyyyyMMddHHmmss+6位随机',
  `order_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '业务订单号（如退款单号、订单号）',
  `biz_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '业务类型：REFUND-退款 ORDER-订单 RECHARGE-充值',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `payment_amount` decimal(15, 2) NOT NULL DEFAULT 0.00 COMMENT '支付/退款金额',
  `payment_status` tinyint NOT NULL DEFAULT 0 COMMENT '支付状态：0-待支付 1-支付中 2-支付成功 3-支付失败 4-已关闭 5-已退款',
  `payment_channel` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '支付渠道：ALIPAY-支付宝 WECHAT-微信 UNIONPAY-银联 BALANCE-余额',
  `payment_method` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '支付方式：APP-APP支付 H5-H5支付 JSAPI-小程序/公众号 NATIVE-扫码支付',
  `payment_time` datetime NULL DEFAULT NULL COMMENT '支付时间',
  `payment_expire_time` datetime NULL DEFAULT NULL COMMENT '支付过期时间',
  `third_payment_no` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '第三方支付单号',
  `third_transaction_no` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '第三方交易流水号',
  `attach_data` json NULL COMMENT '附加数据，JSON格式',
  `notify_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '异步通知地址',
  `return_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '同步返回地址',
  `client_ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '客户端IP',
  `device_info` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '设备信息',
  `subject` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '订单标题',
  `body` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '订单描述',
  `currency` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'CNY' COMMENT '币种，默认人民币',
  `error_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '错误代码',
  `error_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '错误信息',
  `notify_status` tinyint NULL DEFAULT 0 COMMENT '通知状态：0-未通知 1-通知中 2-通知成功 3-通知失败',
  `notify_count` int NULL DEFAULT 0 COMMENT '通知次数',
  `last_notify_time` datetime NULL DEFAULT NULL COMMENT '最后通知时间',
  `next_notify_time` datetime NULL DEFAULT NULL COMMENT '下次通知时间',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建人',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新人',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `version` int NOT NULL DEFAULT 0 COMMENT '版本号（用于乐观锁）',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  `last_query_time` datetime NULL DEFAULT NULL COMMENT '最后一次微信查询时间',
  `payment_scene` int NOT NULL COMMENT '支付场景',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_payment_no`(`payment_no` ASC) USING BTREE COMMENT '支付单号唯一',
  UNIQUE INDEX `uk_order_no_biz_type`(`order_no` ASC, `biz_type` ASC, `payment_channel` ASC) USING BTREE COMMENT '业务订单号，业务类型，支付渠道唯一',
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE COMMENT '用户ID索引',
  INDEX `idx_payment_status`(`payment_status` ASC) USING BTREE COMMENT '支付状态索引',
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE COMMENT '创建时间索引',
  INDEX `idx_payment_channel`(`payment_channel` ASC) USING BTREE COMMENT '支付渠道索引',
  INDEX `idx_payment_time`(`payment_time` ASC) USING BTREE COMMENT '支付时间索引',
  INDEX `idx_third_payment_no`(`third_payment_no` ASC) USING BTREE COMMENT '第三方支付单号索引',
  INDEX `idx_tenant`(`tenant_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 184 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '支付订单主表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_order
-- ----------------------------
INSERT INTO `pay_order` VALUES (8, 'PAY1770885438143405623', '202602120000053047', 'bizType', 5, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202602120000053047', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-02-12 16:37:18', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (9, 'PAY1770886697348179660', '202602120000053039', 'bizType', 5, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202602120000053039', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-02-12 16:58:17', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (10, 'PAY1770886966552660119', '202602120000050752', 'bizType', 5, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202602120000050752', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-02-12 17:02:47', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (11, 'PAY1770887243204543050', '202602120000056938', 'bizType', 5, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202602120000056938', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-02-12 17:07:23', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (13, 'PAY1770897691986898565', '202602120000058090', 'bizType', 5, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202602120000058090', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-02-12 20:01:32', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (14, 'PAY1770898039326852421', '202602120000055625', 'bizType', 5, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202602120000055625', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-02-12 20:07:19', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (15, 'PAY1770898202506241011', '202602120000055650', 'bizType', 5, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202602120000055650', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-02-12 20:10:03', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (16, 'PAY1770899727788777511', '202602120000054524', 'bizType', 5, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202602120000054524', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-02-12 20:35:28', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (17, 'PAY1770899860227885295', '202602120000058668', 'bizType', 5, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202602120000058668', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-02-12 20:37:40', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (18, 'PAY1770900069402313072', '202602120000055126', 'bizType', 5, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202602120000055126', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-02-12 20:41:09', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (19, 'PAY1770900186027952055', '202602120000050311', 'bizType', 5, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202602120000050311', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-02-12 20:43:06', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (20, 'PAY1770900444839522667', '202602120000057015', 'bizType', 5, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202602120000057015', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-02-12 20:47:25', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (21, 'PAY1770900791736228025', '202602120000051301', 'bizType', 5, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202602120000051301', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-02-12 20:53:12', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (22, 'PAY1770900863620975387', '202602120000051673', 'bizType', 5, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202602120000051673', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-02-12 20:54:24', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (45, 'PAY1773067398713689691', '202603090000066539', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603090000066539', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-09 22:43:19', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (46, 'PAY1773112737173362233', '202603100000068842', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000068842', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 11:18:57', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (47, 'PAY1773113151800384625', '202603100000068119', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000068119', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 11:25:52', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (48, 'PAY1773113382933987287', '202603100000062600', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000062600', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 11:29:43', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (49, 'PAY1773113671082465991', '202603100000065503', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000065503', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 11:34:31', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (50, 'PAY1773113747063470142', '202603100000061736', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000061736', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 11:35:47', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (51, 'PAY1773113803468326819', '202603100000060946', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000060946', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 11:36:43', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (52, 'PAY1773113840334676899', '202603100000061241', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000061241', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 11:37:20', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (53, 'PAY1773113940719287054', '202603100000062206', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000062206', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 11:39:01', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (54, 'PAY1773113983536365560', '202603100000061351', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000061351', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 11:39:44', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (55, 'PAY1773114607713566414', '202603100000067768', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000067768', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 11:50:08', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (56, 'PAY1773114824613522898', '202603100000062934', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000062934', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 11:53:45', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (57, 'PAY1773116804036310629', '202603100000069356', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000069356', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 12:26:44', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (58, 'PAY1773128148528257481', '202603100000066934', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000066934', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 15:35:49', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (59, 'PAY1773129065471623579', '202603100000060208', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000060208', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 15:51:06', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (60, 'PAY1773129346728854266', '202603100000067621', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000067621', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 15:55:47', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (61, 'PAY1773129607202242139', '202603100000066180', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000066180', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 16:00:07', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (62, 'PAY1773129781318543529', '202603100000062071', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000062071', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 16:03:01', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (63, 'PAY1773130012064313339', '202603100000066210', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000066210', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 16:06:52', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (64, 'PAY1773130409823497455', '202603100000063499', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000063499', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 16:13:30', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (65, 'PAY1773130559098789765', '202603100000062596', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000062596', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 16:15:59', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (66, 'PAY1773130671848515239', '202603100000067609', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000067609', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 16:17:52', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (67, 'PAY1773130992280788715', '202603100000060920', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000060920', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 16:23:12', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (68, 'PAY1773132207709111972', '202603100000062267', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000062267', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 16:43:28', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (69, 'PAY1773133069184979352', '202603100000067604', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000067604', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 16:57:49', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (70, 'PAY1773133871226661969', '202603100000068005', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000068005', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 17:11:11', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (71, 'PAY1773133960976717408', '202603100000069241', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000069241', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 17:12:41', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (72, 'PAY1773134089641913775', '202603100000064752', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000064752', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 17:14:50', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (73, 'PAY1773134516225639380', '202603100000069512', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000069512', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 17:21:56', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (74, 'PAY1773134765779594539', '202603100000064553', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000064553', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 17:26:06', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (75, 'PAY1773135806799621217', '202603100000061547', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000061547', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 17:43:27', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (76, 'PAY1773136561391430329', '202603100000061348', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000061348', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 17:56:01', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (77, 'PAY1773138505802164761', '202603100000060752', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000060752', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 18:28:26', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (78, 'PAY1773138653284754998', '202603100000060421', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603100000060421', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-10 18:30:53', '2026-03-13 19:10:34', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (89, 'PAY1774779389114451519', '202603290000064779', 'bizType', 6, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202603290000064779', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-03-29 18:16:29', '2026-03-29 18:16:29', 0, 1, NULL, 0);
INSERT INTO `pay_order` VALUES (92, 'PAY1777649505535382378', '202605010000100733', 'bizType', 10, 0.00, 0, 'channel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202605010000100733', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-05-01 23:31:46', '2026-05-01 23:31:46', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (93, 'PAY1778317956207874129', '202605090000102614', 'bizType', 10, 0.00, 2, 'channel', NULL, '2026-02-11 12:30:00', NULL, NULL, 'MOCK_PAY1778317956207874129', '{\"wechat_openid\": \"oUpF8uMuAJO_M2pxb1Q9zNjWeS6o\", \"wechat_cash_fee\": null, \"wechat_err_code\": null, \"wechat_fee_type\": null, \"wechat_time_end\": \"20260211123000\", \"wechat_bank_type\": \"CFT\", \"wechat_trade_type\": null, \"wechat_result_code\": \"SUCCESS\", \"wechat_err_code_des\": null, \"wechat_transaction_id\": \"MOCK_PAY1778317956207874129\", \"wechat_settlement_total_fee\": null}', NULL, NULL, NULL, NULL, '商品购买', '订单号：202605090000102614', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-05-09 17:12:36', '2026-05-09 17:12:36', 1, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (94, 'PAY20260616000001', '202606160000102379', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', '3', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-16 01:02:43', '2026-06-16 01:02:43', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (95, 'PAY20260616000002', '202606160000100394', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', '3', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-16 01:27:08', '2026-06-16 01:27:08', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (96, 'PAY20260616000003', '202606160000103006', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606160000103006', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-16 01:30:00', '2026-06-16 01:30:00', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (97, 'PAY20260616000004', '202606160000106949', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606160000106949', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-16 02:29:28', '2026-06-16 02:29:28', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (98, 'PAY20260616000005', '202606160000102423', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606160000102423', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-16 20:52:01', '2026-06-16 20:52:01', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (99, 'PAY20260616000006', '202606160000100637', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606160000100637', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-16 20:53:49', '2026-06-16 20:53:49', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (100, 'PAY20260616000007', '202606160000106136', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606160000106136', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-16 20:57:20', '2026-06-16 20:57:20', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (101, 'PAY20260616000008', '202606160000101198', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606160000101198', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-16 21:29:46', '2026-06-16 21:29:46', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (102, 'PAY20260616000009', '202606160000108870', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606160000108870', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-16 21:35:48', '2026-06-16 21:35:48', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (103, 'PAY20260616000010', '202606160000109777', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606160000109777', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-16 21:38:58', '2026-06-16 21:38:58', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (104, 'PAY20260616000011', '202606160000103417', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606160000103417', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-16 21:44:38', '2026-06-16 21:44:38', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (105, 'PAY20260616000012', '202606160000105265', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606160000105265', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-16 21:45:28', '2026-06-16 21:45:28', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (106, 'PAY20260616000013', '202606160000101032', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606160000101032', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-16 22:44:38', '2026-06-16 22:44:38', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (107, 'PAY20260616000014', '202606160000103061', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606160000103061', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-16 22:51:03', '2026-06-16 22:51:03', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (108, 'PAY20260617000001', '202606170000107361', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606170000107361', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-17 00:14:13', '2026-06-17 00:14:13', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (109, 'PAY20260617000002', '202606170000100927', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606170000100927', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-17 00:17:24', '2026-06-17 00:17:24', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (110, 'PAY20260617000003', '202606170000103545', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606170000103545', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-17 00:21:13', '2026-06-17 00:21:13', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (111, 'PAY20260617000004', '202606170000102575', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606170000102575', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-17 00:23:37', '2026-06-17 00:23:37', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (112, 'PAY20260620000001', '202606200000102868', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606200000102868', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-20 17:52:39', '2026-06-20 17:52:39', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (113, 'PAY20260620000002', '202606200000105693', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606200000105693', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-20 17:55:07', '2026-06-20 17:55:07', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (114, 'PAY20260620000003', '202606200000101096', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606200000101096', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-20 19:12:42', '2026-06-20 19:12:42', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (115, 'PAY20260620000004', '202606200000104296', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606200000104296', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-20 19:34:13', '2026-06-20 19:34:13', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (116, 'PAY20260620000005', '202606200000101128', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606200000101128', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-20 19:41:53', '2026-06-20 19:41:53', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (117, 'PAY20260620000006', '202606200000107915', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606200000107915', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-20 20:26:52', '2026-06-20 20:26:52', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (118, 'PAY20260620000007', '202606200000108271', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606200000108271', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-20 20:50:35', '2026-06-20 20:50:35', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (119, 'PAY20260623000001', '202606230000106194', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606230000106194', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-23 12:38:34', '2026-06-23 12:38:34', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (120, 'PAY20260623000002', '202606230000101021', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606230000101021', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-23 12:45:23', '2026-06-23 12:45:23', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (121, 'PAY20260623000003', '202606230000107341', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606230000107341', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-23 13:00:12', '2026-06-23 13:00:12', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (122, 'PAY20260623000004', '202606230000106467', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606230000106467', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-23 13:13:47', '2026-06-23 13:13:47', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (123, 'PAY20260623000005', '202606230000105219', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606230000105219', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-23 13:18:28', '2026-06-23 13:18:28', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (124, 'PAY20260623000006', '202606230000106449', 'ORDER_PAY', 10, 10.00, 2, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606230000106449', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-23 13:28:57', '2026-06-23 13:28:58', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (125, 'PAY20260623000007', '202606230000105644', 'ORDER_PAY', 10, 10.00, 2, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606230000105644', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-23 13:34:46', '2026-06-23 13:34:47', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (126, 'PAY20260623000008', '202606230000103407', 'ORDER_PAY', 10, 10.00, 2, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606230000103407', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-23 13:41:20', '2026-06-23 13:41:22', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (127, 'PAY20260623000009', '202606230000102100', 'ORDER_PAY', 10, 10.00, 2, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606230000102100', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-23 13:42:27', '2026-06-23 13:42:28', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (128, 'PAY20260623000010', '202606230000107789', 'ORDER_PAY', 10, 10.00, 2, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606230000107789', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-23 13:49:18', '2026-06-23 13:49:19', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (129, 'PAY20260623000011', '202606230000107867', 'ORDER_PAY', 10, 10.00, 2, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606230000107867', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-23 13:57:41', '2026-06-23 13:57:43', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (130, 'PAY20260626000001', '202606260000105964', 'ORDER_PAY', 10, 10.00, 2, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202606260000105964', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-06-26 11:34:04', '2026-06-26 11:34:09', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (131, 'PAY20260701000001', '202607010000105604', 'ORDER_PAY', 10, 10.00, 2, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607010000105604', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-01 00:45:05', '2026-07-01 00:45:11', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (132, 'PAY20260718000001', '202607180000108054', 'ORDER_PAY', 10, 10.00, 2, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607180000108054', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-18 16:21:11', '2026-07-18 16:21:13', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (133, 'PAY20260718000002', '202607180000104658', 'ORDER_PAY', 10, 10.00, 2, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607180000104658', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-18 16:36:34', '2026-07-18 16:36:36', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (134, 'PAY20260718000003', '202607180000108502', 'ORDER_PAY', 10, 10.00, 2, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607180000108502', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-18 16:38:18', '2026-07-18 16:38:22', 0, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (135, 'PAY20260718000004', '202607180000102025', 'ORDER_PAY', 10, 10.00, 2, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607180000102025', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-18 18:30:12', '2026-07-18 18:30:13', 1, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (136, 'PAY20260718000005', '202607180000104449', 'ORDER_PAY', 10, 10.00, 2, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607180000104449', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-18 18:32:09', '2026-07-18 18:32:11', 1, 3, NULL, 0);
INSERT INTO `pay_order` VALUES (137, 'PAY20260718000006', '202607180000104074', 'ORDER_PAY', 10, 10.00, 3, 'WECHAT', 'JSAPI', '2026-07-18 18:45:18', NULL, NULL, '4200003180202607185513374846', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607180000104074', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-18 18:45:09', '2026-07-18 18:45:24', 1, 3, '2026-07-18 18:45:25', 0);
INSERT INTO `pay_order` VALUES (138, 'PAY20260721000002', '202607210000103384', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607210000103384', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-21 21:20:53', '2026-07-21 21:20:53', 0, 3, NULL, 1);
INSERT INTO `pay_order` VALUES (139, 'PAY20260721000003', '202607210000101838', 'ORDER_PAY', 10, 10.00, 1, 'UNIONPAY', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607210000101838', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-21 21:23:38', '2026-07-21 21:23:38', 0, 3, NULL, 1);
INSERT INTO `pay_order` VALUES (140, 'PAY20260721000004', '202607210000102621', 'ORDER_PAY', 10, 10.00, 1, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607210000102621', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-21 21:34:23', '2026-07-21 21:34:23', 0, 3, NULL, 1);
INSERT INTO `pay_order` VALUES (141, 'PAY20260721000005', '202607210000105023', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-21 21:41:09', NULL, NULL, '4200003221202607210461126287', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607210000105023', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-21 21:40:52', '2026-07-21 21:41:17', 1, 3, '2026-07-21 21:41:17', 1);
INSERT INTO `pay_order` VALUES (142, 'PAY20260721000006', '202607210000104895', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-21 21:45:47', NULL, NULL, '4200003217202607219252895646', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607210000104895', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-21 21:45:17', '2026-07-21 21:45:55', 1, 3, '2026-07-21 21:45:56', 1);
INSERT INTO `pay_order` VALUES (143, 'PAY20260721000007', '202607210000103592', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-21 21:53:23', NULL, NULL, '4200003130202607212786484302', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607210000103592', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-21 21:53:12', '2026-07-21 21:53:32', 1, 3, '2026-07-21 21:53:32', 1);
INSERT INTO `pay_order` VALUES (144, 'PAY20260721000008', '202607210000107549', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-21 22:48:16', NULL, NULL, '4200003206202607211711284867', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607210000107549', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-21 22:48:02', '2026-07-21 22:48:21', 1, 3, '2026-07-21 22:48:21', 1);
INSERT INTO `pay_order` VALUES (145, 'PAY20260725000001', '202607250000101309', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-25 18:33:44', NULL, NULL, '4500000265202607253359370501', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607250000101309', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-25 18:33:32', '2026-07-25 18:33:52', 1, 3, '2026-07-25 18:33:52', 1);
INSERT INTO `pay_order` VALUES (146, 'PAY20260725000002', '202607250000103515', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-25 18:42:59', NULL, NULL, '4200003212202607256202272664', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607250000103515', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-25 18:42:47', '2026-07-25 18:43:08', 1, 3, '2026-07-25 18:43:08', 1);
INSERT INTO `pay_order` VALUES (147, 'PAY20260725000003', '202607250000109560', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-25 18:57:55', NULL, NULL, '4200003136202607251124346444', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607250000109560', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-25 18:57:47', '2026-07-25 18:58:02', 1, 3, '2026-07-25 18:58:02', 1);
INSERT INTO `pay_order` VALUES (148, 'PAY20260725000004', '202607250000104723', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-25 19:01:40', NULL, NULL, '4500000250202607257587709232', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607250000104723', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-25 19:01:30', '2026-07-25 19:01:50', 1, 3, '2026-07-25 19:01:50', 1);
INSERT INTO `pay_order` VALUES (149, 'PAY20260725000005', '202607250000100312', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-25 19:46:15', NULL, NULL, '4500000266202607259381364879', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607250000100312', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-25 19:46:05', '2026-07-25 19:46:21', 1, 3, '2026-07-25 19:46:22', 1);
INSERT INTO `pay_order` VALUES (150, 'PAY20260725000006', '202607250000104262', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-25 22:13:03', NULL, NULL, '4200003211202607255975726892', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607250000104262', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-25 22:12:48', '2026-07-25 22:13:09', 1, 3, '2026-07-25 22:13:10', 1);
INSERT INTO `pay_order` VALUES (151, 'PAY20260725000007', '202607250000106340', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-25 22:16:36', NULL, NULL, '4200003211202607251117197636', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607250000106340', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-25 22:16:23', '2026-07-25 22:16:41', 1, 3, '2026-07-25 22:16:42', 1);
INSERT INTO `pay_order` VALUES (152, 'PAY20260725000008', '202607250000102607', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-25 22:21:44', NULL, NULL, '4200003181202607255358729729', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607250000102607', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-25 22:21:34', '2026-07-25 22:21:49', 1, 3, '2026-07-25 22:21:49', 1);
INSERT INTO `pay_order` VALUES (153, 'PAY20260725000009', '202607250000105502', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-25 22:24:01', NULL, NULL, '4500000275202607252539514288', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607250000105502', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-25 22:23:53', '2026-07-25 22:24:07', 1, 3, '2026-07-25 22:24:08', 1);
INSERT INTO `pay_order` VALUES (154, 'PAY20260725000010', '202607250000109300', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-25 22:25:14', NULL, NULL, '4200003182202607252682248050', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607250000109300', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-25 22:25:05', '2026-07-25 22:25:19', 1, 3, '2026-07-25 22:25:20', 1);
INSERT INTO `pay_order` VALUES (155, 'PAY20260725000011', '202607250000101571', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-25 22:29:41', NULL, NULL, '4500000260202607252197083545', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607250000101571', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-25 22:29:24', '2026-07-25 22:29:47', 1, 3, '2026-07-25 22:29:48', 1);
INSERT INTO `pay_order` VALUES (156, 'PAY20260725000012', '202607250000108638', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-25 22:34:53', NULL, NULL, '4200003184202607252007984738', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607250000108638', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-25 22:34:42', '2026-07-25 22:35:04', 1, 3, '2026-07-25 22:35:05', 1);
INSERT INTO `pay_order` VALUES (157, 'PAY20260725000013', '202607250000101640', 'ORDER_PAY', 10, 10.00, 10, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607250000101640', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-25 22:35:51', '2026-07-25 22:35:52', 1, 3, NULL, 1);
INSERT INTO `pay_order` VALUES (158, 'PAY20260725000014', '202607250000105158', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-25 22:39:06', NULL, NULL, '4200003206202607250790573248', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607250000105158', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-25 22:38:56', '2026-07-25 22:39:11', 1, 3, '2026-07-25 22:39:12', 1);
INSERT INTO `pay_order` VALUES (159, 'PAY20260726000001', '202607260000100342', 'ORDER_PAY', 10, 10.00, 10, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607260000100342', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-26 18:07:35', '2026-07-26 18:07:39', 1, 3, NULL, 1);
INSERT INTO `pay_order` VALUES (160, 'PAY20260726000002', '202607260000103828', 'ORDER_PAY', 10, 10.00, 0, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607260000103828', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-26 18:17:50', '2026-07-26 18:17:50', 0, 3, NULL, 1);
INSERT INTO `pay_order` VALUES (161, 'PAY20260726000003', '202607260000106132', 'ORDER_PAY', 10, 10.00, 0, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607260000106132', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-26 18:18:13', '2026-07-26 18:18:13', 0, 3, NULL, 1);
INSERT INTO `pay_order` VALUES (162, 'PAY20260726000004', '202607260000106860', 'ORDER_PAY', 10, 10.00, 0, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607260000106860', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-26 18:19:12', '2026-07-26 18:19:12', 0, 3, NULL, 1);
INSERT INTO `pay_order` VALUES (163, 'PAY20260726000005', '202607260000106462', 'ORDER_PAY', 10, 10.00, 0, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607260000106462', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-26 18:25:59', '2026-07-26 18:25:59', 0, 3, NULL, 1);
INSERT INTO `pay_order` VALUES (164, 'PAY20260726000006', '202607260000109136', 'ORDER_PAY', 10, 10.00, 10, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607260000109136', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-26 18:29:33', '2026-07-26 18:29:35', 1, 3, NULL, 1);
INSERT INTO `pay_order` VALUES (165, 'PAY20260726000007', '202607260000108994', 'ORDER_PAY', 10, 10.00, 10, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607260000108994', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-26 18:40:57', '2026-07-26 18:41:00', 1, 3, NULL, 1);
INSERT INTO `pay_order` VALUES (166, 'PAY20260726000008', '202607260000105382', 'ORDER_PAY', 10, 10.00, 10, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607260000105382', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-26 19:20:08', '2026-07-26 19:20:16', 1, 3, NULL, 1);
INSERT INTO `pay_order` VALUES (167, 'PAY20260726000009', '202607260000101781', 'ORDER_PAY', 10, 10.00, 10, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607260000101781', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-26 19:27:46', '2026-07-26 19:27:48', 1, 3, NULL, 1);
INSERT INTO `pay_order` VALUES (168, 'PAY20260726000010', '202607260000106329', 'ORDER_PAY', 10, 10.00, 10, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607260000106329', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-26 19:33:29', '2026-07-26 19:33:31', 1, 3, NULL, 1);
INSERT INTO `pay_order` VALUES (169, 'PAY20260726000011', '202607260000103101', 'ORDER_PAY', 10, 10.00, 10, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607260000103101', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-26 19:34:35', '2026-07-26 19:34:37', 1, 3, NULL, 1);
INSERT INTO `pay_order` VALUES (170, 'PAY20260726000012', '202607260000105871', 'ORDER_PAY', 10, 10.00, 10, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607260000105871', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-26 20:44:04', '2026-07-26 20:44:07', 1, 3, NULL, 1);
INSERT INTO `pay_order` VALUES (171, 'PAY20260726000013', '202607260000109045', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-26 21:25:18', NULL, NULL, '4200003215202607263538151144', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607260000109045', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-26 21:25:06', '2026-07-26 21:25:25', 2, 3, '2026-07-26 21:25:26', 1);
INSERT INTO `pay_order` VALUES (172, 'PAY20260726000014', '202607260000105941', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-26 22:14:22', NULL, NULL, '4200003183202607260328568166', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607260000105941', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-26 22:14:08', '2026-07-26 22:14:31', 2, 3, '2026-07-26 22:14:32', 1);
INSERT INTO `pay_order` VALUES (173, 'PAY20260726000015', '202607260000104380', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-26 22:34:04', NULL, NULL, '4500000306202607265045856576', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607260000104380', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-26 22:33:52', '2026-07-26 22:34:12', 2, 3, '2026-07-26 22:34:13', 1);
INSERT INTO `pay_order` VALUES (174, 'PAY20260726000016', '202607260000109253', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-26 22:59:55', NULL, NULL, '4200003205202607263432636709', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607260000109253', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-26 22:59:45', '2026-07-26 23:00:05', 2, 3, '2026-07-26 23:00:05', 1);
INSERT INTO `pay_order` VALUES (175, 'PAY20260727000001', '202607270000107213', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-27 18:37:43', NULL, NULL, '4500000249202607275847092371', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607270000107213', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-27 18:37:28', '2026-07-27 18:37:53', 2, 3, '2026-07-27 18:37:54', 1);
INSERT INTO `pay_order` VALUES (176, 'PAY20260727000002', '202607270000105137', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-27 18:50:16', NULL, NULL, '4200003131202607276029745232', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607270000105137', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-27 18:50:05', '2026-07-27 18:50:26', 2, 3, '2026-07-27 18:50:26', 1);
INSERT INTO `pay_order` VALUES (177, 'PAY20260727000003', '202607270000105901', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-27 18:54:03', NULL, NULL, '4500000272202607277807395844', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607270000105901', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-27 18:53:43', '2026-07-27 18:54:22', 2, 3, '2026-07-27 18:54:22', 1);
INSERT INTO `pay_order` VALUES (178, 'PAY20260727000004', '202607270000103357', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-27 19:03:40', NULL, NULL, '4200003130202607271860175230', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607270000103357', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-27 19:03:29', '2026-07-27 19:03:51', 2, 3, '2026-07-27 19:03:51', 1);
INSERT INTO `pay_order` VALUES (179, 'PAY20260727000005', '202607270000100432', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-27 19:16:43', NULL, NULL, '4200003179202607279461251337', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607270000100432', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-27 19:16:36', '2026-07-27 19:16:54', 2, 3, '2026-07-27 19:16:54', 1);
INSERT INTO `pay_order` VALUES (180, 'PAY20260727000006', '202607270000107794', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-27 19:18:11', NULL, NULL, '4200003183202607274998460192', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607270000107794', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-27 19:17:47', '2026-07-27 19:18:21', 2, 3, '2026-07-27 19:18:21', 1);
INSERT INTO `pay_order` VALUES (181, 'PAY20260727000007', '202607270000108176', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-07-27 19:20:58', NULL, NULL, '4200003130202607277360990424', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202607270000108176', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-07-27 19:20:50', '2026-07-27 19:21:08', 2, 3, '2026-07-27 19:21:09', 1);
INSERT INTO `pay_order` VALUES (182, 'PAY20260822000001', '202608220000105002', 'ORDER_PAY', 10, 10.00, 0, 'WECHAT', 'JSAPI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202608220000105002', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-08-22 11:16:31', '2026-08-22 11:16:31', 0, 3, NULL, 1);
INSERT INTO `pay_order` VALUES (183, 'PAY20260822000002', '202608220000101620', 'ORDER_PAY', 10, 10.00, 20, 'WECHAT', 'JSAPI', '2026-08-22 13:12:44', NULL, NULL, '4500000359202608227936970266', NULL, NULL, NULL, NULL, NULL, '商品购买', '订单号：202608220000101620', 'CNY', NULL, NULL, 0, 0, NULL, NULL, 0, '', '', '2026-08-22 13:12:33', '2026-08-22 13:12:59', 2, 3, '2026-08-22 13:12:59', 1);

-- ----------------------------
-- Table structure for pay_reconciliation
-- ----------------------------
DROP TABLE IF EXISTS `pay_reconciliation`;
CREATE TABLE `pay_reconciliation`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `reconciliation_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '对账单号',
  `channel_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '渠道编码',
  `bill_date` date NOT NULL COMMENT '对账日期',
  `bill_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '账单类型：PAYMENT-支付 REFUND-退款 ALL-全部',
  `total_count` int NULL DEFAULT 0 COMMENT '总笔数',
  `total_amount` decimal(15, 2) NULL DEFAULT 0.00 COMMENT '总金额',
  `success_count` int NULL DEFAULT 0 COMMENT '成功笔数',
  `success_amount` decimal(15, 2) NULL DEFAULT 0.00 COMMENT '成功金额',
  `failure_count` int NULL DEFAULT 0 COMMENT '失败笔数',
  `failure_amount` decimal(15, 2) NULL DEFAULT 0.00 COMMENT '失败金额',
  `difference_count` int NULL DEFAULT 0 COMMENT '差异笔数',
  `reconcile_status` tinyint NOT NULL DEFAULT 0 COMMENT '对账状态：0-未对账 1-对账中 2-对账完成 3-对账异常',
  `download_status` tinyint NULL DEFAULT 0 COMMENT '下载状态：0-未下载 1-下载中 2-下载完成 3-下载失败',
  `download_time` datetime NULL DEFAULT NULL COMMENT '下载时间',
  `reconcile_time` datetime NULL DEFAULT NULL COMMENT '对账时间',
  `bill_file_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '账单文件URL',
  `error_message` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '错误信息',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建人',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新人',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_bill_date_channel`(`bill_date` ASC, `channel_code` ASC, `bill_type` ASC) USING BTREE COMMENT '对账日期 和 渠道编码 和 账单类型唯一',
  INDEX `idx_reconcile_status`(`reconcile_status` ASC) USING BTREE COMMENT '对账状态索引',
  INDEX `idx_bill_date`(`bill_date` ASC) USING BTREE COMMENT '对账日期索引',
  INDEX `idx_tenant`(`tenant_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '支付对账表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_reconciliation
-- ----------------------------

-- ----------------------------
-- Table structure for pay_reconciliation_detail
-- ----------------------------
DROP TABLE IF EXISTS `pay_reconciliation_detail`;
CREATE TABLE `pay_reconciliation_detail`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `reconciliation_id` bigint NOT NULL COMMENT '对账单ID',
  `channel_code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '渠道编码',
  `bill_date` date NOT NULL COMMENT '对账日期',
  `third_transaction_no` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '第三方交易流水号',
  `third_order_no` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '第三方订单号',
  `payment_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '系统支付单号',
  `order_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '业务订单号',
  `trade_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '交易类型：PAYMENT-支付 REFUND-退款',
  `trade_time` datetime NOT NULL COMMENT '交易时间',
  `trade_amount` decimal(15, 2) NOT NULL DEFAULT 0.00 COMMENT '交易金额',
  `trade_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '交易状态：SUCCESS-成功 FAIL-失败 PROCESSING-处理中',
  `reconcile_status` tinyint NOT NULL DEFAULT 0 COMMENT '对账状态：0-未对账 1-成功 2-失败 3-系统多 4-渠道多',
  `difference_reason` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '差异原因',
  `reconcile_result` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '对账结果：MATCH-匹配 SYS_MORE-系统多 CHANNEL_MORE-渠道多',
  `reconcile_time` datetime NULL DEFAULT NULL COMMENT '对账时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_channel_transaction`(`channel_code` ASC, `third_transaction_no` ASC, `bill_date` ASC) USING BTREE COMMENT '渠道编码 和 第三方交易流水号 和 对账日期唯一',
  INDEX `idx_reconciliation_id`(`reconciliation_id` ASC) USING BTREE COMMENT '对账单ID索引',
  INDEX `idx_payment_no`(`payment_no` ASC) USING BTREE COMMENT '系统支付单号索引',
  INDEX `idx_order_no`(`order_no` ASC) USING BTREE COMMENT '业务订单号索引',
  INDEX `idx_trade_time`(`trade_time` ASC) USING BTREE COMMENT '交易时间索引',
  INDEX `idx_reconcile_status`(`reconcile_status` ASC) USING BTREE COMMENT '对账状态索引',
  INDEX `idx_bill_date`(`bill_date` ASC) USING BTREE COMMENT '对账日期索引',
  INDEX `idx_tenant`(`tenant_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '对账明细表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_reconciliation_detail
-- ----------------------------

-- ----------------------------
-- Table structure for pay_refund_record
-- ----------------------------
DROP TABLE IF EXISTS `pay_refund_record`;
CREATE TABLE `pay_refund_record`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `refund_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '退款单号，格式：RFyyyyMMddHHmmss+6位随机',
  `payment_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '原支付单号',
  `order_no` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '业务订单号',
  `biz_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '业务类型：REFUND-退款 ORDER-订单退款',
  `refund_amount` decimal(15, 2) NOT NULL DEFAULT 0.00 COMMENT '退款金额',
  `refund_status` tinyint NOT NULL DEFAULT 0 COMMENT '退款状态：0-待退款 1-退款中 2-退款成功 3-退款失败 4-已关闭',
  `refund_channel` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '退款渠道：ALIPAY-支付宝 WECHAT-微信 UNIONPAY-银联 BALANCE-余额',
  `refund_reason` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '退款原因',
  `apply_time` datetime NOT NULL COMMENT '申请时间',
  `refund_time` datetime NULL DEFAULT NULL COMMENT '退款完成时间',
  `third_refund_no` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '第三方退款单号',
  `third_transaction_no` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '第三方退款流水号',
  `currency` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'CNY' COMMENT '币种',
  `error_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '错误代码',
  `error_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '错误信息',
  `notify_status` tinyint NULL DEFAULT 0 COMMENT '通知状态：0-未通知 1-通知中 2-通知成功 3-通知失败',
  `notify_count` int NULL DEFAULT 0 COMMENT '通知次数',
  `last_notify_time` datetime NULL DEFAULT NULL COMMENT '最后通知时间',
  `next_notify_time` datetime NULL DEFAULT NULL COMMENT '下次通知时间',
  `callback_data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '回调数据',
  `callback_time` datetime NULL DEFAULT NULL COMMENT '回调时间',
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建人',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新人',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_refund_no`(`refund_no` ASC) USING BTREE COMMENT '退款单号唯一',
  UNIQUE INDEX `uk_payment_refund`(`payment_no` ASC, `refund_channel` ASC) USING BTREE COMMENT '防止同一支付单重复退款',
  INDEX `idx_order_no`(`order_no` ASC) USING BTREE COMMENT '业务订单号索引',
  INDEX `idx_payment_no`(`payment_no` ASC) USING BTREE COMMENT '原支付单号索引',
  INDEX `idx_refund_status`(`refund_status` ASC) USING BTREE COMMENT '退款状态索引',
  INDEX `idx_create_time`(`create_time` ASC) USING BTREE COMMENT '创建时间索引',
  INDEX `idx_refund_time`(`refund_time` ASC) USING BTREE COMMENT '退款完成时间索引',
  INDEX `idx_third_refund_no`(`third_refund_no` ASC) USING BTREE COMMENT '第三方退款流水号索引',
  INDEX `idx_tenant`(`tenant_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '退款记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_refund_record
-- ----------------------------

-- ----------------------------
-- Table structure for undo_log
-- ----------------------------
DROP TABLE IF EXISTS `undo_log`;
CREATE TABLE `undo_log`  (
  `branch_id` bigint NOT NULL COMMENT 'branch transaction id',
  `xid` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'global transaction id',
  `context` varchar(128) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT 'undo_log context,such as serialization',
  `rollback_info` longblob NOT NULL COMMENT 'rollback info',
  `log_status` int NOT NULL COMMENT '0:normal status,1:defense status',
  `log_created` datetime(6) NOT NULL COMMENT 'create datetime',
  `log_modified` datetime(6) NOT NULL COMMENT 'modify datetime',
  UNIQUE INDEX `ux_undo_log`(`xid` ASC, `branch_id` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '回滚日志表 AT transaction mode undo table' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of undo_log
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
