/*
 Navicat Premium Dump SQL

 Source Server         : 云98
 Source Server Type    : MySQL
 Source Server Version : 80029 (8.0.29)
 Source Host           : 139.224.209.98:3309
 Source Schema         : aioveu_ums

 Target Server Type    : MySQL
 Target Server Version : 80029 (8.0.29)
 File Encoding         : 65001

 Date: 21/12/2026 18:15:37
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for ums_member
-- ----------------------------
DROP TABLE IF EXISTS `ums_member`;
CREATE TABLE `ums_member` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '会员ID',
  `nick_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '昵称',
  `mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '手机号',
  `avatar_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '头像URL',
  `gender` tinyint(1) DEFAULT NULL COMMENT '性别(0=未知,1=男,2=女)',
  `birthday` date DEFAULT NULL COMMENT '生日',
  `point` int DEFAULT '0' COMMENT '会员积分',
  `balance` bigint DEFAULT '1000000000' COMMENT '账户余额(单位:分)',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态(0=禁用,1=正常)',
  `deleted` tinyint(1) DEFAULT '0' COMMENT '删除标志(0=未删除,1=已删除)',
  `open_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '微信openId',
  `session_key` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '微信会话密钥',
  `country` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '国家',
  `province` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '省份',
  `city` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '城市',
  `language` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '语言',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_mobile` (`mobile`) USING BTREE COMMENT '手机号唯一索引',
  UNIQUE KEY `uk_openid` (`open_id`) USING BTREE COMMENT 'OpenID唯一索引',
  KEY `idx_status_deleted` (`status`,`deleted`) USING BTREE COMMENT '状态删除联合索引',
  KEY `idx_create_time` (`create_time`) USING BTREE COMMENT '创建时间索引',
  KEY `idx_tenant` (`tenant_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='会员表';

-- ----------------------------
-- Records of ums_member
-- ----------------------------
BEGIN;
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (1, '可我不敌可爱', '13061656192', 'https://minio.aioveu.com/aioveu/20251128/9dc40c944d044c8d8ae37b14a35b8b83.png', 1, '2026-01-12', 0, 1000000000, 1, 0, '', NULL, NULL, NULL, NULL, NULL, '2026-01-12 16:04:01', '2026-01-12 16:04:01', 1);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (3, '美人', '13061656191', 'https://minio.aioveu.com/aioveu/20251128/9dc40c944d044c8d8ae37b14a35b8b83.png', 1, NULL, 0, 1000000000, 1, 0, NULL, NULL, NULL, NULL, NULL, NULL, '2026-01-12 16:04:24', '2026-01-12 16:04:24', 1);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (4, '大哈', '13061656197', 'https://minio.aioveu.com/aioveu/20251128/9dc40c944d044c8d8ae37b14a35b8b83.png', NULL, NULL, 0, 1000000000, 1, 0, NULL, NULL, NULL, NULL, NULL, NULL, '2026-01-12 16:05:00', '2026-01-12 16:05:00', 1);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (5, '可我不敌可爱', '13061656199', 'https://minio.aioveu.com/aioveu/20251128/9dc40c944d044c8d8ae37b14a35b8b83.png', NULL, NULL, 0, 1000000000, 1, 0, 'ojToH7IdQ8Uccvc1OXt6M33rGdE4', NULL, NULL, NULL, NULL, NULL, '2026-01-14 15:43:03', '2026-01-14 15:43:03', 1);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (6, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'o0b5v3fcRQ-wYgsIPkdZy7TbMFp0', NULL, NULL, NULL, NULL, NULL, '2026-03-08 11:55:57', '2026-03-08 11:55:57', 1);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (10, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap313yh3RNI_Dh6EnaOKOFQEKg', NULL, NULL, NULL, NULL, NULL, '2026-04-07 22:12:50', '2026-04-07 22:12:50', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (11, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap311weNvLS4snwswtC2CWAtb4', NULL, NULL, NULL, NULL, NULL, '2026-12-14 08:50:32', '2026-12-14 08:50:32', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (12, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap312Wt58Ca-ZBj6QU6AqtTmoc', NULL, NULL, NULL, NULL, NULL, '2026-12-14 08:50:47', '2026-12-14 08:50:47', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (13, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap319Fi5d1Kb9n6TxVNl7YdRFY', NULL, NULL, NULL, NULL, NULL, '2026-12-14 08:50:54', '2026-12-14 08:50:54', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (14, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap3139He_JulisSu-Zl1rvp78s', NULL, NULL, NULL, NULL, NULL, '2026-12-14 08:50:54', '2026-12-14 08:50:54', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (15, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap31_MLFglSZgRvOsJnioM9ZxI', NULL, NULL, NULL, NULL, NULL, '2026-12-14 11:38:48', '2026-12-14 11:38:48', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (16, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap310JCfAPGO7-TFzJnNauJVY4', NULL, NULL, NULL, NULL, NULL, '2026-12-14 11:43:43', '2026-12-14 11:43:43', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (17, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap3137XM3imKn8EaSmZsS4zB_A', NULL, NULL, NULL, NULL, NULL, '2026-12-14 13:11:46', '2026-12-14 13:11:46', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (18, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap3135NfWW3hherSCuizXL9tz4', NULL, NULL, NULL, NULL, NULL, '2026-12-14 13:11:55', '2026-12-14 13:11:55', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (19, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap31-25O0fBLhGWJfXSXXuW_Jw', NULL, NULL, NULL, NULL, NULL, '2026-12-14 13:16:22', '2026-12-14 13:16:22', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (20, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap318aHmSM2BMxhWeplEOPHGs4', NULL, NULL, NULL, NULL, NULL, '2026-12-14 13:43:27', '2026-12-14 13:43:27', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (21, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap311Sb3XnqgKorIxAAITfVxWo', NULL, NULL, NULL, NULL, NULL, '2026-12-14 13:55:27', '2026-12-14 13:55:27', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (22, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap313McS9zZ7d5muWRVdIHOzaU', NULL, NULL, NULL, NULL, NULL, '2026-12-14 14:17:45', '2026-12-14 14:17:45', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (23, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap3109qD-bWM0z4u9BPIPCCl6A', NULL, NULL, NULL, NULL, NULL, '2026-12-14 14:18:06', '2026-12-14 14:18:06', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (24, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap312JhJSUHnA2hMumStn_qiqo', NULL, NULL, NULL, NULL, NULL, '2026-12-14 14:30:02', '2026-12-14 14:30:02', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (25, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap318KiXN9SBc3vxoVWSmkoTbo', NULL, NULL, NULL, NULL, NULL, '2026-12-14 14:42:59', '2026-12-14 14:42:59', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (26, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap31wIIwENDf-zfme-agOv9sMw', NULL, NULL, NULL, NULL, NULL, '2026-12-14 14:43:57', '2026-12-14 14:43:57', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (27, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap31xCGGuidUZOJMxpJ_F7A6VQ', NULL, NULL, NULL, NULL, NULL, '2026-12-14 14:44:17', '2026-12-14 14:44:17', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (28, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap31wueBlTjB3Tvbo_w4Epa52k', NULL, NULL, NULL, NULL, NULL, '2026-12-14 14:44:30', '2026-12-14 14:44:30', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (29, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap312D7M_tPKox6yPEU9GPuYZM', NULL, NULL, NULL, NULL, NULL, '2026-12-14 14:59:04', '2026-12-14 14:59:04', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (30, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap310-zBjSu390B4H5_ssWSIsM', NULL, NULL, NULL, NULL, NULL, '2026-12-14 15:24:41', '2026-12-14 15:24:41', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (31, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap31x7qTYbwJv2AG1h52UW9q70', NULL, NULL, NULL, NULL, NULL, '2026-12-14 15:50:27', '2026-12-14 15:50:27', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (32, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap317cQOC5OLuUNTdbxjk7D9a4', NULL, NULL, NULL, NULL, NULL, '2026-12-14 16:24:59', '2026-12-14 16:24:59', 3);
INSERT INTO `ums_member` (`id`, `nick_name`, `mobile`, `avatar_url`, `gender`, `birthday`, `point`, `balance`, `status`, `deleted`, `open_id`, `session_key`, `country`, `province`, `city`, `language`, `create_time`, `update_time`, `tenant_id`) VALUES (33, '新注册微信用户', NULL, 'https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png', NULL, NULL, 0, 1000000000, 1, 0, 'onap317GezIbKaHZOWOKv21bn0Bc', NULL, NULL, NULL, NULL, NULL, '2026-12-17 18:29:11', '2026-12-17 18:29:11', 3);
COMMIT;

-- ----------------------------
-- Table structure for ums_member_address
-- ----------------------------
DROP TABLE IF EXISTS `ums_member_address`;
CREATE TABLE `ums_member_address` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '地址ID',
  `member_id` bigint DEFAULT NULL COMMENT '会员ID',
  `consignee_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '收货人姓名',
  `consignee_mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '收货人联系方式',
  `country` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '国家',
  `province` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '省份',
  `city` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '城市',
  `district` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '区/县',
  `street` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '街道',
  `detail_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '详细地址',
  `postal_code` char(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '邮政编码',
  `defaulted` tinyint(1) DEFAULT '0' COMMENT '是否默认地址(0=否,1=是)',
  `address_tag` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '地址标签(家,公司,学校等)',
  `longitude` decimal(10,7) DEFAULT NULL COMMENT '经度',
  `latitude` decimal(10,7) DEFAULT NULL COMMENT '纬度',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态(0=已删除,1=正常)',
  `create_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_member_id` (`member_id`) USING BTREE COMMENT '会员ID索引',
  KEY `idx_is_default` (`defaulted`) USING BTREE COMMENT '默认地址索引',
  KEY `idx_province_city` (`province`,`city`) USING BTREE COMMENT '省市区联合索引',
  KEY `idx_tenant` (`tenant_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='会员收货地址表';

-- ----------------------------
-- Records of ums_member_address
-- ----------------------------
BEGIN;
INSERT INTO `ums_member_address` (`id`, `member_id`, `consignee_name`, `consignee_mobile`, `country`, `province`, `city`, `district`, `street`, `detail_address`, `postal_code`, `defaulted`, `address_tag`, `longitude`, `latitude`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (1, 5, '苏轼', '13061656199', NULL, '河南', '郑州', '二七', NULL, '银基大厦', NULL, 0, NULL, NULL, NULL, 1, '2026-01-19 20:59:56', '2026-03-13 19:05:32', 1);
INSERT INTO `ums_member_address` (`id`, `member_id`, `consignee_name`, `consignee_mobile`, `country`, `province`, `city`, `district`, `street`, `detail_address`, `postal_code`, `defaulted`, `address_tag`, `longitude`, `latitude`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (2, 5, '李白11', '13061656199', '', '天津市', '天津市', '和平区', NULL, '银基大厦', '', 0, '', NULL, NULL, 1, '2026-01-19 21:00:13', '2026-03-13 19:05:32', 1);
INSERT INTO `ums_member_address` (`id`, `member_id`, `consignee_name`, `consignee_mobile`, `country`, `province`, `city`, `district`, `street`, `detail_address`, `postal_code`, `defaulted`, `address_tag`, `longitude`, `latitude`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (3, 5, '杜甫', '13061656199', NULL, '山西省', '大同市', '新荣区', NULL, '银基大厦', NULL, 0, NULL, NULL, NULL, 1, '2026-01-19 21:00:30', '2026-03-13 19:05:32', 1);
INSERT INTO `ums_member_address` (`id`, `member_id`, `consignee_name`, `consignee_mobile`, `country`, `province`, `city`, `district`, `street`, `detail_address`, `postal_code`, `defaulted`, `address_tag`, `longitude`, `latitude`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (4, 5, '李清照', '13061656199', NULL, '吉林省', '长春市', '朝阳区', NULL, '银基大厦', NULL, 0, NULL, NULL, NULL, 1, '2026-01-19 21:01:03', '2026-03-13 19:05:32', 1);
INSERT INTO `ums_member_address` (`id`, `member_id`, `consignee_name`, `consignee_mobile`, `country`, `province`, `city`, `district`, `street`, `detail_address`, `postal_code`, `defaulted`, `address_tag`, `longitude`, `latitude`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (5, 5, '王安石11', '13061656199', '', '内蒙古自治区', '呼和浩特市', '玉泉区', NULL, '银基大厦', '', 0, '', NULL, NULL, 1, '2026-01-19 21:01:28', '2026-03-13 19:05:32', 1);
INSERT INTO `ums_member_address` (`id`, `member_id`, `consignee_name`, `consignee_mobile`, `country`, `province`, `city`, `district`, `street`, `detail_address`, `postal_code`, `defaulted`, `address_tag`, `longitude`, `latitude`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (6, 5, '苏轼', '13061656199', NULL, '河南省', '郑州市', '二七区', NULL, '银基大厦', NULL, 0, NULL, NULL, NULL, 1, '2026-02-04 18:25:51', '2026-03-13 19:05:32', 1);
INSERT INTO `ums_member_address` (`id`, `member_id`, `consignee_name`, `consignee_mobile`, `country`, `province`, `city`, `district`, `street`, `detail_address`, `postal_code`, `defaulted`, `address_tag`, `longitude`, `latitude`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (7, 5, '苏轼', '13061656199', NULL, '河南省', '郑州市', '二七区', NULL, '银基大厦', NULL, 0, NULL, NULL, NULL, 1, '2026-02-04 18:25:51', '2026-03-13 19:05:32', 1);
INSERT INTO `ums_member_address` (`id`, `member_id`, `consignee_name`, `consignee_mobile`, `country`, `province`, `city`, `district`, `street`, `detail_address`, `postal_code`, `defaulted`, `address_tag`, `longitude`, `latitude`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (8, 5, '苏轼', '13061656199', NULL, '河南省', '郑州市', '二七区', NULL, '银基大厦', NULL, 0, NULL, NULL, NULL, 1, '2026-02-04 18:25:51', '2026-03-13 19:05:32', 1);
INSERT INTO `ums_member_address` (`id`, `member_id`, `consignee_name`, `consignee_mobile`, `country`, `province`, `city`, `district`, `street`, `detail_address`, `postal_code`, `defaulted`, `address_tag`, `longitude`, `latitude`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (9, 5, '苏轼', '13061656199', NULL, '河南省', '郑州市', '二七区', NULL, '银基大厦', NULL, 0, NULL, NULL, NULL, 1, '2026-02-04 18:25:52', '2026-03-13 19:05:32', 1);
INSERT INTO `ums_member_address` (`id`, `member_id`, `consignee_name`, `consignee_mobile`, `country`, `province`, `city`, `district`, `street`, `detail_address`, `postal_code`, `defaulted`, `address_tag`, `longitude`, `latitude`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (10, 5, '苏轼', '13061656199', NULL, '河南省', '郑州市', '二七区', NULL, '银基大厦', NULL, 0, NULL, NULL, NULL, 1, '2026-02-04 18:25:52', '2026-03-13 19:05:32', 1);
INSERT INTO `ums_member_address` (`id`, `member_id`, `consignee_name`, `consignee_mobile`, `country`, `province`, `city`, `district`, `street`, `detail_address`, `postal_code`, `defaulted`, `address_tag`, `longitude`, `latitude`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (11, 5, '苏轼', '13061656199', NULL, '河南省', '郑州市', '二七区', NULL, '银基大厦', NULL, 0, NULL, NULL, NULL, 1, '2026-02-04 18:25:52', '2026-03-13 19:05:32', 1);
INSERT INTO `ums_member_address` (`id`, `member_id`, `consignee_name`, `consignee_mobile`, `country`, `province`, `city`, `district`, `street`, `detail_address`, `postal_code`, `defaulted`, `address_tag`, `longitude`, `latitude`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (13, 5, '苏轼', '13061656199', NULL, '河南省', '郑州市', '二七区', NULL, '银基大厦', NULL, 1, NULL, NULL, NULL, 1, '2026-02-04 18:25:53', '2026-03-13 19:05:32', 1);
INSERT INTO `ums_member_address` (`id`, `member_id`, `consignee_name`, `consignee_mobile`, `country`, `province`, `city`, `district`, `street`, `detail_address`, `postal_code`, `defaulted`, `address_tag`, `longitude`, `latitude`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (17, 6, '苏轼', '13061656199', NULL, '河南省', '郑州市', '二七区', NULL, '银基大厦', NULL, 1, NULL, NULL, NULL, 1, '2026-03-08 18:15:10', '2026-03-13 19:05:32', 1);
INSERT INTO `ums_member_address` (`id`, `member_id`, `consignee_name`, `consignee_mobile`, `country`, `province`, `city`, `district`, `street`, `detail_address`, `postal_code`, `defaulted`, `address_tag`, `longitude`, `latitude`, `status`, `create_time`, `update_time`, `tenant_id`) VALUES (18, 10, '苏轼', '13061656199', NULL, '河南省', '郑州市', '二七区', NULL, '银基大厦', NULL, 0, NULL, NULL, NULL, 1, '2026-05-01 23:19:24', '2026-05-01 23:19:24', 3);
COMMIT;

-- ----------------------------
-- Table structure for undo_log
-- ----------------------------
DROP TABLE IF EXISTS `undo_log`;
CREATE TABLE `undo_log` (
  `branch_id` bigint NOT NULL COMMENT 'branch transaction id',
  `xid` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'global transaction id',
  `context` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'undo_log context,such as serialization',
  `rollback_info` longblob NOT NULL COMMENT 'rollback info',
  `log_status` int NOT NULL COMMENT '0:normal status,1:defense status',
  `log_created` datetime(6) NOT NULL COMMENT 'create datetime',
  `log_modified` datetime(6) NOT NULL COMMENT 'modify datetime',
  UNIQUE KEY `ux_undo_log` (`xid`,`branch_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='AT transaction mode undo table';

-- ----------------------------
-- Records of undo_log
-- ----------------------------
BEGIN;
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
