/*
 Navicat Premium Dump SQL

 Source Server         : 云98
 Source Server Type    : MySQL
 Source Server Version : 80029 (8.0.29)
 Source Host           : 139.224.209.98:3309
 Source Schema         : aioveu_tenant

 Target Server Type    : MySQL
 Target Server Version : 80029 (8.0.29)
 File Encoding         : 65001

 Date: 21/12/2026 18:15:15
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `table_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '表名',
  `module_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '模块名',
  `package_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '包名',
  `business_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '业务名',
  `entity_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '实体类名',
  `author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '作者',
  `parent_menu_id` bigint DEFAULT NULL COMMENT '上级菜单ID，对应sys_menu的id ',
  `remove_table_prefix` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '要移除的表前缀，如: sys_',
  `page_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '页面类型(classic|curd)',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_tablename` (`table_name`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='代码生成配置表';

-- ----------------------------
-- Records of gen_table
-- ----------------------------
BEGIN;
INSERT INTO `gen_table` (`id`, `table_name`, `module_name`, `package_name`, `business_name`, `entity_name`, `author`, `parent_menu_id`, `remove_table_prefix`, `page_type`, `create_time`, `update_time`, `is_deleted`) VALUES (1, 'oauth2_authorization', 'aioveuMallAuthOauth2Authorization', 'com.aioveu', 'OAuth2授权信息，存储所有的授权记录、令牌和状态信息', 'Oauth2Authorization', '可我不敌可爱', NULL, NULL, 'curd', '2026-03-22 13:47:51', '2026-03-22 13:47:51', 0);
INSERT INTO `gen_table` (`id`, `table_name`, `module_name`, `package_name`, `business_name`, `entity_name`, `author`, `parent_menu_id`, `remove_table_prefix`, `page_type`, `create_time`, `update_time`, `is_deleted`) VALUES (2, 'oauth2_authorization_consent', 'aioveuMallAuthOauth2AuthorizationConsent', 'com.aioveu', 'OAuth2授权同意，记录用户对每个客户端的授权同意情况', 'Oauth2AuthorizationConsent', '可我不敌可爱', NULL, NULL, 'curd', '2026-03-22 13:49:08', '2026-03-22 13:49:08', 0);
INSERT INTO `gen_table` (`id`, `table_name`, `module_name`, `package_name`, `business_name`, `entity_name`, `author`, `parent_menu_id`, `remove_table_prefix`, `page_type`, `create_time`, `update_time`, `is_deleted`) VALUES (3, 'oauth2_registered_client', 'aioveuMallAuthOauth2RegisteredClient', 'com.aioveu', 'OAuth2注册客户端，存储所有已注册的客户端应用信息', 'Oauth2RegisteredClient', '可我不敌可爱', NULL, NULL, 'curd', '2026-03-22 13:51:15', '2026-03-22 13:51:15', 0);
COMMIT;

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `table_id` bigint NOT NULL COMMENT '关联的表配置ID',
  `column_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `column_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `column_length` int DEFAULT NULL,
  `field_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '字段名称',
  `field_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '字段类型',
  `field_sort` int DEFAULT NULL COMMENT '字段排序',
  `field_comment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '字段描述',
  `max_length` int DEFAULT NULL,
  `is_required` tinyint(1) DEFAULT NULL COMMENT '是否必填',
  `is_show_in_list` tinyint(1) DEFAULT '0' COMMENT '是否在列表显示',
  `is_show_in_form` tinyint(1) DEFAULT '0' COMMENT '是否在表单显示',
  `is_show_in_query` tinyint(1) DEFAULT '0' COMMENT '是否在查询条件显示',
  `query_type` tinyint DEFAULT NULL COMMENT '查询方式',
  `form_type` tinyint DEFAULT NULL COMMENT '表单类型',
  `dict_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '字典类型',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_table_id` (`table_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='代码生成字段配置表';

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------
BEGIN;
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (1, 1, 'id', 'varchar', NULL, 'id', 'String', 1, '授权记录的唯一标识符，通常是UUID', 100, 0, 1, 1, 1, 11, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (2, 1, 'registered_client_id', 'varchar', NULL, 'registeredClientId', 'String', 2, '关联的注册客户端ID，指向oauth2_registered_client表', 100, 1, 1, 1, 1, 11, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (3, 1, 'principal_name', 'varchar', NULL, 'principalName', 'String', 3, '用户主体名称，通常是用户名或用户标识', 200, 1, 1, 1, 1, 11, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (4, 1, 'authorization_grant_type', 'varchar', NULL, 'authorizationGrantType', 'String', 4, '授权类型，如authorization_code、password、client_credentials、refresh_token等', 100, 1, 1, 1, 1, 11, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (5, 1, 'authorized_scopes', 'varchar', NULL, 'authorizedScopes', 'String', 5, '授权的范围列表，以空格分隔的scope字符串', 1000, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (6, 1, 'attributes', 'blob', NULL, 'attributes', 'byte[]', 6, '扩展属性，存储认证过程中的额外信息，序列化为JSON格式', 65535, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (7, 1, 'state', 'varchar', NULL, 'state', 'String', 7, 'OAuth2授权码流程中的state参数，用于防止CSRF攻击', 500, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (8, 1, 'authorization_code_value', 'blob', NULL, 'authorizationCodeValue', 'byte[]', 8, '授权码的值，加密存储', 65535, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (9, 1, 'authorization_code_issued_at', 'timestamp', NULL, 'authorizationCodeIssuedAt', 'LocalDateTime', 9, '授权码颁发时间', NULL, 0, 1, 1, 0, 1, 9, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (10, 1, 'authorization_code_expires_at', 'timestamp', NULL, 'authorizationCodeExpiresAt', 'LocalDateTime', 10, '授权码过期时间（通常很短，如5分钟）', NULL, 0, 1, 1, 0, 1, 9, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (11, 1, 'authorization_code_metadata', 'blob', NULL, 'authorizationCodeMetadata', 'byte[]', 11, '授权码的元数据', 65535, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (12, 1, 'access_token_value', 'blob', NULL, 'accessTokenValue', 'byte[]', 12, '访问令牌的值，JWT或opaque token格式', 65535, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (13, 1, 'access_token_issued_at', 'timestamp', NULL, 'accessTokenIssuedAt', 'LocalDateTime', 13, '访问令牌颁发时间', NULL, 0, 1, 1, 0, 1, 9, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (14, 1, 'access_token_expires_at', 'timestamp', NULL, 'accessTokenExpiresAt', 'LocalDateTime', 14, '访问令牌过期时间', NULL, 0, 1, 1, 0, 1, 9, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (15, 1, 'access_token_metadata', 'blob', NULL, 'accessTokenMetadata', 'byte[]', 15, '访问令牌的元数据', 65535, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (16, 1, 'access_token_type', 'varchar', NULL, 'accessTokenType', 'String', 16, '访问令牌类型，通常是Bearer', 100, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (17, 1, 'access_token_scopes', 'varchar', NULL, 'accessTokenScopes', 'String', 17, '访问令牌关联的scope', 1000, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (18, 1, 'oidc_id_token_value', 'blob', NULL, 'oidcIdTokenValue', 'byte[]', 18, 'OpenID Connect ID令牌的值', 65535, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (19, 1, 'oidc_id_token_issued_at', 'timestamp', NULL, 'oidcIdTokenIssuedAt', 'LocalDateTime', 19, 'ID令牌颁发时间', NULL, 0, 1, 1, 0, 1, 9, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (20, 1, 'oidc_id_token_expires_at', 'timestamp', NULL, 'oidcIdTokenExpiresAt', 'LocalDateTime', 20, 'ID令牌过期时间', NULL, 0, 1, 1, 0, 1, 9, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (21, 1, 'oidc_id_token_metadata', 'blob', NULL, 'oidcIdTokenMetadata', 'byte[]', 21, 'ID令牌的元数据', 65535, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (22, 1, 'refresh_token_value', 'blob', NULL, 'refreshTokenValue', 'byte[]', 22, '刷新令牌的值', 65535, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (23, 1, 'refresh_token_issued_at', 'timestamp', NULL, 'refreshTokenIssuedAt', 'LocalDateTime', 23, '刷新令牌颁发时间', NULL, 0, 1, 1, 0, 1, 9, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (24, 1, 'refresh_token_expires_at', 'timestamp', NULL, 'refreshTokenExpiresAt', 'LocalDateTime', 24, '刷新令牌过期时间（通常较长，如30天）', NULL, 0, 1, 1, 0, 1, 9, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (25, 1, 'refresh_token_metadata', 'blob', NULL, 'refreshTokenMetadata', 'byte[]', 25, '刷新令牌的元数据', 65535, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (26, 1, 'user_code_value', 'blob', NULL, 'userCodeValue', 'byte[]', 26, '设备授权流程中的用户码', 65535, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (27, 1, 'user_code_issued_at', 'timestamp', NULL, 'userCodeIssuedAt', 'LocalDateTime', 27, '用户码颁发时间', NULL, 0, 1, 1, 0, 1, 9, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (28, 1, 'user_code_expires_at', 'timestamp', NULL, 'userCodeExpiresAt', 'LocalDateTime', 28, '用户码过期时间', NULL, 0, 1, 1, 0, 1, 9, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (29, 1, 'user_code_metadata', 'blob', NULL, 'userCodeMetadata', 'byte[]', 29, '用户码的元数据', 65535, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (30, 1, 'device_code_value', 'blob', NULL, 'deviceCodeValue', 'byte[]', 30, '设备授权流程中的设备码', 65535, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (31, 1, 'device_code_issued_at', 'timestamp', NULL, 'deviceCodeIssuedAt', 'LocalDateTime', 31, '设备码颁发时间', NULL, 0, 1, 1, 0, 1, 9, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (32, 1, 'device_code_expires_at', 'timestamp', NULL, 'deviceCodeExpiresAt', 'LocalDateTime', 32, '设备码过期时间', NULL, 0, 1, 1, 0, 1, 9, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (33, 1, 'device_code_metadata', 'blob', NULL, 'deviceCodeMetadata', 'byte[]', 33, '设备码的元数据', 65535, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:47:52', '2026-03-22 13:47:52');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (34, 2, 'registered_client_id', 'varchar', NULL, 'registeredClientId', 'String', 1, '注册客户端ID，指向oauth2_registered_client表', 100, 0, 1, 1, 1, 11, 1, NULL, '2026-03-22 13:49:09', '2026-03-22 13:49:09');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (35, 2, 'principal_name', 'varchar', NULL, 'principalName', 'String', 2, '用户主体名称，用户的唯一标识', 200, 1, 1, 1, 1, 11, 1, NULL, '2026-03-22 13:49:09', '2026-03-22 13:49:09');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (36, 2, 'authorities', 'varchar', NULL, 'authorities', 'String', 3, '用户对该客户端已同意的权限列表，JSON格式存储', 1000, 1, 1, 1, 1, 11, 1, NULL, '2026-03-22 13:49:09', '2026-03-22 13:49:09');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (37, 3, 'id', 'varchar', NULL, 'id', 'String', 1, '客户端记录的唯一标识符，通常是UUID', 100, 0, 1, 1, 1, 11, 1, NULL, '2026-03-22 13:51:15', '2026-03-22 13:51:15');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (38, 3, 'client_id', 'varchar', NULL, 'clientId', 'String', 2, '客户端标识符，OAuth2请求中使用的client_id', 100, 1, 1, 1, 1, 11, 1, NULL, '2026-03-22 13:51:15', '2026-03-22 13:51:15');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (39, 3, 'client_id_issued_at', 'timestamp', NULL, 'clientIdIssuedAt', 'LocalDateTime', 3, '客户端ID的创建时间', NULL, 1, 1, 1, 1, 11, 9, NULL, '2026-03-22 13:51:15', '2026-03-22 13:51:15');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (40, 3, 'client_secret', 'varchar', NULL, 'clientSecret', 'String', 4, '客户端密钥，已加密存储。公共客户端可为NULL', 200, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:51:15', '2026-03-22 13:51:15');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (41, 3, 'client_secret_expires_at', 'timestamp', NULL, 'clientSecretExpiresAt', 'LocalDateTime', 5, '客户端密钥的过期时间，NULL表示永不过期', NULL, 0, 1, 1, 0, 1, 9, NULL, '2026-03-22 13:51:15', '2026-03-22 13:51:15');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (42, 3, 'client_name', 'varchar', NULL, 'clientName', 'String', 6, '客户端显示名称，用于用户界面显示', 200, 1, 1, 1, 1, 11, 1, NULL, '2026-03-22 13:51:15', '2026-03-22 13:51:15');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (43, 3, 'client_authentication_methods', 'varchar', NULL, 'clientAuthenticationMethods', 'String', 7, '支持的客户端认证方法，JSON格式数组。如[\"client_secret_basic\",\"client_secret_post\"]', 1000, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:51:15', '2026-03-22 13:51:15');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (44, 3, 'authorization_grant_types', 'varchar', NULL, 'authorizationGrantTypes', 'String', 8, '支持的授权类型，JSON格式数组。如[\"authorization_code\",\"refresh_token\",\"password\",\"client_credentials\"]', 1000, 0, 1, 1, 1, 11, 1, NULL, '2026-03-22 13:51:15', '2026-03-22 13:51:15');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (45, 3, 'redirect_uris', 'varchar', NULL, 'redirectUris', 'String', 9, '允许的重定向URI列表，JSON格式数组。必须与授权请求中的redirect_uri完全匹配', 1000, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:51:15', '2026-03-22 13:51:15');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (46, 3, 'post_logout_redirect_uris', 'varchar', NULL, 'postLogoutRedirectUris', 'String', 10, '登出后的重定向URI列表，JSON格式数组', 1000, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:51:15', '2026-03-22 13:51:15');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (47, 3, 'scopes', 'varchar', NULL, 'scopes', 'String', 11, '客户端可请求的范围列表，JSON格式数组。如[\"openid\",\"profile\",\"email\"]', 1000, 0, 1, 1, 1, 11, 1, NULL, '2026-03-22 13:51:15', '2026-03-22 13:51:15');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (48, 3, 'client_settings', 'varchar', NULL, 'clientSettings', 'String', 12, '客户端设置，JSON格式。包含requireAuthorizationConsent、requireProofKey等配置', 2000, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:51:15', '2026-03-22 13:51:15');
INSERT INTO `gen_table_column` (`id`, `table_id`, `column_name`, `column_type`, `column_length`, `field_name`, `field_type`, `field_sort`, `field_comment`, `max_length`, `is_required`, `is_show_in_list`, `is_show_in_form`, `is_show_in_query`, `query_type`, `form_type`, `dict_type`, `create_time`, `update_time`) VALUES (49, 3, 'token_settings', 'varchar', NULL, 'tokenSettings', 'String', 13, '令牌设置，JSON格式。包含accessTokenTimeToLive、refreshTokenTimeToLive等配置', 2000, 0, 1, 1, 0, 1, 1, NULL, '2026-03-22 13:51:15', '2026-03-22 13:51:15');
COMMIT;

-- ----------------------------
-- Table structure for manager_menu_category
-- ----------------------------
DROP TABLE IF EXISTS `manager_menu_category`;
CREATE TABLE `manager_menu_category` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `tenant_id` bigint NOT NULL DEFAULT '0' COMMENT '租户ID，0表示平台默认',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类标题',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '分类图标',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '分类描述',
  `sort` int DEFAULT '0' COMMENT '排序序号',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态：0-禁用，1-启用',
  `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'workbench' COMMENT '分类类型：workbench-工作台，sidebar-侧边栏',
  `visible_range` tinyint(1) DEFAULT '0' COMMENT '可见范围：0-所有用户，1-租户管理员，2-普通用户',
  `is_editable` tinyint(1) DEFAULT '1' COMMENT '是否可编辑：0-系统内置，1-可编辑',
  `create_by` bigint DEFAULT NULL COMMENT '创建人ID',
  `update_by` bigint DEFAULT NULL COMMENT '更新人ID',
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0' COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_tenant_sort` (`tenant_id`,`sort`) USING BTREE,
  KEY `idx_type_status` (`type`,`status`) USING BTREE,
  KEY `idx_tenant_visible` (`tenant_id`,`visible_range`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='管理端菜单分类表（多租户）';

-- ----------------------------
-- Records of manager_menu_category
-- ----------------------------
BEGIN;
INSERT INTO `manager_menu_category` (`id`, `tenant_id`, `title`, `icon`, `description`, `sort`, `status`, `type`, `visible_range`, `is_editable`, `create_by`, `update_by`, `is_deleted`, `create_time`, `update_time`) VALUES (1, 0, '商品管理', 'https://cdn.aioveu.com/aioveu/1001/image/20260403/e8cefe95c16149c98fb05600082399c7.png', '', 1, 1, '', 0, 1, NULL, NULL, 0, '2026-04-03 18:16:26', '2026-04-03 21:13:17');
INSERT INTO `manager_menu_category` (`id`, `tenant_id`, `title`, `icon`, `description`, `sort`, `status`, `type`, `visible_range`, `is_editable`, `create_by`, `update_by`, `is_deleted`, `create_time`, `update_time`) VALUES (2, 0, '订单管理', 'https://cdn.aioveu.com/aioveu/1001/image/20260403/6c59d6e8207d409abffd94a40f8e81e7.JPG', '', 2, 1, '', 0, 1, NULL, NULL, 0, '2026-04-03 18:16:46', '2026-04-03 21:13:00');
INSERT INTO `manager_menu_category` (`id`, `tenant_id`, `title`, `icon`, `description`, `sort`, `status`, `type`, `visible_range`, `is_editable`, `create_by`, `update_by`, `is_deleted`, `create_time`, `update_time`) VALUES (3, 0, '营销管理', 'https://cdn.aioveu.com/aioveu/1001/image/20260505/4249c8d7c47f4970873af049235f2520.jpg', '', 3, 1, '', 0, 1, NULL, NULL, 0, '2026-05-05 19:07:15', '2026-05-05 19:07:15');
INSERT INTO `manager_menu_category` (`id`, `tenant_id`, `title`, `icon`, `description`, `sort`, `status`, `type`, `visible_range`, `is_editable`, `create_by`, `update_by`, `is_deleted`, `create_time`, `update_time`) VALUES (4, 0, '会员管理', 'https://cdn.aioveu.com/aioveu/1001/image/20260505/dd5301a0921b414da3c5a3c24bf29807.jpg', '', 4, 1, '', 0, 1, NULL, NULL, 0, '2026-05-05 19:07:32', '2026-05-05 19:07:32');
COMMIT;

-- ----------------------------
-- Table structure for manager_menu_category_item
-- ----------------------------
DROP TABLE IF EXISTS `manager_menu_category_item`;
CREATE TABLE `manager_menu_category_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `tenant_id` bigint DEFAULT '0' COMMENT '租户ID，0表示平台默认',
  `category_id` bigint NOT NULL COMMENT '分类ID',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单标题',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '菜单图标',
  `url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '跳转路径',
  `path_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '路由名称',
  `permission` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '权限标识',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '菜单描述',
  `sort` int DEFAULT '0' COMMENT '排序序号',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态：0-禁用，1-启用',
  `type` tinyint(1) DEFAULT '0' COMMENT '菜单类型：0-页面，1-按钮，2-链接',
  `open_type` tinyint(1) DEFAULT '0' COMMENT '打开方式：0-内部打开，1-新标签页',
  `is_visible` tinyint(1) DEFAULT '1' COMMENT '是否可见',
  `is_system` tinyint(1) DEFAULT '0' COMMENT '是否系统菜单',
  `is_editable` tinyint(1) DEFAULT '1' COMMENT '是否可编辑',
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0' COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `create_by` bigint DEFAULT NULL COMMENT '创建人ID',
  `update_by` bigint DEFAULT NULL COMMENT '更新人ID',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_tenant_category` (`tenant_id`,`category_id`,`sort`) USING BTREE,
  KEY `idx_category_status` (`category_id`,`status`) USING BTREE,
  KEY `idx_tenant_visible_status` (`tenant_id`,`is_visible`,`status`) USING BTREE,
  KEY `idx_permission` (`permission`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='管理系统工作台菜单项表（多租户支持）';

-- ----------------------------
-- Records of manager_menu_category_item
-- ----------------------------
BEGIN;
INSERT INTO `manager_menu_category_item` (`id`, `tenant_id`, `category_id`, `title`, `icon`, `url`, `path_name`, `permission`, `description`, `sort`, `status`, `type`, `open_type`, `is_visible`, `is_system`, `is_editable`, `is_deleted`, `create_time`, `update_time`, `create_by`, `update_by`) VALUES (1, 0, 1, '商品上架', 'https://cdn.aioveu.com/aioveu/1001/image/20260403/a2d19fb2e99d474d89e638a6ec4f97eb.png', '/packageC/pages/aioveuMallPms/Goods/index', '', '', '', 1, 1, 0, 0, 1, 0, 1, 0, '2026-04-03 18:17:01', '2026-04-04 20:28:20', NULL, NULL);
INSERT INTO `manager_menu_category_item` (`id`, `tenant_id`, `category_id`, `title`, `icon`, `url`, `path_name`, `permission`, `description`, `sort`, `status`, `type`, `open_type`, `is_visible`, `is_system`, `is_editable`, `is_deleted`, `create_time`, `update_time`, `create_by`, `update_by`) VALUES (2, 0, 1, '商品分类', 'https://cdn.aioveu.com/aioveu/1001/image/20260420/4d92fd17645f4fa9af12caf69ad597b1.jpg', '/packageC/pages/aioveuMallPms/CategoryTree/index', '', '', '', 2, 1, 0, 0, 1, 0, 1, 0, '2026-04-04 16:17:00', '2026-04-20 18:04:42', NULL, NULL);
INSERT INTO `manager_menu_category_item` (`id`, `tenant_id`, `category_id`, `title`, `icon`, `url`, `path_name`, `permission`, `description`, `sort`, `status`, `type`, `open_type`, `is_visible`, `is_system`, `is_editable`, `is_deleted`, `create_time`, `update_time`, `create_by`, `update_by`) VALUES (3, 0, 2, '订单管理', 'https://cdn.aioveu.com/aioveu/1001/image/20260404/a8a73ba6e5e149f2bb92b541309692d4.png', '/packageD/pages/aioveuMallOms/Order/index', '', '', '', 1, 1, 0, 0, 1, 0, 1, 0, '2026-04-04 16:18:47', '2026-05-05 19:09:12', NULL, NULL);
INSERT INTO `manager_menu_category_item` (`id`, `tenant_id`, `category_id`, `title`, `icon`, `url`, `path_name`, `permission`, `description`, `sort`, `status`, `type`, `open_type`, `is_visible`, `is_system`, `is_editable`, `is_deleted`, `create_time`, `update_time`, `create_by`, `update_by`) VALUES (4, 0, 2, '地址管理', 'https://cdn.aioveu.com/aioveu/1001/image/20260404/ec8be999d9314ba894434188f10b8fed.png', '/app', '', '', '', 2, 1, 0, 0, 1, 0, 1, 0, '2026-04-04 16:19:27', '2026-04-04 16:19:27', NULL, NULL);
INSERT INTO `manager_menu_category_item` (`id`, `tenant_id`, `category_id`, `title`, `icon`, `url`, `path_name`, `permission`, `description`, `sort`, `status`, `type`, `open_type`, `is_visible`, `is_system`, `is_editable`, `is_deleted`, `create_time`, `update_time`, `create_by`, `update_by`) VALUES (5, 0, 3, '滚播栏管理', 'https://cdn.aioveu.com/aioveu/1001/image/20260505/43c6eb53d13643bf8df23f4e5c64c12d.jpg', '/packageE/pages/aioveuMallSms/banner/index', '', '', '', 1, 1, 0, 0, 1, 0, 1, 0, '2026-05-05 19:08:14', '2026-06-03 22:47:29', NULL, NULL);
INSERT INTO `manager_menu_category_item` (`id`, `tenant_id`, `category_id`, `title`, `icon`, `url`, `path_name`, `permission`, `description`, `sort`, `status`, `type`, `open_type`, `is_visible`, `is_system`, `is_editable`, `is_deleted`, `create_time`, `update_time`, `create_by`, `update_by`) VALUES (6, 0, 4, '会员管理', 'https://cdn.aioveu.com/aioveu/1001/image/20260505/b4dce63f80bd4988a9d5d55112817bf7.jpg', '/packageF/pages/aioveuMallUms/member/index', '', '', '', 1, 1, 0, 0, 1, 0, 1, 0, '2026-05-05 19:08:42', '2026-06-03 22:47:21', NULL, NULL);
INSERT INTO `manager_menu_category_item` (`id`, `tenant_id`, `category_id`, `title`, `icon`, `url`, `path_name`, `permission`, `description`, `sort`, `status`, `type`, `open_type`, `is_visible`, `is_system`, `is_editable`, `is_deleted`, `create_time`, `update_time`, `create_by`, `update_by`) VALUES (7, 0, 3, '首页分类管理', 'https://cdn.aioveu.com/aioveu/1001/image/20260603/30f87a836b514384af0b15bb736b1a38.png', '/packageE/pages/aioveuMallSms/homeCategory/index', '', '', '', 2, 1, 0, 0, 1, 0, 1, 0, '2026-06-03 22:52:26', '2026-06-03 22:52:26', NULL, NULL);
COMMIT;

-- ----------------------------
-- Table structure for manager_menu_home_banner
-- ----------------------------
DROP TABLE IF EXISTS `manager_menu_home_banner`;
CREATE TABLE `manager_menu_home_banner` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '滚播栏标题',
  `image_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '滚播栏图片地址',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `end_time` datetime DEFAULT NULL COMMENT '结束时间',
  `status` tinyint(1) NOT NULL COMMENT '状态(1:开启；0:关闭)',
  `sort` int DEFAULT NULL COMMENT '排序',
  `redirect_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '跳转链接',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT '0' COMMENT '逻辑删除：0-正常 1-删除',
  `version` int NOT NULL DEFAULT '0' COMMENT '版本号（用于乐观锁）',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_tenant` (`tenant_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='管理端app首页滚播栏';

-- ----------------------------
-- Records of manager_menu_home_banner
-- ----------------------------
BEGIN;
INSERT INTO `manager_menu_home_banner` (`id`, `title`, `image_url`, `start_time`, `end_time`, `status`, `sort`, `redirect_url`, `remark`, `create_time`, `update_time`, `deleted`, `version`, `tenant_id`) VALUES (1, '哈哈哈哈', 'https://cdn.aioveu.com/aioveu/1001/image/20260404/37c2a43590564eeb912ca70770bca9db.png', NULL, NULL, 1, 1, '', '', '2026-04-04 16:02:32', '2026-04-04 16:02:32', 0, 0, 0);
INSERT INTO `manager_menu_home_banner` (`id`, `title`, `image_url`, `start_time`, `end_time`, `status`, `sort`, `redirect_url`, `remark`, `create_time`, `update_time`, `deleted`, `version`, `tenant_id`) VALUES (2, '水水水', 'https://cdn.aioveu.com/aioveu/1001/image/20260404/0aae00e7b78543bb89a673b933e086fd.JPG', NULL, NULL, 1, 2, '', '', '2026-04-04 16:02:44', '2026-04-04 16:02:44', 0, 0, 0);
INSERT INTO `manager_menu_home_banner` (`id`, `title`, `image_url`, `start_time`, `end_time`, `status`, `sort`, `redirect_url`, `remark`, `create_time`, `update_time`, `deleted`, `version`, `tenant_id`) VALUES (3, '长风破浪', 'https://cdn.aioveu.com/aioveu/1001/image/20260404/91164d2aea0246cc8d3bc2827fa1e725.png', NULL, NULL, 1, 3, '', '', '2026-04-04 16:03:11', '2026-04-04 16:03:11', 0, 0, 0);
INSERT INTO `manager_menu_home_banner` (`id`, `title`, `image_url`, `start_time`, `end_time`, `status`, `sort`, `redirect_url`, `remark`, `create_time`, `update_time`, `deleted`, `version`, `tenant_id`) VALUES (4, '真元', 'https://cdn.aioveu.com/aioveu/1001/image/20260404/f6deda9cf89c42768c02c1c2cd517469.png', NULL, NULL, 1, 1, '', '', '2026-04-04 16:05:44', '2026-04-04 16:05:44', 0, 0, 1);
INSERT INTO `manager_menu_home_banner` (`id`, `title`, `image_url`, `start_time`, `end_time`, `status`, `sort`, `redirect_url`, `remark`, `create_time`, `update_time`, `deleted`, `version`, `tenant_id`) VALUES (5, '哈哈哈', 'https://cdn.aioveu.com/aioveu/1001/image/20260404/3ad69fc7657149bfb3a1f0442bca34f9.png', NULL, NULL, 1, 2, '', '', '2026-04-04 16:05:54', '2026-04-04 16:05:54', 0, 0, 1);
INSERT INTO `manager_menu_home_banner` (`id`, `title`, `image_url`, `start_time`, `end_time`, `status`, `sort`, `redirect_url`, `remark`, `create_time`, `update_time`, `deleted`, `version`, `tenant_id`) VALUES (6, '哈哈哈哈', 'https://cdn.aioveu.com/aioveu/1001/image/20260420/f4968e4b315147dfbe5ea243d947d1d5.png', NULL, NULL, 1, 1, '', '', '2026-04-20 17:56:43', '2026-04-20 17:56:43', 0, 0, 3);
COMMIT;

-- ----------------------------
-- Table structure for manager_menu_home_category
-- ----------------------------
DROP TABLE IF EXISTS `manager_menu_home_category`;
CREATE TABLE `manager_menu_home_category` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `category_id` bigint NOT NULL COMMENT '管理端app分类ID',
  `home_icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '管理端app首页显示的图标URL',
  `home_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '管理端app首页显示名称',
  `jump_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '/pages/category/category' COMMENT '跳转路径',
  `jump_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'navigateTo' COMMENT '跳转类型：navigateTo, redirectTo, switchTab',
  `sort` int DEFAULT NULL COMMENT '排序',
  `status` tinyint(1) NOT NULL COMMENT '状态：0-隐藏，1-显示',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `deleted` tinyint(1) NOT NULL DEFAULT '0' COMMENT '逻辑删除：0-正常 1-删除',
  `version` int NOT NULL DEFAULT '0' COMMENT '版本号（用于乐观锁）',
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_tenant` (`tenant_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='管理端app首页分类配置表';

-- ----------------------------
-- Records of manager_menu_home_category
-- ----------------------------
BEGIN;
INSERT INTO `manager_menu_home_category` (`id`, `category_id`, `home_icon`, `home_name`, `jump_path`, `jump_type`, `sort`, `status`, `remark`, `create_time`, `update_time`, `deleted`, `version`, `tenant_id`) VALUES (1, 1, 'https://cdn.aioveu.com/aioveu/1001/image/20260404/1ec657898f7046e0b8a844581d8a0b89.png', '商品上架', '/packageC/pages/aioveuMallPms/Goods/index', '', NULL, 1, '', '2026-04-04 14:44:12', '2026-04-04 22:04:19', 0, 0, 0);
INSERT INTO `manager_menu_home_category` (`id`, `category_id`, `home_icon`, `home_name`, `jump_path`, `jump_type`, `sort`, `status`, `remark`, `create_time`, `update_time`, `deleted`, `version`, `tenant_id`) VALUES (2, 1, 'https://cdn.aioveu.com/aioveu/1001/image/20260505/fb12d3487ac94ae69da2bf77c4b3912c.jpg', '商品分类', '/packageC/pages/aioveuMallPms/CategoryTree/index', '', 2, 1, '', '2026-05-05 19:04:36', '2026-05-05 19:04:36', 0, 0, 0);
INSERT INTO `manager_menu_home_category` (`id`, `category_id`, `home_icon`, `home_name`, `jump_path`, `jump_type`, `sort`, `status`, `remark`, `create_time`, `update_time`, `deleted`, `version`, `tenant_id`) VALUES (3, 1, 'https://cdn.aioveu.com/aioveu/1001/image/20260505/ec04428f32404466a8ea45840bd5d68f.png', '订单管理', '/packageD/pages/aioveuMallOms/Order/index', '', NULL, 1, '', '2026-05-05 19:05:31', '2026-05-05 19:05:31', 0, 0, 0);
COMMIT;

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `config_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '配置名称',
  `config_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '配置key',
  `config_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '配置值',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_by` bigint DEFAULT NULL COMMENT '创建人ID',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `update_by` bigint DEFAULT NULL COMMENT '更新人ID',
  `is_deleted` tinyint NOT NULL DEFAULT '0' COMMENT '逻辑删除标识(0-未删除 1-已删除)',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='系统配置表';

-- ----------------------------
-- Records of sys_config
-- ----------------------------
BEGIN;
INSERT INTO `sys_config` (`id`, `config_name`, `config_key`, `config_value`, `remark`, `create_time`, `create_by`, `update_time`, `update_by`, `is_deleted`) VALUES (1, '系统限流QPS', 'IP_QPS_THRESHOLD_LIMIT', '10', '单个IP请求的最大每秒查询数（QPS）阈值Key', '2026-02-20 18:09:13', 1, NULL, NULL, 0);
COMMIT;

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `tenant_id` bigint DEFAULT '0' COMMENT '租户ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '部门名称',
  `code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '部门编号',
  `parent_id` bigint DEFAULT '0' COMMENT '父节点id',
  `tree_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '父节点id路径',
  `sort` smallint DEFAULT '0' COMMENT '显示顺序',
  `status` tinyint DEFAULT '1' COMMENT '状态(1-正常 0-禁用)',
  `create_by` bigint DEFAULT NULL COMMENT '创建人ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人ID',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除标识(1-已删除 0-未删除)',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_tenant_code` (`tenant_id`,`code`,`is_deleted`) USING BTREE COMMENT '租户内部门编号唯一索引',
  KEY `idx_tenant_id` (`tenant_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='部门管理表';

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
BEGIN;
INSERT INTO `sys_dept` (`id`, `tenant_id`, `name`, `code`, `parent_id`, `tree_path`, `sort`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (1, 0, '可我不敌可爱', 'AIOVEU', 0, '0', 1, 1, 1, NULL, 1, '2026-02-20 18:08:45', 0);
INSERT INTO `sys_dept` (`id`, `tenant_id`, `name`, `code`, `parent_id`, `tree_path`, `sort`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (2, 0, '研发部门', 'RD001', 1, '0,1', 1, 1, 2, NULL, 2, '2026-02-20 18:08:45', 0);
INSERT INTO `sys_dept` (`id`, `tenant_id`, `name`, `code`, `parent_id`, `tree_path`, `sort`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (3, 0, '测试部门', 'QA001', 1, '0,1', 1, 1, 2, NULL, 2, '2026-02-20 18:08:46', 0);
INSERT INTO `sys_dept` (`id`, `tenant_id`, `name`, `code`, `parent_id`, `tree_path`, `sort`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (4, 1, '演示公司', 'DEMO_COMPANY', 0, '0', 1, 1, 4, NULL, 4, '2026-02-20 18:08:46', 0);
INSERT INTO `sys_dept` (`id`, `tenant_id`, `name`, `code`, `parent_id`, `tree_path`, `sort`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (5, 1, '演示技术部', 'DEMO_TECH', 4, '0,4', 1, 1, 4, NULL, 5, '2026-02-20 18:08:46', 0);
INSERT INTO `sys_dept` (`id`, `tenant_id`, `name`, `code`, `parent_id`, `tree_path`, `sort`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (6, 1, '演示运营部', 'DEMO_OPER', 4, '0,4', 1, 1, 4, NULL, 6, '2026-02-20 18:08:46', 0);
INSERT INTO `sys_dept` (`id`, `tenant_id`, `name`, `code`, `parent_id`, `tree_path`, `sort`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (7, 3, '可我不敌心欢', 'XINHUAN', 0, '0', 1, 1, 1, '2026-04-07 16:12:19', NULL, '2026-04-07 16:12:19', 0);
INSERT INTO `sys_dept` (`id`, `tenant_id`, `name`, `code`, `parent_id`, `tree_path`, `sort`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (8, 4, '可我不敌心疼', 'XINTENG', 0, '0', 1, 1, 1, '2026-04-15 17:44:57', NULL, '2026-04-15 17:44:57', 0);
INSERT INTO `sys_dept` (`id`, `tenant_id`, `name`, `code`, `parent_id`, `tree_path`, `sort`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (9, 5, '可我不敌心动', 'XINDONG', 0, '0', 1, 1, 1, '2026-04-15 17:45:50', NULL, '2026-04-15 17:45:50', 0);
COMMIT;

-- ----------------------------
-- Table structure for sys_dict
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict`;
CREATE TABLE `sys_dict` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键 ',
  `dict_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '类型编码',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '类型名称',
  `status` tinyint(1) DEFAULT '0' COMMENT '状态(0:正常;1:禁用)',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_by` bigint DEFAULT NULL COMMENT '创建人ID',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人ID',
  `is_deleted` tinyint DEFAULT '0' COMMENT '是否删除(1-删除，0-未删除)',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_dict_code` (`dict_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='数据字典类型表';

-- ----------------------------
-- Records of sys_dict
-- ----------------------------
BEGIN;
INSERT INTO `sys_dict` (`id`, `dict_code`, `name`, `status`, `remark`, `create_time`, `create_by`, `update_time`, `update_by`, `is_deleted`) VALUES (1, 'gender', '性别', 1, NULL, '2026-02-20 18:08:48', 1, '2026-02-20 18:08:48', 1, 0);
INSERT INTO `sys_dict` (`id`, `dict_code`, `name`, `status`, `remark`, `create_time`, `create_by`, `update_time`, `update_by`, `is_deleted`) VALUES (2, 'notice_type', '通知类型', 1, NULL, '2026-02-20 18:08:48', 1, '2026-02-20 18:08:48', 1, 0);
INSERT INTO `sys_dict` (`id`, `dict_code`, `name`, `status`, `remark`, `create_time`, `create_by`, `update_time`, `update_by`, `is_deleted`) VALUES (3, 'notice_level', '通知级别', 1, NULL, '2026-02-20 18:08:48', 1, '2026-02-20 18:08:48', 1, 0);
COMMIT;

-- ----------------------------
-- Table structure for sys_dict_item
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_item`;
CREATE TABLE `sys_dict_item` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `dict_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '关联字典编码，与sys_dict表中的dict_code对应',
  `value` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '字典项值',
  `label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '字典项标签',
  `tag_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '标签类型，用于前端样式展示（如success、warning等）',
  `status` tinyint DEFAULT '0' COMMENT '状态（1-正常，0-禁用）',
  `sort` int DEFAULT '0' COMMENT '排序',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_by` bigint DEFAULT NULL COMMENT '创建人ID',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人ID',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='数据字典项表';

-- ----------------------------
-- Records of sys_dict_item
-- ----------------------------
BEGIN;
INSERT INTO `sys_dict_item` (`id`, `dict_code`, `value`, `label`, `tag_type`, `status`, `sort`, `remark`, `create_time`, `create_by`, `update_time`, `update_by`) VALUES (1, 'gender', '1', '男', 'primary', 1, 1, NULL, '2026-02-20 18:08:49', 1, '2026-02-20 18:08:49', 1);
INSERT INTO `sys_dict_item` (`id`, `dict_code`, `value`, `label`, `tag_type`, `status`, `sort`, `remark`, `create_time`, `create_by`, `update_time`, `update_by`) VALUES (2, 'gender', '2', '女', 'danger', 1, 2, NULL, '2026-02-20 18:08:49', 1, '2026-02-20 18:08:49', 1);
INSERT INTO `sys_dict_item` (`id`, `dict_code`, `value`, `label`, `tag_type`, `status`, `sort`, `remark`, `create_time`, `create_by`, `update_time`, `update_by`) VALUES (3, 'gender', '0', '保密', 'info', 1, 3, NULL, '2026-02-20 18:08:49', 1, '2026-02-20 18:08:49', 1);
INSERT INTO `sys_dict_item` (`id`, `dict_code`, `value`, `label`, `tag_type`, `status`, `sort`, `remark`, `create_time`, `create_by`, `update_time`, `update_by`) VALUES (4, 'notice_type', '1', '系统升级', 'success', 1, 1, '', '2026-02-20 18:08:49', 1, '2026-02-20 18:08:49', 1);
INSERT INTO `sys_dict_item` (`id`, `dict_code`, `value`, `label`, `tag_type`, `status`, `sort`, `remark`, `create_time`, `create_by`, `update_time`, `update_by`) VALUES (5, 'notice_type', '2', '系统维护', 'primary', 1, 2, '', '2026-02-20 18:08:49', 1, '2026-02-20 18:08:49', 1);
INSERT INTO `sys_dict_item` (`id`, `dict_code`, `value`, `label`, `tag_type`, `status`, `sort`, `remark`, `create_time`, `create_by`, `update_time`, `update_by`) VALUES (6, 'notice_type', '3', '安全警告', 'danger', 1, 3, '', '2026-02-20 18:08:49', 1, '2026-02-20 18:08:49', 1);
INSERT INTO `sys_dict_item` (`id`, `dict_code`, `value`, `label`, `tag_type`, `status`, `sort`, `remark`, `create_time`, `create_by`, `update_time`, `update_by`) VALUES (7, 'notice_type', '4', '假期通知', 'success', 1, 4, '', '2026-02-20 18:08:49', 1, '2026-02-20 18:08:49', 1);
INSERT INTO `sys_dict_item` (`id`, `dict_code`, `value`, `label`, `tag_type`, `status`, `sort`, `remark`, `create_time`, `create_by`, `update_time`, `update_by`) VALUES (8, 'notice_type', '5', '公司新闻', 'primary', 1, 5, '', '2026-02-20 18:08:49', 1, '2026-02-20 18:08:49', 1);
INSERT INTO `sys_dict_item` (`id`, `dict_code`, `value`, `label`, `tag_type`, `status`, `sort`, `remark`, `create_time`, `create_by`, `update_time`, `update_by`) VALUES (9, 'notice_type', '99', '其他', 'info', 1, 99, '', '2026-02-20 18:08:49', 1, '2026-02-20 18:08:49', 1);
INSERT INTO `sys_dict_item` (`id`, `dict_code`, `value`, `label`, `tag_type`, `status`, `sort`, `remark`, `create_time`, `create_by`, `update_time`, `update_by`) VALUES (10, 'notice_level', 'L', '低', 'info', 1, 1, '', '2026-02-20 18:08:49', 1, '2026-02-20 18:08:49', 1);
INSERT INTO `sys_dict_item` (`id`, `dict_code`, `value`, `label`, `tag_type`, `status`, `sort`, `remark`, `create_time`, `create_by`, `update_time`, `update_by`) VALUES (11, 'notice_level', 'M', '中', 'warning', 1, 2, '', '2026-02-20 18:08:50', 1, '2026-02-20 18:08:50', 1);
INSERT INTO `sys_dict_item` (`id`, `dict_code`, `value`, `label`, `tag_type`, `status`, `sort`, `remark`, `create_time`, `create_by`, `update_time`, `update_by`) VALUES (12, 'notice_level', 'H', '高', 'danger', 1, 3, '', '2026-02-20 18:08:50', 1, '2026-02-20 18:08:50', 1);
COMMIT;

-- ----------------------------
-- Table structure for sys_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_log`;
CREATE TABLE `sys_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `tenant_id` bigint DEFAULT '0' COMMENT '租户ID',
  `module` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '日志模块',
  `request_method` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '请求方式',
  `request_params` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '请求参数(批量请求参数可能会超过text)',
  `response_content` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '返回参数',
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '日志内容',
  `request_uri` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '请求路径',
  `method` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '方法名',
  `ip` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT 'IP地址',
  `province` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '省份',
  `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '城市',
  `execution_time` bigint DEFAULT NULL COMMENT '执行时间(ms)',
  `browser` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '浏览器',
  `browser_version` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '浏览器版本',
  `os` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '终端系统',
  `create_by` bigint DEFAULT NULL COMMENT '创建人ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除标识(1-已删除 0-未删除)',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_create_time` (`create_time`) USING BTREE,
  KEY `idx_tenant_id` (`tenant_id`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='系统操作日志表';

-- ----------------------------
-- Records of sys_log
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `parent_id` bigint NOT NULL COMMENT '父菜单ID',
  `tree_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '父节点ID路径',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单名称',
  `type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单类型（C-目录 M-菜单 B-按钮）',
  `route_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '路由名称（Vue Router 中用于命名路由）',
  `route_path` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '路由路径（Vue Router 中定义的 URL 路径）',
  `component` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '组件路径（组件页面完整路径，相对于 src/views/，缺省后缀 .vue）',
  `perm` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '【按钮】权限标识',
  `always_show` tinyint DEFAULT '0' COMMENT '【目录】只有一个子路由是否始终显示（1-是 0-否）',
  `keep_alive` tinyint DEFAULT '0' COMMENT '【菜单】是否开启页面缓存（1-是 0-否）',
  `visible` tinyint(1) DEFAULT '1' COMMENT '显示状态（1-显示 0-隐藏）',
  `sort` int DEFAULT '0' COMMENT '排序',
  `icon` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '菜单图标',
  `redirect` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '跳转路径',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `params` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '路由参数',
  `scope` tinyint(1) NOT NULL DEFAULT '2' COMMENT '菜单范围(1=平台菜单 2=业务菜单)',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='系统菜单表';

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
BEGIN;
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (1, 0, '0', '平台管理', 'C', '', '/platform', 'Layout', NULL, NULL, NULL, 1, 1, 'el-icon-Platform', '/platform/tenant', '2026-02-20 18:08:50', '2026-02-20 18:08:50', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2, 0, '0', '系统管理', 'C', '', '/system', 'Layout', NULL, NULL, NULL, 1, 31, 'system', '/system/user', '2026-02-20 18:08:51', '2026-03-13 15:40:46', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3, 0, '0', '代码生成', 'C', '', '/codegen', 'Layout', NULL, NULL, NULL, 1, 33, 'code', '/codegen/index', '2026-02-20 18:08:51', '2026-03-13 15:40:58', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (5, 0, '0', '平台文档', 'C', '', '/doc', 'Layout', NULL, NULL, NULL, 1, 35, 'document', '', '2026-02-20 18:08:51', '2026-03-13 15:41:04', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (6, 0, '0', '接口文档', 'C', '', '/api', 'Layout', NULL, NULL, NULL, 1, 36, 'api', '', '2026-02-20 18:08:51', '2026-03-13 15:41:11', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (7, 0, '0', '组件封装', 'C', '', '/component', 'Layout', NULL, NULL, NULL, 1, 37, 'menu', '', '2026-02-20 18:08:51', '2026-03-13 15:41:17', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (8, 0, '0', '功能演示', 'C', '', '/function', 'Layout', NULL, NULL, NULL, 1, 38, 'menu', '', '2026-02-20 18:08:51', '2026-03-13 15:41:22', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (9, 0, '0', '多级菜单', 'C', NULL, '/multi-level', 'Layout', NULL, 1, NULL, 1, 39, 'cascader', '', '2026-02-20 18:08:51', '2026-03-13 15:41:28', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (10, 0, '0', '路由参数', 'C', '', '/route-param', 'Layout', NULL, NULL, NULL, 1, 40, 'el-icon-ElementPlus', '', '2026-02-20 18:08:52', '2026-03-13 15:41:36', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (110, 1, '0,1', '租户管理', 'M', 'Tenant', 'tenant', 'system/tenant/index', NULL, NULL, 1, 1, 1, 'el-icon-OfficeBuilding', NULL, '2026-02-20 18:08:52', '2026-02-20 18:08:52', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (120, 1, '0,1', '租户套餐', 'M', 'TenantPlan', 'tenant-plan', 'system/tenant/plan', NULL, NULL, 1, 1, 2, 'el-icon-CollectionTag', NULL, '2026-02-20 18:08:53', '2026-02-20 18:08:53', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (210, 2, '0,2', '用户管理', 'M', 'User', 'user', 'system/user/index', NULL, NULL, 1, 1, 1, 'el-icon-User', NULL, '2026-02-20 18:08:53', '2026-02-20 18:08:53', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (220, 2, '0,2', '角色管理', 'M', 'Role', 'role', 'system/role/index', NULL, NULL, 1, 1, 2, 'role', NULL, '2026-02-20 18:08:54', '2026-02-20 18:08:54', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (230, 1, '0,1', '菜单管理', 'M', 'SysMenu', 'menu', 'system/menu/index', NULL, NULL, 1, 1, 2, 'menu', NULL, '2026-02-20 18:08:54', '2026-02-20 18:08:54', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (240, 2, '0,2', '部门管理', 'M', 'Dept', 'dept', 'system/dept/index', NULL, NULL, 1, 1, 4, 'tree', NULL, '2026-02-20 18:08:55', '2026-02-20 18:08:55', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (250, 2, '0,2', '字典管理', 'M', 'Dict', 'dict', 'system/dict/index', NULL, NULL, 1, 1, 5, 'dict', NULL, '2026-02-20 18:08:55', '2026-02-20 18:08:55', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (251, 250, '0,2,250', '字典项', 'M', 'DictItem', 'dict-item', 'system/dict/dict-item', NULL, 0, 1, 0, 6, '', NULL, '2026-02-20 18:08:55', '2026-02-20 18:08:55', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (260, 2, '0,2', '系统日志', 'M', 'Log', 'log', 'system/log/index', NULL, 0, 1, 1, 7, 'document', NULL, '2026-02-20 18:08:56', '2026-02-20 18:08:56', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (270, 1, '0,1', '系统配置', 'M', 'Config', 'config', 'system/config/index', NULL, 0, 1, 1, 3, 'setting', NULL, '2026-02-20 18:08:56', '2026-02-20 18:08:56', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (280, 2, '0,2', '通知公告', 'M', 'Notice', 'notice', 'system/notice/index', NULL, NULL, NULL, 1, 9, '', NULL, '2026-02-20 18:08:56', '2026-02-20 18:08:56', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (310, 3, '0,3', '代码生成', 'M', 'Codegen', 'codegen', 'codegen/index', NULL, NULL, 1, 1, 1, 'code', NULL, '2026-02-20 18:08:57', '2026-02-20 18:08:57', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (501, 5, '0,5', '平台文档(外链)', 'M', NULL, 'https://juejin.cn/post/7228990409909108793', '', NULL, NULL, NULL, 1, 1, 'document', '', '2026-02-20 18:08:57', '2026-02-20 18:08:57', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (502, 5, '0,5', '后端文档', 'M', NULL, 'https://youlai.blog.csdn.net/article/details/145178880', '', NULL, NULL, NULL, 1, 2, 'document', '', '2026-02-20 18:08:57', '2026-02-20 18:08:57', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (503, 5, '0,5', '移动端文档', 'M', NULL, 'https://youlai.blog.csdn.net/article/details/143222890', '', NULL, NULL, NULL, 1, 3, 'document', '', '2026-02-20 18:08:57', '2026-02-20 18:08:57', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (504, 5, '0,5', '内部文档', 'M', NULL, 'internal-doc', 'demo/internal-doc', NULL, NULL, NULL, 1, 4, 'document', '', '2026-02-20 18:08:57', '2026-02-20 18:08:57', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (601, 6, '0,6', 'Apifox', 'M', 'Apifox', 'apifox', 'demo/api/apifox', NULL, NULL, 1, 1, 1, 'api', '', '2026-02-20 18:08:57', '2026-02-20 18:08:57', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (701, 7, '0,7', '富文本编辑器', 'M', 'WangEditor', 'wang-editor', 'demo/wang-editor', NULL, NULL, 1, 1, 2, '', '', '2026-02-20 18:08:57', '2026-02-20 18:08:57', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (702, 7, '0,7', '图片上传', 'M', 'Upload', 'upload', 'demo/upload', NULL, NULL, 1, 1, 3, '', '', '2026-02-20 18:08:57', '2026-02-20 18:08:57', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (703, 7, '0,7', '图标选择器', 'M', 'IconSelect', 'icon-select', 'demo/icon-select', NULL, NULL, 1, 1, 4, '', '', '2026-02-20 18:08:57', '2026-02-20 18:08:57', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (704, 7, '0,7', '字典组件', 'M', 'DictDemo', 'dict-demo', 'demo/dictionary', NULL, NULL, 1, 1, 4, '', '', '2026-02-20 18:08:58', '2026-02-20 18:08:58', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (705, 7, '0,7', '增删改查', 'M', 'Curd', 'curd', 'demo/curd/index', NULL, NULL, 1, 1, 0, '', '', '2026-02-20 18:08:58', '2026-02-20 18:08:58', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (706, 7, '0,7', '列表选择器', 'M', 'TableSelect', 'table-select', 'demo/table-select/index', NULL, NULL, 1, 1, 1, '', '', '2026-02-20 18:08:58', '2026-02-20 18:08:58', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (707, 7, '0,7', '拖拽组件', 'M', 'Drag', 'drag', 'demo/drag', NULL, NULL, NULL, 1, 5, '', '', '2026-02-20 18:08:58', '2026-02-20 18:08:58', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (708, 7, '0,7', '滚动文本', 'M', 'TextScroll', 'text-scroll', 'demo/text-scroll', NULL, NULL, NULL, 1, 6, '', '', '2026-02-20 18:08:58', '2026-02-20 18:08:58', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (709, 7, '0,7', '自适应表格操作列', 'M', 'AutoOperationColumn', 'operation-column', 'demo/auto-operation-column', NULL, NULL, 1, 1, 1, '', '', '2026-02-20 18:08:58', '2026-02-20 18:08:58', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (801, 8, '0,8', 'Websocket', 'M', 'WebSocket', '/function/websocket', 'demo/websocket', NULL, NULL, 1, 1, 1, '', '', '2026-02-20 18:08:58', '2026-02-20 18:08:58', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (802, 8, '0,8', 'Icons', 'M', 'IconDemo', 'icon-demo', 'demo/icons', NULL, NULL, 1, 1, 2, 'el-icon-Notification', '', '2026-02-20 18:08:58', '2026-02-20 18:08:58', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (803, 8, '0,8', '字典实时同步', 'M', 'DictSync', 'dict-sync', 'demo/dict-sync', NULL, NULL, NULL, 1, 3, '', '', '2026-02-20 18:08:58', '2026-02-20 18:08:58', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (804, 8, '0,8', 'VxeTable', 'M', 'VxeTable', 'vxe-table', 'demo/vxe-table/index', NULL, NULL, 1, 1, 4, 'el-icon-MagicStick', '', '2026-02-20 18:08:58', '2026-02-20 18:08:58', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (805, 8, '0,8', 'CURD单文件', 'M', 'CurdSingle', 'curd-single', 'demo/curd-single', NULL, NULL, 1, 1, 5, 'el-icon-Reading', '', '2026-02-20 18:08:58', '2026-02-20 18:08:58', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (910, 9, '0,9', '菜单一级', 'C', NULL, 'multi-level1', 'Layout', NULL, 1, NULL, 1, 1, '', '', '2026-02-20 18:08:59', '2026-02-20 18:08:59', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (911, 910, '0,9,910', '菜单二级', 'C', NULL, 'multi-level2', 'Layout', NULL, 0, NULL, 1, 1, '', NULL, '2026-02-20 18:08:59', '2026-02-20 18:08:59', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (912, 911, '0,9,910,911', '菜单三级-1', 'M', NULL, 'multi-level3-1', 'demo/multi-level/children/children/level3-1', NULL, 0, 1, 1, 1, '', '', '2026-02-20 18:08:59', '2026-02-20 18:08:59', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (913, 911, '0,9,910,911', '菜单三级-2', 'M', NULL, 'multi-level3-2', 'demo/multi-level/children/children/level3-2', NULL, 0, 1, 1, 2, '', '', '2026-02-20 18:08:59', '2026-02-20 18:08:59', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (1001, 10, '0,10', '参数(type=1)', 'M', 'RouteParamType1', 'route-param-type1', 'demo/route-param', NULL, 0, 1, 1, 1, 'el-icon-Star', NULL, '2026-02-20 18:08:59', '2026-02-20 18:08:59', '{\"type\": \"1\"}', 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (1002, 10, '0,10', '参数(type=2)', 'M', 'RouteParamType2', 'route-param-type2', 'demo/route-param', NULL, 0, 1, 1, 2, 'el-icon-StarFilled', NULL, '2026-02-20 18:08:59', '2026-02-20 18:08:59', '{\"type\": \"2\"}', 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (1101, 110, '0,1,110', '租户查询', 'B', NULL, '', NULL, 'sys:tenant:list', NULL, NULL, 1, 1, '', NULL, '2026-02-20 18:08:52', '2026-02-20 18:08:52', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (1102, 110, '0,1,110', '租户新增', 'B', NULL, '', NULL, 'sys:tenant:create', NULL, NULL, 1, 2, '', NULL, '2026-02-20 18:08:52', '2026-02-20 18:08:52', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (1103, 110, '0,1,110', '租户编辑', 'B', NULL, '', NULL, 'sys:tenant:update', NULL, NULL, 1, 3, '', NULL, '2026-02-20 18:08:52', '2026-02-20 18:08:52', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (1104, 110, '0,1,110', '租户删除', 'B', NULL, '', NULL, 'sys:tenant:delete', NULL, NULL, 1, 4, '', NULL, '2026-02-20 18:08:52', '2026-02-20 18:08:52', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (1105, 110, '0,1,110', '租户启用/禁用', 'B', NULL, '', NULL, 'sys:tenant:change-status', NULL, NULL, 1, 5, '', NULL, '2026-02-20 18:08:52', '2026-02-20 18:08:52', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (1106, 110, '0,1,110', '租户切换', 'B', NULL, '', NULL, 'sys:tenant:switch', NULL, NULL, 1, 6, '', NULL, '2026-02-20 18:08:52', '2026-02-20 18:08:52', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (1107, 110, '0,1,110', '设置套餐', 'B', NULL, '', NULL, 'sys:tenant:plan-assign', NULL, NULL, 1, 7, '', NULL, '2026-02-20 18:08:53', '2026-02-20 18:08:53', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (1201, 120, '0,1,120', '套餐查询', 'B', NULL, '', NULL, 'sys:tenant-plan:list', NULL, NULL, 1, 1, '', NULL, '2026-02-20 18:08:53', '2026-02-20 18:08:53', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (1202, 120, '0,1,120', '套餐新增', 'B', NULL, '', NULL, 'sys:tenant-plan:create', NULL, NULL, 1, 2, '', NULL, '2026-02-20 18:08:53', '2026-02-20 18:08:53', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (1203, 120, '0,1,120', '套餐编辑', 'B', NULL, '', NULL, 'sys:tenant-plan:update', NULL, NULL, 1, 3, '', NULL, '2026-02-20 18:08:53', '2026-02-20 18:08:53', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (1204, 120, '0,1,120', '套餐删除', 'B', NULL, '', NULL, 'sys:tenant-plan:delete', NULL, NULL, 1, 4, '', NULL, '2026-02-20 18:08:53', '2026-02-20 18:08:53', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (1205, 120, '0,1,120', '套餐菜单配置', 'B', NULL, '', NULL, 'sys:tenant-plan:assign', NULL, NULL, 1, 5, '', NULL, '2026-02-20 18:08:53', '2026-02-20 18:08:53', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2101, 210, '0,2,210', '用户查询', 'B', NULL, '', NULL, 'sys:user:list', NULL, NULL, 1, 1, '', NULL, '2026-02-20 18:08:53', '2026-02-20 18:08:53', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2102, 210, '0,2,210', '用户新增', 'B', NULL, '', NULL, 'sys:user:create', NULL, NULL, 1, 2, '', NULL, '2026-02-20 18:08:53', '2026-02-20 18:08:53', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2103, 210, '0,2,210', '用户编辑', 'B', NULL, '', NULL, 'sys:user:update', NULL, NULL, 1, 3, '', NULL, '2026-02-20 18:08:54', '2026-02-20 18:08:54', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2104, 210, '0,2,210', '用户删除', 'B', NULL, '', NULL, 'sys:user:delete', NULL, NULL, 1, 4, '', NULL, '2026-02-20 18:08:54', '2026-02-20 18:08:54', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2105, 210, '0,2,210', '重置密码', 'B', NULL, '', NULL, 'sys:user:reset-password', NULL, NULL, 1, 5, '', NULL, '2026-02-20 18:08:54', '2026-02-20 18:08:54', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2106, 210, '0,2,210', '用户导入', 'B', NULL, '', NULL, 'sys:user:import', NULL, NULL, 1, 6, '', NULL, '2026-02-20 18:08:54', '2026-02-20 18:08:54', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2107, 210, '0,2,210', '用户导出', 'B', NULL, '', NULL, 'sys:user:export', NULL, NULL, 1, 7, '', NULL, '2026-02-20 18:08:54', '2026-02-20 18:08:54', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2201, 220, '0,2,220', '角色查询', 'B', NULL, '', NULL, 'sys:role:list', NULL, NULL, 1, 1, '', NULL, '2026-02-20 18:08:54', '2026-02-20 18:08:54', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2202, 220, '0,2,220', '角色新增', 'B', NULL, '', NULL, 'sys:role:create', NULL, NULL, 1, 2, '', NULL, '2026-02-20 18:08:54', '2026-02-20 18:08:54', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2203, 220, '0,2,220', '角色编辑', 'B', NULL, '', NULL, 'sys:role:update', NULL, NULL, 1, 3, '', NULL, '2026-02-20 18:08:54', '2026-02-20 18:08:54', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2204, 220, '0,2,220', '角色删除', 'B', NULL, '', NULL, 'sys:role:delete', NULL, NULL, 1, 4, '', NULL, '2026-02-20 18:08:54', '2026-02-20 18:08:54', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2205, 220, '0,2,220', '角色分配权限', 'B', NULL, '', NULL, 'sys:role:assign', NULL, NULL, 1, 5, '', NULL, '2026-02-20 18:08:54', '2026-02-20 18:08:54', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2301, 230, '0,1,230', '菜单查询', 'B', NULL, '', NULL, 'sys:menu:list', NULL, NULL, 1, 1, '', NULL, '2026-02-20 18:08:54', '2026-02-20 18:08:54', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2302, 230, '0,1,230', '菜单新增', 'B', NULL, '', NULL, 'sys:menu:create', NULL, NULL, 1, 2, '', NULL, '2026-02-20 18:08:54', '2026-02-20 18:08:54', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2303, 230, '0,1,230', '菜单编辑', 'B', NULL, '', NULL, 'sys:menu:update', NULL, NULL, 1, 3, '', NULL, '2026-02-20 18:08:54', '2026-02-20 18:08:54', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2304, 230, '0,1,230', '菜单删除', 'B', NULL, '', NULL, 'sys:menu:delete', NULL, NULL, 1, 4, '', NULL, '2026-02-20 18:08:55', '2026-02-20 18:08:55', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2401, 240, '0,2,240', '部门查询', 'B', NULL, '', NULL, 'sys:dept:list', NULL, NULL, 1, 1, '', NULL, '2026-02-20 18:08:55', '2026-02-20 18:08:55', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2402, 240, '0,2,240', '部门新增', 'B', NULL, '', NULL, 'sys:dept:create', NULL, NULL, 1, 2, '', NULL, '2026-02-20 18:08:55', '2026-02-20 18:08:55', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2403, 240, '0,2,240', '部门编辑', 'B', NULL, '', NULL, 'sys:dept:update', NULL, NULL, 1, 3, '', NULL, '2026-02-20 18:08:55', '2026-02-20 18:08:55', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2404, 240, '0,2,240', '部门删除', 'B', NULL, '', NULL, 'sys:dept:delete', NULL, NULL, 1, 4, '', NULL, '2026-02-20 18:08:55', '2026-02-20 18:08:55', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2501, 250, '0,2,250', '字典查询', 'B', NULL, '', NULL, 'sys:dict:list', NULL, NULL, 1, 1, '', NULL, '2026-02-20 18:08:55', '2026-02-20 18:08:55', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2502, 250, '0,2,250', '字典新增', 'B', NULL, '', NULL, 'sys:dict:create', NULL, NULL, 1, 2, '', NULL, '2026-02-20 18:08:55', '2026-02-20 18:08:55', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2503, 250, '0,2,250', '字典编辑', 'B', NULL, '', NULL, 'sys:dict:update', NULL, NULL, 1, 3, '', NULL, '2026-02-20 18:08:55', '2026-02-20 18:08:55', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2504, 250, '0,2,250', '字典删除', 'B', NULL, '', NULL, 'sys:dict:delete', NULL, NULL, 1, 4, '', NULL, '2026-02-20 18:08:55', '2026-02-20 18:08:55', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2511, 251, '0,2,250,251', '字典项查询', 'B', NULL, '', NULL, 'sys:dict-item:list', NULL, NULL, 1, 1, '', NULL, '2026-02-20 18:08:55', '2026-02-20 18:08:55', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2512, 251, '0,2,250,251', '字典项新增', 'B', NULL, '', NULL, 'sys:dict-item:create', NULL, NULL, 1, 2, '', NULL, '2026-02-20 18:08:56', '2026-02-20 18:08:56', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2513, 251, '0,2,250,251', '字典项编辑', 'B', NULL, '', NULL, 'sys:dict-item:update', NULL, NULL, 1, 3, '', NULL, '2026-02-20 18:08:56', '2026-02-20 18:08:56', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2514, 251, '0,2,250,251', '字典项删除', 'B', NULL, '', NULL, 'sys:dict-item:delete', NULL, NULL, 1, 4, '', NULL, '2026-02-20 18:08:56', '2026-02-20 18:08:56', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2701, 270, '0,1,270', '系统配置查询', 'B', NULL, '', NULL, 'sys:config:list', 0, 1, 1, 1, '', NULL, '2026-02-20 18:08:56', '2026-02-20 18:08:56', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2702, 270, '0,1,270', '系统配置新增', 'B', NULL, '', NULL, 'sys:config:create', 0, 1, 1, 2, '', NULL, '2026-02-20 18:08:56', '2026-02-20 18:08:56', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2703, 270, '0,1,270', '系统配置修改', 'B', NULL, '', NULL, 'sys:config:update', 0, 1, 1, 3, '', NULL, '2026-02-20 18:08:56', '2026-02-20 18:08:56', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2704, 270, '0,1,270', '系统配置删除', 'B', NULL, '', NULL, 'sys:config:delete', 0, 1, 1, 4, '', NULL, '2026-02-20 18:08:56', '2026-02-20 18:08:56', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2705, 270, '0,1,270', '系统配置刷新', 'B', NULL, '', NULL, 'sys:config:refresh', 0, 1, 1, 5, '', NULL, '2026-02-20 18:08:56', '2026-02-20 18:08:56', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2801, 280, '0,2,280', '通知查询', 'B', NULL, '', NULL, 'sys:notice:list', NULL, NULL, 1, 1, '', NULL, '2026-02-20 18:08:56', '2026-02-20 18:08:56', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2802, 280, '0,2,280', '通知新增', 'B', NULL, '', NULL, 'sys:notice:create', NULL, NULL, 1, 2, '', NULL, '2026-02-20 18:08:57', '2026-02-20 18:08:57', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2803, 280, '0,2,280', '通知编辑', 'B', NULL, '', NULL, 'sys:notice:update', NULL, NULL, 1, 3, '', NULL, '2026-02-20 18:08:57', '2026-02-20 18:08:57', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2804, 280, '0,2,280', '通知删除', 'B', NULL, '', NULL, 'sys:notice:delete', NULL, NULL, 1, 4, '', NULL, '2026-02-20 18:08:57', '2026-02-20 18:08:57', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2805, 280, '0,2,280', '通知发布', 'B', NULL, '', NULL, 'sys:notice:publish', 0, 1, 1, 5, '', NULL, '2026-02-20 18:08:57', '2026-02-20 18:08:57', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2806, 280, '0,2,280', '通知撤回', 'B', NULL, '', NULL, 'sys:notice:revoke', 0, 1, 1, 6, '', NULL, '2026-02-20 18:08:57', '2026-02-20 18:08:57', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2807, 0, '0', '订单管理', 'C', NULL, '/oms', 'Layout', NULL, 1, 1, 1, 21, 'file', NULL, '2026-03-13 15:40:27', '2026-03-28 13:05:51', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2808, 0, '0', '商品管理', 'C', NULL, '/pms', 'Layout', NULL, 1, 1, 1, 22, 'file', NULL, '2026-03-13 16:33:59', '2026-03-28 13:05:56', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2809, 0, '0', '营销管理', 'C', NULL, '/sms', 'Layout', NULL, 1, 1, 1, 23, 'file', NULL, '2026-03-13 16:34:20', '2026-03-28 13:06:02', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2810, 0, '0', '会员管理', 'C', NULL, '/ums', 'Layout', NULL, 1, 1, 1, 24, 'user', NULL, '2026-03-13 16:34:59', '2026-03-28 13:06:10', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2811, 0, '0', '支付管理', 'C', NULL, '/pay', 'Layout', NULL, 1, 1, 1, 25, 'file', NULL, '2026-03-13 16:35:25', '2026-03-28 13:06:16', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2812, 0, '0', '退款管理', 'C', NULL, '/refund', 'Layout', NULL, 1, 1, 1, 26, 'file', NULL, '2026-03-13 16:35:47', '2026-03-28 13:06:23', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2813, 2807, '0,2807', '订单详情', 'M', 'OmsOrder', 'oms-order', 'aioveuMallOmsOrder/oms-order/index', NULL, 1, 1, 1, 1, 'menu', NULL, '2026-03-13 16:41:04', '2026-03-13 16:41:04', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2814, 2813, '0,2807,2813', '查询', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrder:oms-order:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 16:41:28', '2026-03-13 16:41:28', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2816, 2813, '0,2807,2813', '新增', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrder:oms-order:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 16:42:17', '2026-03-13 16:42:17', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2817, 2813, '0,2807,2813', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrder:oms-order:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 16:42:31', '2026-03-13 16:42:31', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2818, 2813, '0,2807,2813', '删除', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrder:oms-order:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 16:42:47', '2026-03-13 16:42:47', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2819, 2807, '0,2807', '订单商品信息', 'M', 'OmsOrderItem', 'oms-order-item', 'aioveuMallOmsOrderItem/oms-order-item/index', NULL, 1, 1, 1, 2, 'menu', NULL, '2026-03-13 16:43:21', '2026-03-13 16:43:21', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2820, 2819, '0,2807,2819', '查询', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderItem:oms-order-item:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 16:43:35', '2026-03-13 16:43:35', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2821, 2819, '0,2807,2819', '新增', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderItem:oms-order-item:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 16:43:50', '2026-03-13 16:43:50', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2822, 2819, '0,2807,2819', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderItem:oms-order-item:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 16:44:06', '2026-03-13 16:44:06', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2823, 2819, '0,2807,2819', '删除', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderItem:oms-order-item:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 16:44:21', '2026-03-13 16:44:21', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2824, 2807, '0,2807', '订单物流记录', 'M', 'OmsOrderDelivery', 'oms-order-delivery', 'aioveuMallOmsOrderDelivery/oms-order-delivery/index', NULL, 1, 1, 1, 3, 'menu', NULL, '2026-03-13 16:44:51', '2026-03-13 16:44:51', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2825, 2824, '0,2807,2824', '查询', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderDelivery:oms-order-delivery:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 16:45:36', '2026-03-13 16:45:36', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2826, 2824, '0,2807,2824', '新增', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderDelivery:oms-order-delivery:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 16:45:51', '2026-03-13 16:45:51', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2827, 2824, '0,2807,2824', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderDelivery:oms-order-delivery:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 16:46:05', '2026-03-13 16:46:05', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2828, 2824, '0,2807,2824', '删除', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderDelivery:oms-order-delivery:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 16:46:19', '2026-03-13 16:46:19', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2829, 2807, '0,2807', '订单操作历史记录', 'M', 'OmsOrderLog', 'oms-order-log', 'aioveuMallOmsOrderLog/oms-order-log/index', NULL, 1, 1, 1, 4, 'menu', NULL, '2026-03-13 16:46:56', '2026-03-13 16:46:56', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2830, 2829, '0,2807,2829', '查询', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderLog:oms-order-log:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 16:47:10', '2026-03-13 16:47:10', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2831, 2829, '0,2807,2829', '新增', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderLog:oms-order-log:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 16:47:24', '2026-03-13 16:47:24', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2832, 2829, '0,2807,2829', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderLog:oms-order-log:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 16:47:38', '2026-03-13 16:47:38', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2833, 2829, '0,2807,2829', '删除', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderLog:oms-order-log:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 16:47:52', '2026-03-13 16:47:52', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2834, 2807, '0,2807', '支付信息', 'M', 'OmsOrderPay', 'oms-order-pay', 'aioveuMallOmsOrderPay/oms-order-pay/index', NULL, 1, 1, 1, 5, 'menu', NULL, '2026-03-13 16:48:39', '2026-03-13 16:48:39', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2835, 2834, '0,2807,2834', '查询', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderPay:oms-order-pay:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 16:48:55', '2026-03-13 16:48:55', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2836, 2834, '0,2807,2834', '新增', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderPay:oms-order-pay:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 16:49:10', '2026-03-13 16:49:10', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2837, 2834, '0,2807,2834', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderPay:oms-order-pay:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 16:49:23', '2026-03-13 16:49:23', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2838, 2834, '0,2807,2834', '删除', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderPay:oms-order-pay:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 16:49:35', '2026-03-13 16:49:35', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2839, 2807, '0,2807', '订单配置信息', 'M', 'OmsOrderSetting', 'oms-order-setting', 'aioveuMallOmsOrderSetting/oms-order-setting/index', NULL, 1, 1, 1, 6, 'menu', NULL, '2026-03-13 16:50:05', '2026-03-13 16:50:05', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2840, 2839, '0,2807,2839', '查询', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderSetting:oms-order-setting:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 16:50:20', '2026-03-13 16:50:20', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2841, 2839, '0,2807,2839', '新增', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderSetting:oms-order-setting:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 16:50:33', '2026-03-13 16:50:33', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2842, 2839, '0,2807,2839', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderSetting:oms-order-setting:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 16:50:46', '2026-03-13 16:50:46', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2843, 2839, '0,2807,2839', '删除', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderSetting:oms-order-setting:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 16:50:59', '2026-03-13 16:50:59', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2844, 2808, '0,2808', '商品上架', 'M', 'GoodsDetail', 'pms-detail', 'aioveuMallPmsGoods/pms-detail/index', NULL, 1, 1, 1, 0, 'menu', NULL, '2026-03-13 16:51:54', '2026-03-13 16:51:54', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2845, 2808, '0,2808', '商品品牌', 'M', 'PmsBrand', 'pms-brand', 'aioveuMallPmsBrand/pms-brand/index', NULL, 1, 1, 1, 1, 'menu', NULL, '2026-03-13 16:52:24', '2026-03-13 16:54:26', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2846, 2845, '0,2808,2845', '查询', 'B', NULL, NULL, NULL, 'aioveuMallPmsBrand:pms-brand:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 16:54:41', '2026-03-13 16:54:41', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2847, 2845, '0,2808,2845', '新增', 'B', NULL, NULL, NULL, 'aioveuMallPmsBrand:pms-brand:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 16:55:01', '2026-03-13 16:55:01', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2848, 2845, '0,2808,2845', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallPmsBrand:pms-brand:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 16:55:19', '2026-03-13 16:55:19', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2849, 2845, '0,2808,2845', '删除', 'B', NULL, NULL, NULL, 'aioveuMallPmsBrand:pms-brand:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 16:55:31', '2026-03-13 16:55:31', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2850, 2808, '0,2808', '商品分类', 'M', 'PmsCategory', 'pms-category', 'aioveuMallPmsCategory/pms-category/index', NULL, 1, 1, 1, 2, 'menu', NULL, '2026-03-13 16:56:03', '2026-03-13 16:56:03', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2851, 2850, '0,2808,2850', '查询', 'B', NULL, NULL, NULL, 'aioveuMallPmsCategory:pms-category:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 16:56:17', '2026-03-13 16:56:17', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2852, 2850, '0,2808,2850', '新增', 'B', NULL, NULL, NULL, 'aioveuMallPmsCategory:pms-category:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 16:56:43', '2026-03-13 16:56:43', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2853, 2850, '0,2808,2850', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallPmsCategory:pms-category:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 16:56:54', '2026-03-13 16:56:54', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2854, 2850, '0,2808,2850', '删除', 'B', NULL, NULL, NULL, 'aioveuMallPmsCategory:pms-category:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 16:57:07', '2026-03-13 16:57:07', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2855, 2808, '0,2808', '商品分类树级', 'M', 'PmsCategoryTree', 'pms-categoryTree', 'aioveuMallPmsCategoryTree/pms-categoryTree/categoryTree', NULL, 1, 1, 1, 3, 'menu', NULL, '2026-03-13 16:57:37', '2026-03-13 16:57:37', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2856, 2808, '0,2808', '商品分类类型（规格，属性）', 'M', 'PmsCategoryAttribute', 'pms-category-attribute', 'aioveuMallPmsCategoryAttribute/pms-category-attribute/index', NULL, 1, 1, 1, 4, 'menu', NULL, '2026-03-13 16:58:09', '2026-03-13 16:58:09', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2857, 2856, '0,2808,2856', '查询', 'B', NULL, NULL, NULL, 'aioveuMallPmsCategoryAttribute:pms-category-attribute:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 16:58:27', '2026-03-13 16:58:27', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2858, 2856, '0,2808,2856', '新增', 'B', NULL, NULL, NULL, 'aioveuMallPmsCategoryAttribute:pms-category-attribute:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 16:58:40', '2026-03-13 16:58:40', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2859, 2856, '0,2808,2856', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallPmsCategoryAttribute:pms-category-attribute:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 16:58:52', '2026-03-13 16:58:52', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2860, 2856, '0,2808,2856', '删除', 'B', NULL, NULL, NULL, 'aioveuMallPmsCategoryAttribute:pms-category-attribute:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 16:59:03', '2026-03-13 16:59:03', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2861, 2808, '0,2808', '商品库存', 'M', 'PmsSku', 'pms-sku', 'aioveuMallPmsSku/pms-sku/index', NULL, 1, 1, 1, 6, 'menu', NULL, '2026-03-13 17:00:01', '2026-03-13 17:00:01', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2862, 2861, '0,2808,2861', '查询', 'B', NULL, NULL, NULL, 'aioveuMallPmsSku:pms-sku:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:00:18', '2026-03-13 17:00:18', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2863, 2861, '0,2808,2861', '新增', 'B', NULL, NULL, NULL, 'aioveuMallPmsSku:pms-sku:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:00:32', '2026-03-13 17:00:32', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2864, 2861, '0,2808,2861', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallPmsSku:pms-sku:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:00:46', '2026-03-13 17:00:46', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2865, 2861, '0,2808,2861', '删除', 'B', NULL, NULL, NULL, 'aioveuMallPmsSku:pms-sku:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:01:03', '2026-03-13 17:01:03', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2866, 2808, '0,2808', '商品', 'M', 'PmsSpu', 'pms-spu', 'aioveuMallPmsSpu/pms-spu/index', NULL, 1, 1, 1, 7, 'menu', NULL, '2026-03-13 17:07:23', '2026-03-13 17:07:23', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2867, 2866, '0,2808,2866', '查询', 'B', NULL, NULL, NULL, 'aioveuMallPmsSpu:pms-spu:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:07:37', '2026-03-13 17:07:37', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2868, 2866, '0,2808,2866', '新增', 'B', NULL, NULL, NULL, 'aioveuMallPmsSpu:pms-spu:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:07:56', '2026-03-13 17:07:56', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2869, 2866, '0,2808,2866', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallPmsSpu:pms-spu:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:08:10', '2026-03-13 17:08:10', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2870, 2866, '0,2808,2866', '删除', 'B', NULL, NULL, NULL, 'aioveuMallPmsSpu:pms-spu:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:08:22', '2026-03-13 17:08:22', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2871, 2808, '0,2808', '商品类型（属性/规格）', 'M', 'PmsSpuAttribute', 'pms-spu-attribute', 'aioveuMallPmsSpuAttribute/pms-spu-attribute/index', NULL, 1, 1, 1, 8, 'menu', NULL, '2026-03-13 17:09:00', '2026-03-13 17:09:58', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2872, 2871, '0,2808,2871', '查询', 'B', NULL, NULL, NULL, 'aioveuMallPmsSpuAttribute:pms-spu-attribute:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:09:42', '2026-03-13 17:09:42', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2873, 2871, '0,2808,2871', '新增', 'B', NULL, NULL, NULL, 'aioveuMallPmsSpuAttribute:pms-spu-attribute:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:10:13', '2026-03-13 17:10:13', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2874, 2871, '0,2808,2871', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallPmsSpuAttribute:pms-spu-attribute:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:10:28', '2026-03-13 17:10:28', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2875, 2871, '0,2808,2871', '删除', 'B', NULL, NULL, NULL, 'aioveuMallPmsSpuAttribute:pms-spu-attribute:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:10:41', '2026-03-13 17:10:41', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2876, 2809, '0,2809', '广告', 'M', 'SmsAdvert', 'sms-advert', 'aioveuMallSmsAdvert/sms-advert/index', NULL, 1, 1, 1, 1, 'menu', NULL, '2026-03-13 17:11:29', '2026-03-13 17:11:29', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2877, 2876, '0,2809,2876', '查询', 'B', NULL, NULL, NULL, 'aioveuMallSmsAdvert:sms-advert:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:11:45', '2026-03-13 17:11:45', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2878, 2876, '0,2809,2876', '新增', 'B', NULL, NULL, NULL, 'aioveuMallSmsAdvert:sms-advert:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:11:59', '2026-03-13 17:11:59', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2879, 2876, '0,2809,2876', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallSmsAdvert:sms-advert:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:12:11', '2026-03-13 17:12:11', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2880, 2876, '0,2809,2876', '删除', 'B', NULL, NULL, NULL, 'aioveuMallSmsAdvert:sms-advert:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:12:24', '2026-03-13 17:12:24', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2881, 2809, '0,2809', '优惠券', 'M', 'SmsCoupon', 'sms-coupon', 'aioveuMallSmsCoupon/sms-coupon/index', NULL, 1, 1, 1, 2, 'menu', NULL, '2026-03-13 17:12:50', '2026-03-13 17:12:50', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2882, 2881, '0,2809,2881', '查询', 'B', NULL, NULL, NULL, 'aioveuMallSmsCoupon:sms-coupon:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:13:04', '2026-03-13 17:13:04', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2883, 2881, '0,2809,2881', '新增', 'B', NULL, NULL, NULL, 'aioveuMallSmsCoupon:sms-coupon:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:13:18', '2026-03-13 17:13:18', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2884, 2881, '0,2809,2881', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallSmsCoupon:sms-coupon:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:13:32', '2026-03-13 17:13:32', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2885, 2881, '0,2809,2881', '删除', 'B', NULL, NULL, NULL, 'aioveuMallSmsCoupon:sms-coupon:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:13:44', '2026-03-13 17:13:44', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2886, 2809, '0,2809', '优惠券领取/使用记录', 'M', 'SmsCouponHistory', 'sms-coupon-history', 'aioveuMallSmsCouponHistory/sms-coupon-history/index', NULL, 1, 1, 1, 3, 'menu', NULL, '2026-03-13 17:14:10', '2026-03-13 17:14:10', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2887, 2886, '0,2809,2886', '查询', 'B', NULL, NULL, NULL, 'aioveuMallSmsCouponHistory:sms-coupon-history:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:14:21', '2026-03-13 17:14:21', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2888, 2886, '0,2809,2886', '新增', 'B', NULL, NULL, NULL, 'aioveuMallSmsCouponHistory:sms-coupon-history:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:14:36', '2026-03-13 17:14:36', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2889, 2886, '0,2809,2886', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallSmsCouponHistory:sms-coupon-history:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:14:48', '2026-03-13 17:14:48', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2890, 2886, '0,2809,2886', '删除', 'B', NULL, NULL, NULL, 'aioveuMallSmsCouponHistory:sms-coupon-history:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:15:00', '2026-03-13 17:15:00', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2891, 2809, '0,2809', '优惠券适用的具体商品', 'M', 'SmsCouponSpu', 'sms-coupon-spu', 'aioveuMallSmsCouponSpu/sms-coupon-spu/index', NULL, 1, 1, 1, 4, 'menu', NULL, '2026-03-13 17:15:31', '2026-03-13 17:15:31', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2892, 2891, '0,2809,2891', '查询', 'B', NULL, NULL, NULL, 'aioveuMallSmsCouponSpu:sms-coupon-spu:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:15:51', '2026-03-13 17:15:51', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2893, 2891, '0,2809,2891', '新增', 'B', NULL, NULL, NULL, 'aioveuMallSmsCouponSpu:sms-coupon-spu:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:16:07', '2026-03-13 17:16:07', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2894, 2891, '0,2809,2891', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallSmsCouponSpu:sms-coupon-spu:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:16:17', '2026-03-13 17:16:17', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2895, 2891, '0,2809,2891', '删除', 'B', NULL, NULL, NULL, 'aioveuMallSmsCouponSpu:sms-coupon-spu:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:16:28', '2026-03-13 17:16:28', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2896, 2809, '0,2809', '优惠券适用的具体分类', 'M', 'SmsCouponSpuCategory', 'sms-coupon-spu-category', 'aioveuMallSmsCouponSpuCategory/sms-coupon-spu-category/index', NULL, 1, 1, 1, 5, 'menu', NULL, '2026-03-13 17:16:56', '2026-03-13 17:16:56', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2897, 2896, '0,2809,2896', '查询', 'B', NULL, NULL, NULL, 'aioveuMallSmsCouponSpuCategory:sms-coupon-spu-category:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:17:08', '2026-03-13 17:17:08', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2898, 2896, '0,2809,2896', '新增', 'B', NULL, NULL, NULL, 'aioveuMallSmsCouponSpuCategory:sms-coupon-spu-category:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:17:22', '2026-03-13 17:17:22', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2899, 2896, '0,2809,2896', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallSmsCouponSpuCategory:sms-coupon-spu-category:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:17:34', '2026-03-13 17:17:34', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2900, 2896, '0,2809,2896', '删除', 'B', NULL, NULL, NULL, 'aioveuMallSmsCouponSpuCategory:sms-coupon-spu-category:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:17:46', '2026-03-13 17:17:46', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2901, 2809, '0,2809', '首页分类配置', 'M', 'SmsHomeCategory', 'sms-home-category', 'aioveuMallSmsHomeCategory/sms-home-category/index', NULL, 1, 1, 1, 6, 'menu', NULL, '2026-03-13 17:18:14', '2026-03-13 17:18:14', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2902, 2901, '0,2809,2901', '查询', 'B', NULL, NULL, NULL, 'aioveuMallSmsHomeCategory:sms-home-category:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:18:30', '2026-03-13 17:18:30', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2903, 2901, '0,2809,2901', '新增', 'B', NULL, NULL, NULL, 'aioveuMallSmsHomeCategory:sms-home-category:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:18:41', '2026-03-13 17:18:41', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2904, 2901, '0,2809,2901', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallSmsHomeCategory:sms-home-category:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:18:52', '2026-03-13 17:18:52', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2905, 2901, '0,2809,2901', '删除', 'B', NULL, NULL, NULL, 'aioveuMallSmsHomeCategory:sms-home-category:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:19:07', '2026-03-13 17:19:07', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2906, 2809, '0,2809', '首页广告配置', 'M', 'SmsHomeAdvert', 'sms-home-advert', 'aioveuMallSmsHomeAdvert/sms-home-advert/index', NULL, 1, 1, 1, 7, 'menu', NULL, '2026-03-13 17:19:34', '2026-03-13 17:19:34', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2907, 2906, '0,2809,2906', '查询', 'B', NULL, NULL, NULL, 'aioveuMallSmsHomeAdvert:sms-home-advert:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:19:46', '2026-03-13 17:19:46', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2908, 2906, '0,2809,2906', '新增', 'B', NULL, NULL, NULL, 'aioveuMallSmsHomeAdvert:sms-home-advert:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:19:59', '2026-03-13 17:19:59', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2909, 2906, '0,2809,2906', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallSmsHomeAdvert:sms-home-advert:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:20:12', '2026-03-13 17:20:12', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2910, 2906, '0,2809,2906', '删除', 'B', NULL, NULL, NULL, 'aioveuMallSmsHomeAdvert:sms-home-advert:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:20:23', '2026-03-13 17:20:23', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2911, 2810, '0,2810', '会员', 'M', 'UmsMember', 'ums-member', 'aioveuMallUmsMember/ums-member/index', NULL, 1, 1, 1, 1, 'menu', NULL, '2026-03-13 17:23:31', '2026-03-13 17:23:31', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2912, 2911, '0,2810,2911', '查询', 'B', NULL, NULL, NULL, 'aioveuMallUmsMember:ums-member:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:23:54', '2026-03-13 17:23:54', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2913, 2911, '0,2810,2911', '新增', 'B', NULL, NULL, NULL, 'aioveuMallUmsMember:ums-member:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:24:07', '2026-03-13 17:24:07', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2914, 2911, '0,2810,2911', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallUmsMember:ums-member:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:24:20', '2026-03-13 17:24:20', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2915, 2911, '0,2810,2911', '删除', 'B', NULL, NULL, NULL, 'aioveuMallUmsMember:ums-member:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:24:37', '2026-03-13 17:24:37', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2916, 2810, '0,2810', '会员收货地址', 'M', 'UmsMemberAddress', 'ums-member-address', 'aioveuMallUmsMemberAddress/ums-member-address/index', NULL, 1, 1, 1, 2, 'menu', NULL, '2026-03-13 17:25:01', '2026-03-13 17:25:01', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2917, 2916, '0,2810,2916', '查询', 'B', NULL, NULL, NULL, 'aioveuMallUmsMemberAddress:ums-member-address:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:25:15', '2026-03-13 17:25:15', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2918, 2916, '0,2810,2916', '新增', 'B', NULL, NULL, NULL, 'aioveuMallUmsMemberAddress:ums-member-address:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:25:29', '2026-03-13 17:25:29', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2919, 2916, '0,2810,2916', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallUmsMemberAddress:ums-member-address:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:25:43', '2026-03-13 17:25:43', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2920, 2916, '0,2810,2916', '删除', 'B', NULL, NULL, NULL, 'aioveuMallUmsMemberAddress:ums-member-address:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:25:57', '2026-03-13 17:25:57', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2921, 2811, '0,2811', '支付订单', 'M', 'PayOrder', 'pay-order', 'aioveuMallPayOrder/pay-order/index', NULL, 1, 1, 1, 1, 'menu', NULL, '2026-03-13 17:26:43', '2026-03-13 17:26:43', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2922, 2921, '0,2811,2921', '查询', 'B', NULL, NULL, NULL, 'aioveuMallPayOrder:pay-order:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:26:59', '2026-03-13 17:26:59', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2923, 2921, '0,2811,2921', '新增', 'B', NULL, NULL, NULL, 'aioveuMallPayOrder:pay-order:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:27:14', '2026-03-13 17:27:14', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2924, 2921, '0,2811,2921', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallPayOrder:pay-order:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:27:27', '2026-03-13 17:27:27', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2925, 2921, '0,2811,2921', '删除', 'B', NULL, NULL, NULL, 'aioveuMallPayOrder:pay-order:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:27:41', '2026-03-13 17:27:41', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2926, 2811, '0,2811', '退款记录', 'M', 'PayRefundRecord', 'pay-refund-record', 'aioveuMallPayRefundRecord/pay-refund-record/index', NULL, 1, 1, 1, 2, 'menu', NULL, '2026-03-13 17:28:06', '2026-03-13 17:28:06', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2927, 2926, '0,2811,2926', '查询', 'B', NULL, NULL, NULL, 'aioveuMallPayRefundRecord:pay-refund-record:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:28:19', '2026-03-13 17:28:19', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2928, 2926, '0,2811,2926', '新增', 'B', NULL, NULL, NULL, 'aioveuMallPayRefundRecord:pay-refund-record:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:28:34', '2026-03-13 17:28:34', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2929, 2926, '0,2811,2926', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallPayRefundRecord:pay-refund-record:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:28:45', '2026-03-13 17:28:45', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2930, 2926, '0,2811,2926', '删除', 'B', NULL, NULL, NULL, 'aioveuMallPayRefundRecord:pay-refund-record:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:28:57', '2026-03-13 17:28:57', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2931, 2811, '0,2811', '支付渠道配置', 'M', 'PayChannelConfig', 'pay-channel-config', 'aioveuMallPayChannelConfig/pay-channel-config/index', NULL, 1, 1, 1, 3, 'menu', NULL, '2026-03-13 17:31:04', '2026-03-13 17:31:04', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2932, 2931, '0,2811,2931', '查询', 'B', NULL, NULL, NULL, 'aioveuMallPayChannelConfig:pay-channel-config:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:31:16', '2026-03-13 17:31:16', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2933, 2931, '0,2811,2931', '新增', 'B', NULL, NULL, NULL, 'aioveuMallPayChannelConfig:pay-channel-config:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:31:27', '2026-03-13 17:31:27', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2934, 2931, '0,2811,2931', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallPayChannelConfig:pay-channel-config:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:31:40', '2026-03-13 17:31:40', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2935, 2931, '0,2811,2931', '删除', 'B', NULL, NULL, NULL, 'aioveuMallPayChannelConfig:pay-channel-config:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:31:51', '2026-03-13 17:31:51', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2936, 2811, '0,2811', '支付对账', 'M', 'PayReconciliation', 'pay-reconciliation', 'aioveuMallPayReconciliation/pay-reconciliation/index', NULL, 1, 1, 1, 4, 'menu', NULL, '2026-03-13 17:32:16', '2026-03-13 17:32:16', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2937, 2936, '0,2811,2936', '查询', 'B', NULL, NULL, NULL, 'aioveuMallPayReconciliation:pay-reconciliation:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:32:28', '2026-03-13 17:32:28', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2938, 2936, '0,2811,2936', '新增', 'B', NULL, NULL, NULL, 'aioveuMallPayReconciliation:pay-reconciliation:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:32:42', '2026-03-13 17:32:42', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2939, 2936, '0,2811,2936', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallPayReconciliation:pay-reconciliation:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:32:53', '2026-03-13 17:32:53', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2940, 2936, '0,2811,2936', '删除', 'B', NULL, NULL, NULL, 'aioveuMallPayReconciliation:pay-reconciliation:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:33:05', '2026-03-13 17:33:05', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2941, 2812, '0,2812', '订单退款申请', 'M', 'RefundOrder', 'refund-order', 'aioveuMallRefundOrder/refund-order/index', NULL, 1, 1, 1, 1, 'menu', NULL, '2026-03-13 17:33:40', '2026-03-13 17:33:40', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2942, 2941, '0,2812,2941', '查询', 'B', NULL, NULL, NULL, 'aioveuMallRefundOrder:refund-order:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:33:53', '2026-03-13 17:33:53', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2943, 2941, '0,2812,2941', '新增', 'B', NULL, NULL, NULL, 'aioveuMallRefundOrder:refund-order:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:34:04', '2026-03-13 17:34:04', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2944, 2941, '0,2812,2941', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallRefundOrder:refund-order:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:34:18', '2026-03-13 17:34:18', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2945, 2941, '0,2812,2941', '删除', 'B', NULL, NULL, NULL, 'aioveuMallRefundOrder:refund-order:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:34:32', '2026-03-13 17:34:32', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2946, 2812, '0,2812', '退款商品明细', 'M', 'RefundItem', 'refund-item', 'aioveuMallRefundItem/refund-item/index', NULL, 1, 1, 1, 2, 'menu', NULL, '2026-03-13 17:34:58', '2026-03-13 17:34:58', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2947, 2946, '0,2812,2946', '查询', 'B', NULL, NULL, NULL, 'aioveuMallRefundItem:refund-item:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:35:09', '2026-03-13 17:35:09', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2948, 2946, '0,2812,2946', '新增', 'B', NULL, NULL, NULL, 'aioveuMallRefundItem:refund-item:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:35:20', '2026-03-13 17:35:20', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2949, 2946, '0,2812,2946', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallRefundItem:refund-item:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:35:31', '2026-03-13 17:35:31', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2950, 2946, '0,2812,2946', '删除', 'B', NULL, NULL, NULL, 'aioveuMallRefundItem:refund-item:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:35:45', '2026-03-13 17:35:45', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2951, 2812, '0,2812', '退款物流信息（用于退货）', 'M', 'RefundDelivery', 'refund-delivery', 'aioveuMallRefundDelivery/refund-delivery/index', NULL, 1, 1, 1, 3, 'menu', NULL, '2026-03-13 17:36:08', '2026-03-13 17:36:08', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2952, 2951, '0,2812,2951', '查询', 'B', NULL, NULL, NULL, 'aioveuMallRefundDelivery:refund-delivery:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:36:20', '2026-03-13 17:36:20', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2953, 2951, '0,2812,2951', '新增', 'B', NULL, NULL, NULL, 'aioveuMallRefundDelivery:refund-delivery:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:36:31', '2026-03-13 17:36:31', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2954, 2951, '0,2812,2951', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallRefundDelivery:refund-delivery:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:36:43', '2026-03-13 17:36:43', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2955, 2951, '0,2812,2951', '删除', 'B', NULL, NULL, NULL, 'aioveuMallRefundDelivery:refund-delivery:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:36:54', '2026-03-13 17:36:54', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2956, 2812, '0,2812', '退款操作记录（用于审计）', 'M', 'RefundOperationLog', 'refund-operation-log', 'aioveuMallRefundOperationLog/refund-operation-log/index', NULL, 1, 1, 1, 4, 'menu', NULL, '2026-03-13 17:40:53', '2026-03-13 17:40:53', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2957, 2956, '0,2812,2956', '查询', 'B', NULL, NULL, NULL, 'aioveuMallRefundOperationLog:refund-operation-log:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:41:39', '2026-03-13 17:41:39', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2958, 2956, '0,2812,2956', '新增', 'B', NULL, NULL, NULL, 'aioveuMallRefundOperationLog:refund-operation-log:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:41:50', '2026-03-13 17:41:50', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2959, 2956, '0,2812,2956', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallRefundOperationLog:refund-operation-log:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:42:08', '2026-03-13 17:42:08', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2960, 2956, '0,2812,2956', '删除', 'B', NULL, NULL, NULL, 'aioveuMallRefundOperationLog:refund-operation-log:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:42:21', '2026-03-13 17:42:21', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2961, 2812, '0,2812', '退款凭证图片', 'M', 'RefundProof', 'refund-proof', 'aioveuMallRefundProof/refund-proof/index', NULL, 1, 1, 1, 5, 'menu', NULL, '2026-03-13 17:42:50', '2026-03-13 17:42:50', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2962, 2961, '0,2812,2961', '查询', 'B', NULL, NULL, NULL, 'aioveuMallRefundProof:refund-proof:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:43:04', '2026-03-13 17:43:04', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2963, 2961, '0,2812,2961', '新增', 'B', NULL, NULL, NULL, 'aioveuMallRefundProof:refund-proof:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:43:17', '2026-03-13 17:43:17', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2964, 2961, '0,2812,2961', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallRefundProof:refund-proof:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:43:32', '2026-03-13 17:43:32', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2965, 2961, '0,2812,2961', '删除', 'B', NULL, NULL, NULL, 'aioveuMallRefundProof:refund-proof:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:43:44', '2026-03-13 17:43:44', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2966, 2812, '0,2812', '退款支付记录', 'M', 'RefundPayment', 'refund-payment', 'aioveuMallRefundPayment/refund-payment/index', NULL, 1, 1, 1, 6, 'menu', NULL, '2026-03-13 17:44:11', '2026-03-13 17:44:11', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2967, 2966, '0,2812,2966', '查询', 'B', NULL, NULL, NULL, 'aioveuMallRefundPayment:refund-payment:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:44:22', '2026-03-13 17:44:22', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2968, 2966, '0,2812,2966', '新增', 'B', NULL, NULL, NULL, 'aioveuMallRefundPayment:refund-payment:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:44:35', '2026-03-13 17:44:35', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2969, 2966, '0,2812,2966', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallRefundPayment:refund-payment:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:44:49', '2026-03-13 17:44:49', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2970, 2966, '0,2812,2966', '删除', 'B', NULL, NULL, NULL, 'aioveuMallRefundPayment:refund-payment:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:45:00', '2026-03-13 17:45:00', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2971, 2812, '0,2812', '退款原因分类', 'M', 'RefundReason', 'refund-reason', 'aioveuMallRefundReason/refund-reason/index', NULL, 1, 1, 1, 7, 'menu', NULL, '2026-03-13 17:45:24', '2026-03-13 17:45:24', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2972, 2971, '0,2812,2971', '查询', 'B', NULL, NULL, NULL, 'aioveuMallRefundReason:refund-reason:query', 0, 1, 1, 1, NULL, NULL, '2026-03-13 17:45:41', '2026-03-13 17:45:41', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2973, 2971, '0,2812,2971', '新增', 'B', NULL, NULL, NULL, 'aioveuMallRefundReason:refund-reason:add', 0, 1, 1, 2, NULL, NULL, '2026-03-13 17:45:56', '2026-03-13 17:45:56', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2974, 2971, '0,2812,2971', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallRefundReason:refund-reason:edit', 0, 1, 1, 3, NULL, NULL, '2026-03-13 17:46:07', '2026-03-13 17:46:07', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2975, 2971, '0,2812,2971', '删除', 'B', NULL, NULL, NULL, 'aioveuMallRefundReason:refund-reason:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-13 17:46:19', '2026-03-13 17:46:19', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2976, 1, '0,1', '前端小程序管理', 'M', 'aioveuMallTenantOauthClientWxApp', 'oauth-client-wx-app', 'aioveuMallTenantOauthClientWxApp/oauth-client-wx-app/index', NULL, 1, 1, 1, 5, 'monitor', NULL, '2026-03-19 18:33:06', '2026-03-19 18:33:06', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2977, 2976, '0,1,2976', '查询', 'B', NULL, NULL, NULL, 'aioveuMallTenantOauthClientWxApp:oauth-client-wx-app:list', 0, 1, 1, 1, NULL, NULL, '2026-03-19 18:34:14', '2026-03-19 18:34:14', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2978, 2976, '0,1,2976', '新增', 'B', NULL, NULL, NULL, 'aioveuMallTenantOauthClientWxApp:oauth-client-wx-app:create', 0, 1, 1, 2, NULL, NULL, '2026-03-19 18:34:31', '2026-03-19 18:34:31', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2979, 2976, '0,1,2976', '修改', 'B', NULL, NULL, NULL, 'aioveuMallTenantOauthClientWxApp:oauth-client-wx-app:update', 0, 1, 1, 3, NULL, NULL, '2026-03-19 18:34:56', '2026-03-19 18:34:56', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2980, 2976, '0,1,2976', '删除', 'B', NULL, NULL, NULL, 'aioveuMallTenantOauthClientWxApp:oauth-client-wx-app:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-19 18:35:10', '2026-03-19 18:35:10', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2981, 1, '0,1', '租户小程序管理', 'M', 'aioveuMallTenantWxApp', 'tenant-wx-app', 'aioveuMallTenantWxApp/tenant-wx-app/index', NULL, 1, 1, 1, 6, 'github', NULL, '2026-03-19 18:36:38', '2026-03-19 18:36:38', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2982, 2981, '0,1,2981', '查询', 'B', NULL, NULL, NULL, 'aioveuMallTenantWxApp:tenant-wx-app:list', 0, 1, 1, 1, NULL, NULL, '2026-03-19 18:37:32', '2026-03-19 18:37:32', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2983, 2981, '0,1,2981', '新增', 'B', NULL, NULL, NULL, 'aioveuMallTenantWxApp:tenant-wx-app:create', 0, 1, 1, 2, NULL, NULL, '2026-03-19 18:37:49', '2026-03-19 18:37:49', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2984, 2981, '0,1,2981', '修改', 'B', NULL, NULL, NULL, 'aioveuMallTenantWxApp:tenant-wx-app:update', 0, 1, 1, 3, NULL, NULL, '2026-03-19 18:38:04', '2026-03-19 18:38:04', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (2985, 2981, '0,1,2981', '删除', 'B', NULL, NULL, NULL, 'aioveuMallTenantWxApp:tenant-wx-app:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-19 18:38:21', '2026-03-19 18:38:21', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3001, 0, '0', '小程序注册管理', 'C', NULL, '/registry', 'Layout', NULL, 1, 1, 1, 2, 'el-icon-HotWater', NULL, '2026-03-28 13:05:32', '2026-03-28 13:05:32', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3002, 3001, '0,3001', '注册租户基本信息', 'M', 'aioveuMallRegistryTenant', 'registry-tenant', 'aioveuMallRegistryTenant/registry-tenant/index', NULL, 1, 1, 1, 1, 'el-icon-GobletFull', NULL, '2026-03-28 13:08:32', '2026-03-28 13:08:32', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3003, 3001, '0,3001', '小程序账号', 'M', 'aioveuMallRegistryAppAccount', 'registry-app-account', 'aioveuMallRegistryAppAccount/registry-app-account/index', NULL, 1, 1, 1, 2, 'el-icon-Food', NULL, '2026-03-28 13:09:50', '2026-03-28 13:09:50', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3004, 3001, '0,3001', '企业资质', 'M', 'aioveuMallRegistryEnterpriseQualification', 'registry-enterprise-qualification', 'aioveuMallRegistryEnterpriseQualification/registry-enterprise-qualification/index', NULL, 1, 1, 1, 3, 'el-icon-Football', NULL, '2026-03-28 13:10:58', '2026-03-28 13:10:58', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3005, 3001, '0,3001', '管理员信息', 'M', 'aioveuMallRegistryAdministratorInfo', 'registry-administrator-info', 'aioveuMallRegistryAdministratorInfo/registry-administrator-info/index', NULL, 1, 1, 1, 4, 'el-icon-ForkSpoon', NULL, '2026-03-28 13:11:52', '2026-03-28 13:11:52', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3006, 3001, '0,3001', '认证记录', 'M', 'aioveuMallRegistryCertification', 'registry-certification', 'aioveuMallRegistryCertification/registry-certification/index', NULL, 1, 1, 1, 5, 'el-icon-Fries', NULL, '2026-03-28 13:12:51', '2026-03-28 13:12:51', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3007, 3001, '0,3001', '认证联系人', 'M', 'aioveuMallRegistryCertificationContact', 'registry-certification-contact', 'aioveuMallRegistryCertificationContact/registry-certification-contact/index', NULL, 1, 1, 1, 6, 'el-icon-GoldMedal', NULL, '2026-03-28 13:13:41', '2026-03-28 13:13:41', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3008, 3001, '0,3001', '发票信息', 'M', 'aioveuMallRegistryInvoiceInfo', 'registry-invoice-info', 'aioveuMallRegistryInvoiceInfo/registry-invoice-info/index', NULL, 1, 1, 1, 7, 'el-icon-GoodsFilled', NULL, '2026-03-28 13:14:36', '2026-03-28 13:14:36', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3009, 3001, '0,3001', '小程序备案记录', 'M', 'aioveuMallRegistryAppFilingRecord', 'registry-app-filing-record', 'aioveuMallRegistryAppFilingRecord/registry-app-filing-record/index', NULL, 1, 1, 1, 8, 'el-icon-Grape', NULL, '2026-03-28 13:15:35', '2026-03-28 13:15:35', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3010, 3001, '0,3001', '操作日志', 'M', 'aioveuMallRegistryOperationLog', 'registry-operation-log', 'aioveuMallRegistryOperationLog/registry-operation-log/index', NULL, 1, 1, 1, 9, 'el-icon-MilkTea', NULL, '2026-03-28 13:16:22', '2026-03-28 13:16:22', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3011, 3002, '0,3001,3002', '查询', 'B', NULL, NULL, NULL, 'aioveuMallRegistryTenant:registry-tenant:list', 0, 1, 1, 1, NULL, NULL, '2026-03-28 13:18:08', '2026-03-28 13:18:08', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3012, 3002, '0,3001,3002', '新增', 'B', NULL, NULL, NULL, 'aioveuMallRegistryTenant:registry-tenant:create', 0, 1, 1, 2, NULL, NULL, '2026-03-28 13:18:24', '2026-03-28 13:18:24', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3013, 3002, '0,3001,3002', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallRegistryTenant:registry-tenant:update', 0, 1, 1, 3, NULL, NULL, '2026-03-28 13:18:40', '2026-03-28 13:18:40', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3014, 3002, '0,3001,3002', '删除', 'B', NULL, NULL, NULL, 'aioveuMallRegistryTenant:registry-tenant:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-28 13:18:55', '2026-03-28 13:18:55', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3015, 3003, '0,3001,3003', '查询', 'B', NULL, NULL, NULL, 'aioveuMallRegistryAppAccount:registry-app-account:list', 0, 1, 1, 1, NULL, NULL, '2026-03-28 13:29:33', '2026-03-28 13:29:33', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3016, 3003, '0,3001,3003', '新增', 'B', NULL, NULL, NULL, 'aioveuMallRegistryAppAccount:registry-app-account:create', 0, 1, 1, 2, NULL, NULL, '2026-03-28 13:29:51', '2026-03-28 13:29:51', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3017, 3003, '0,3001,3003', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallRegistryAppAccount:registry-app-account:update', 0, 1, 1, 3, NULL, NULL, '2026-03-28 13:30:09', '2026-03-28 13:30:09', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3018, 3003, '0,3001,3003', '删除', 'B', NULL, NULL, NULL, 'aioveuMallRegistryAppAccount:registry-app-account:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-28 13:30:24', '2026-03-28 13:30:24', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3019, 3004, '0,3001,3004', '查询', 'B', NULL, NULL, NULL, 'aioveuMallRegistryEnterpriseQualification:registry-enterprise-qualification:list', 0, 1, 1, 1, NULL, NULL, '2026-03-28 13:30:43', '2026-03-28 13:30:43', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3020, 3004, '0,3001,3004', '新增', 'B', NULL, NULL, NULL, 'aioveuMallRegistryEnterpriseQualification:registry-enterprise-qualification:create', 0, 1, 1, 2, NULL, NULL, '2026-03-28 13:31:04', '2026-03-28 13:31:04', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3021, 3004, '0,3001,3004', '编辑', 'B', NULL, NULL, NULL, 'aioveuMallRegistryEnterpriseQualification:registry-enterprise-qualification:update', 0, 1, 1, 3, NULL, NULL, '2026-03-28 13:31:19', '2026-03-28 13:31:19', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3022, 3004, '0,3001,3004', '删除', 'B', NULL, NULL, NULL, 'aioveuMallRegistryEnterpriseQualification:registry-enterprise-qualification:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-28 13:31:33', '2026-03-28 13:31:33', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3023, 3005, '0,3001,3005', '查询', 'B', NULL, NULL, NULL, 'aioveuMallRegistryAdministratorInfo:registry-administrator-info:list', 0, 1, 1, 1, NULL, NULL, '2026-03-28 13:31:50', '2026-03-28 13:31:50', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3024, 3005, '0,3001,3005', '新增', 'B', NULL, NULL, NULL, 'aioveuMallRegistryAdministratorInfo:registry-administrator-info:create', 0, 1, 1, 2, NULL, NULL, '2026-03-28 13:32:11', '2026-03-28 13:32:11', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3025, 3005, '0,3001,3005', '更新', 'B', NULL, NULL, NULL, 'aioveuMallRegistryAdministratorInfo:registry-administrator-info:update', 0, 1, 1, 3, NULL, NULL, '2026-03-28 13:32:25', '2026-03-28 13:32:25', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3026, 3005, '0,3001,3005', '删除', 'B', NULL, NULL, NULL, 'aioveuMallRegistryAdministratorInfo:registry-administrator-info:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-28 13:32:37', '2026-03-28 13:32:37', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3027, 3006, '0,3001,3006', '查询', 'B', NULL, NULL, NULL, 'aioveuMallRegistryCertification:registry-certification:list', 0, 1, 1, 1, NULL, NULL, '2026-03-28 13:32:54', '2026-03-28 13:32:54', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3028, 3006, '0,3001,3006', '新增', 'B', NULL, NULL, NULL, 'aioveuMallRegistryCertification:registry-certification:create', 0, 1, 1, 2, NULL, NULL, '2026-03-28 13:33:07', '2026-03-28 13:33:07', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3029, 3006, '0,3001,3006', '更新', 'B', NULL, NULL, NULL, 'aioveuMallRegistryCertification:registry-certification:update', 0, 1, 1, 3, NULL, NULL, '2026-03-28 13:33:22', '2026-03-28 13:33:22', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3030, 3006, '0,3001,3006', '删除', 'B', NULL, NULL, NULL, 'aioveuMallRegistryCertification:registry-certification:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-28 13:33:34', '2026-03-28 13:33:34', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3031, 3007, '0,3001,3007', '查询', 'B', NULL, NULL, NULL, 'aioveuMallRegistryCertificationContact:registry-certification-contact:list', 0, 1, 1, 1, NULL, NULL, '2026-03-28 13:33:49', '2026-03-28 13:33:49', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3032, 3007, '0,3001,3007', '新增', 'B', NULL, NULL, NULL, 'aioveuMallRegistryCertificationContact:registry-certification-contact:create', 0, 1, 1, 2, NULL, NULL, '2026-03-28 13:34:02', '2026-03-28 13:34:02', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3033, 3007, '0,3001,3007', '更新', 'B', NULL, NULL, NULL, 'aioveuMallRegistryCertificationContact:registry-certification-contact:update', 0, 1, 1, 3, NULL, NULL, '2026-03-28 13:34:14', '2026-03-28 13:34:14', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3034, 3007, '0,3001,3007', '删除', 'B', NULL, NULL, NULL, 'aioveuMallRegistryCertificationContact:registry-certification-contact:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-28 13:34:26', '2026-03-28 13:34:26', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3035, 3008, '0,3001,3008', '查询', 'B', NULL, NULL, NULL, 'aioveuMallRegistryInvoiceInfo:registry-invoice-info:list', 0, 1, 1, 1, NULL, NULL, '2026-03-28 13:34:41', '2026-03-28 13:34:41', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3036, 3008, '0,3001,3008', '新增', 'B', NULL, NULL, NULL, 'aioveuMallRegistryInvoiceInfo:registry-invoice-info:create', 0, 1, 1, 2, NULL, NULL, '2026-03-28 13:34:55', '2026-03-28 13:34:55', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3037, 3008, '0,3001,3008', '更新', 'B', NULL, NULL, NULL, 'aioveuMallRegistryInvoiceInfo:registry-invoice-info:update', 0, 1, 1, 3, NULL, NULL, '2026-03-28 13:35:12', '2026-03-28 13:35:12', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3038, 3008, '0,3001,3008', '删除', 'B', NULL, NULL, NULL, 'aioveuMallRegistryInvoiceInfo:registry-invoice-info:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-28 13:35:24', '2026-03-28 13:35:24', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3039, 3009, '0,3001,3009', '查询', 'B', NULL, NULL, NULL, 'aioveuMallRegistryAppFilingRecord:registry-app-filing-record:list', 0, 1, 1, 1, NULL, NULL, '2026-03-28 13:36:06', '2026-03-28 13:36:06', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3040, 3009, '0,3001,3009', '新增', 'B', NULL, NULL, NULL, 'aioveuMallRegistryAppFilingRecord:registry-app-filing-record:create', 0, 1, 1, 2, NULL, NULL, '2026-03-28 13:36:22', '2026-03-28 13:36:22', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3041, 3009, '0,3001,3009', '更新', 'B', NULL, NULL, NULL, 'aioveuMallRegistryAppFilingRecord:registry-app-filing-record:update', 0, 1, 1, 3, NULL, NULL, '2026-03-28 13:36:34', '2026-03-28 13:36:34', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3042, 3009, '0,3001,3009', '删除', 'B', NULL, NULL, NULL, 'aioveuMallRegistryAppFilingRecord:registry-app-filing-record:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-28 13:36:46', '2026-03-28 13:36:46', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3043, 3010, '0,3001,3010', '查询', 'B', NULL, NULL, NULL, 'aioveuMallRegistryOperationLog:registry-operation-log:list', 0, 1, 1, 1, NULL, NULL, '2026-03-28 13:39:58', '2026-03-28 13:39:58', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3044, 3010, '0,3001,3010', '新增', 'B', NULL, NULL, NULL, 'aioveuMallRegistryOperationLog:registry-operation-log:create', 0, 1, 1, 2, NULL, NULL, '2026-03-28 13:40:12', '2026-03-28 13:40:12', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3045, 3010, '0,3001,3010', '更新', 'B', NULL, NULL, NULL, 'aioveuMallRegistryOperationLog:registry-operation-log:update', 0, 1, 1, 3, NULL, NULL, '2026-03-28 13:40:23', '2026-03-28 13:40:23', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3046, 3010, '0,3001,3010', '删除', 'B', NULL, NULL, NULL, 'aioveuMallRegistryOperationLog:registry-operation-log:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-28 13:40:45', '2026-03-28 13:40:45', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3047, 0, '0', '支付配置', 'C', NULL, '/payConfig', 'Layout', NULL, 1, 1, 1, 3, 'el-icon-ColdDrink', NULL, '2026-03-28 17:36:05', '2026-03-28 17:36:05', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3048, 3047, '0,3047', '支付配置主表', 'M', 'aioveuMallPayConfig', 'pay-config', 'aioveuMallPayConfig/pay-config/index', NULL, 1, 1, 1, 1, 'el-icon-Headset', NULL, '2026-03-28 17:37:00', '2026-03-28 17:37:00', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3049, 3047, '0,3047', '微信支付配置', 'M', 'aioveuMallPayConfigWechat', 'pay-config-wechat', 'aioveuMallPayConfigWechat/pay-config-wechat/index', NULL, 1, 1, 1, 2, 'el-icon-Umbrella', NULL, '2026-03-28 17:37:51', '2026-03-28 17:37:51', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3050, 3047, '0,3047', '模拟支付配置', 'M', 'aioveuMallPayConfigDummy', 'pay-config-dummy', 'aioveuMallPayConfigDummy/pay-config-dummy/index', NULL, 1, 1, 1, 3, 'el-icon-Trophy', NULL, '2026-03-28 17:47:15', '2026-03-28 17:47:15', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3051, 3047, '0,3047', '支付宝支付配置', 'M', 'aioveuMallPayConfigAlipay', 'pay-config-alipay', 'aioveuMallPayConfigAlipay/pay-config-alipay/index', NULL, 1, 1, 1, 4, 'el-icon-VideoCamera', NULL, '2026-03-28 17:47:57', '2026-03-28 17:47:57', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3052, 3048, '0,3047,3048', '查询', 'B', NULL, NULL, NULL, 'aioveuMallPayConfig:pay-config:list', 0, 1, 1, 1, NULL, NULL, '2026-03-28 17:48:26', '2026-03-28 17:48:26', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3053, 3048, '0,3047,3048', '新增', 'B', NULL, NULL, NULL, 'aioveuMallPayConfig:pay-config:create', 0, 1, 1, 2, NULL, NULL, '2026-03-28 17:48:38', '2026-03-28 17:48:38', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3054, 3048, '0,3047,3048', '更新', 'B', NULL, NULL, NULL, 'aioveuMallPayConfig:pay-config:update', 0, 1, 1, 3, NULL, NULL, '2026-03-28 17:48:52', '2026-03-28 17:48:52', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3055, 3048, '0,3047,3048', '删除', 'B', NULL, NULL, NULL, 'aioveuMallPayConfig:pay-config:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-28 17:49:03', '2026-03-28 17:49:03', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3056, 3049, '0,3047,3049', '查询', 'B', NULL, NULL, NULL, 'aioveuMallPayConfigWechat:pay-config-wechat:list', 0, 1, 1, 1, NULL, NULL, '2026-03-28 17:49:20', '2026-03-28 17:49:20', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3057, 3049, '0,3047,3049', '新增', 'B', NULL, NULL, NULL, 'aioveuMallPayConfigWechat:pay-config-wechat:create', 0, 1, 1, 2, NULL, NULL, '2026-03-28 17:49:32', '2026-03-28 17:49:32', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3058, 3049, '0,3047,3049', '更新', 'B', NULL, NULL, NULL, 'aioveuMallPayConfigWechat:pay-config-wechat:update', 0, 1, 1, 3, NULL, NULL, '2026-03-28 17:49:43', '2026-03-28 17:49:43', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3059, 3049, '0,3047,3049', '删除', 'B', NULL, NULL, NULL, 'aioveuMallPayConfigWechat:pay-config-wechat:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-28 17:49:55', '2026-03-28 17:49:55', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3060, 3050, '0,3047,3050', '查询', 'B', NULL, NULL, NULL, 'aioveuMallPayConfigDummy:pay-config-dummy:list', 0, 1, 1, 1, NULL, NULL, '2026-03-28 17:50:09', '2026-03-28 17:50:09', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3061, 3050, '0,3047,3050', '新增', 'B', NULL, NULL, NULL, 'aioveuMallPayConfigDummy:pay-config-dummy:create', 0, 1, 1, 2, NULL, NULL, '2026-03-28 17:50:20', '2026-03-28 17:50:20', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3062, 3050, '0,3047,3050', '更新', 'B', NULL, NULL, NULL, 'aioveuMallPayConfigDummy:pay-config-dummy:update', 0, 1, 1, 3, NULL, NULL, '2026-03-28 17:50:30', '2026-03-28 17:50:30', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3063, 3050, '0,3047,3050', '删除', 'B', NULL, NULL, NULL, 'aioveuMallPayConfigDummy:pay-config-dummy:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-28 17:50:41', '2026-03-28 17:50:41', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3064, 3051, '0,3047,3051', '查询', 'B', NULL, NULL, NULL, 'aioveuMallPayConfigAlipay:pay-config-alipay:list', 0, 1, 1, 1, NULL, NULL, '2026-03-28 17:50:56', '2026-03-28 17:50:56', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3065, 3051, '0,3047,3051', '新增', 'B', NULL, NULL, NULL, 'aioveuMallPayConfigAlipay:pay-config-alipay:create', 0, 1, 1, 2, NULL, NULL, '2026-03-28 17:51:05', '2026-03-28 17:51:05', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3066, 3051, '0,3047,3051', '更新', 'B', NULL, NULL, NULL, 'aioveuMallPayConfigAlipay:pay-config-alipay:update', 0, 1, 1, 3, NULL, NULL, '2026-03-28 17:51:15', '2026-03-28 17:51:15', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3067, 3051, '0,3047,3051', '删除', 'B', NULL, NULL, NULL, 'aioveuMallPayConfigAlipay:pay-config-alipay:delete', 0, 1, 1, 4, NULL, NULL, '2026-03-28 17:51:29', '2026-03-28 17:51:29', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3068, 0, '0', '租户小程序管理', 'C', NULL, '/manager', 'Layout', NULL, 1, 1, 1, 4, 'el-icon-Coin', NULL, '2026-04-03 17:46:22', '2026-04-03 17:46:22', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3069, 3068, '0,3068', '管理端小程序菜单分类', 'M', 'aioveuMallManagerMenuCategory', 'manager-menu-category', 'aioveuMallManagerMenuCategory/manager-menu-category/index', NULL, 1, 1, 1, 1, 'el-icon-DataAnalysis', NULL, '2026-04-03 17:47:52', '2026-04-03 17:49:05', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3070, 3068, '0,3068', '管理端小程序菜单项', 'M', 'aioveuMallManagerMenuCategoryItem', 'manager-menu-category-item', 'aioveuMallManagerMenuCategoryItem/manager-menu-category-item/index', NULL, 1, 1, 1, 2, 'el-icon-DataBoard', NULL, '2026-04-03 17:48:56', '2026-04-03 17:48:56', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3071, 3069, '0,3068,3069', '查询', 'B', NULL, NULL, NULL, 'aioveuMallManagerMenuCategory:manager-menu-category:list', 0, 1, 1, 1, NULL, NULL, '2026-04-03 17:49:31', '2026-04-03 17:49:31', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3072, 3069, '0,3068,3069', '新增', 'B', NULL, NULL, NULL, 'aioveuMallManagerMenuCategory:manager-menu-category:create', 0, 1, 1, 2, NULL, NULL, '2026-04-03 17:49:41', '2026-04-03 17:49:41', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3073, 3069, '0,3068,3069', '更新', 'B', NULL, NULL, NULL, 'aioveuMallManagerMenuCategory:manager-menu-category:update', 0, 1, 1, 3, NULL, NULL, '2026-04-03 17:49:53', '2026-04-03 17:49:53', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3074, 3069, '0,3068,3069', '删除', 'B', NULL, NULL, NULL, 'aioveuMallManagerMenuCategory:manager-menu-category:delete', 0, 1, 1, 4, NULL, NULL, '2026-04-03 17:50:06', '2026-04-03 17:50:06', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3075, 3070, '0,3068,3070', '查询', 'B', NULL, NULL, NULL, 'aioveuMallManagerMenuCategoryItem:manager-menu-category-item:list', 0, 1, 1, 1, NULL, NULL, '2026-04-03 17:50:22', '2026-04-03 17:50:22', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3076, 3070, '0,3068,3070', '新增', 'B', NULL, NULL, NULL, 'aioveuMallManagerMenuCategoryItem:manager-menu-category-item:create', 0, 1, 1, 2, NULL, NULL, '2026-04-03 17:50:32', '2026-04-03 17:50:32', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3077, 3070, '0,3068,3070', '更新', 'B', NULL, NULL, NULL, 'aioveuMallManagerMenuCategoryItem:manager-menu-category-item:update', 0, 1, 1, 3, NULL, NULL, '2026-04-03 17:50:45', '2026-04-03 17:50:45', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3078, 3070, '0,3068,3070', '删除', 'B', NULL, NULL, NULL, 'aioveuMallManagerMenuCategoryItem:manager-menu-category-item:delete', 0, 1, 1, 4, NULL, NULL, '2026-04-03 17:50:56', '2026-04-03 17:50:56', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3079, 3068, '0,3068', '管理端app首页分类配置', 'M', 'aioveuMallManagerMenuHomeCategory', 'manager-menu-home-category', 'aioveuMallManagerMenuHomeCategory/manager-menu-home-category/index', NULL, 1, 1, 1, 3, 'el-icon-Edit', NULL, '2026-04-04 14:38:03', '2026-04-04 14:38:03', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3080, 3079, '0,3068,3079', '查询', 'B', NULL, NULL, NULL, 'aioveuMallManagerMenuHomeCategory:manager-menu-home-category:list', 0, 1, 1, 1, NULL, NULL, '2026-04-04 14:38:37', '2026-04-04 14:38:37', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3081, 3079, '0,3068,3079', '新增', 'B', NULL, NULL, NULL, 'aioveuMallManagerMenuHomeCategory:manager-menu-home-category:create', 0, 1, 1, 2, NULL, NULL, '2026-04-04 14:38:50', '2026-04-04 14:38:50', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3082, 3079, '0,3068,3079', '更新', 'B', NULL, NULL, NULL, 'aioveuMallManagerMenuHomeCategory:manager-menu-home-category:update', 0, 1, 1, 3, NULL, NULL, '2026-04-04 14:39:04', '2026-04-04 14:39:04', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3083, 3079, '0,3068,3079', '删除', 'B', NULL, NULL, NULL, 'aioveuMallManagerMenuHomeCategory:manager-menu-home-category:delete', 0, 1, 1, 4, NULL, NULL, '2026-04-04 14:39:16', '2026-04-04 14:39:16', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3084, 3068, '0,3068', '管理端app首页滚播栏', 'M', 'aioveuMallManagerMenuHomeBanner', 'manager-menu-home-banner', 'aioveuMallManagerMenuHomeBanner/manager-menu-home-banner/index', NULL, 1, 1, 1, 4, 'el-icon-Coffee', NULL, '2026-04-04 15:51:40', '2026-04-04 15:51:40', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3085, 3084, '0,3068,3084', '查询', 'B', NULL, NULL, NULL, 'aioveuMallManagerMenuHomeBanner:manager-menu-home-banner:list', 0, 1, 1, 1, NULL, NULL, '2026-04-04 15:52:06', '2026-04-04 15:52:06', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3086, 3084, '0,3068,3084', '新增', 'B', NULL, NULL, NULL, 'aioveuMallManagerMenuHomeBanner:manager-menu-home-banner:create', 0, 1, 1, 2, NULL, NULL, '2026-04-04 15:52:15', '2026-04-04 15:52:15', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3087, 3084, '0,3068,3084', '更新', 'B', NULL, NULL, NULL, 'aioveuMallManagerMenuHomeBanner:manager-menu-home-banner:update', 0, 1, 1, 3, NULL, NULL, '2026-04-04 15:52:27', '2026-04-04 15:52:27', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3088, 3084, '0,3068,3084', '删除', 'B', NULL, NULL, NULL, 'aioveuMallManagerMenuHomeBanner:manager-menu-home-banner:delete', 0, 1, 1, 4, NULL, NULL, '2026-04-04 15:52:41', '2026-04-04 15:52:41', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3089, 0, '0', ' MQ消息队列管理', 'C', NULL, '/mq', 'Layout', NULL, 0, 1, 1, 5, 'el-icon-Cpu', NULL, '2026-05-11 17:35:41', '2026-05-11 17:35:41', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3090, 3089, '0,3089', 'Pay', 'C', NULL, 'pay', 'Layout', NULL, 0, 1, 1, 1, 'el-icon-Files', NULL, '2026-05-11 17:36:29', '2026-05-11 17:36:29', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3091, 3089, '0,3089', 'Oms', 'C', NULL, 'oms', 'Layout', NULL, 0, 1, 1, 2, 'el-icon-Files', NULL, '2026-05-11 17:36:55', '2026-05-11 17:36:55', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3092, 3090, '0,3089,3090', 'MQ消息发送记录', 'M', 'aioveuMallPayMqSendRecord', 'mq-send-record', 'aioveuMallPayMqSendRecord/mq-send-record/index', NULL, 1, 1, 1, 1, 'el-icon-Cloudy', NULL, '2026-05-11 17:38:51', '2026-05-11 17:52:47', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3093, 3090, '0,3089,3090', 'MQ补偿任务', 'M', 'aioveuMallPayMqCompensationTask', 'mq-compensation-task', 'aioveuMallPayMqCompensationTask/mq-compensation-task/index', NULL, 1, 1, 1, 2, 'el-icon-Coffee', NULL, '2026-05-11 17:39:40', '2026-05-11 17:39:40', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3094, 3091, '0,3089,3091', 'MQ消息消费记录', 'M', 'aioveuMallOmsMqConsumeRecord', 'mq-consume-record', 'aioveuMallOmsMqConsumeRecord/mq-consume-record/index', NULL, 1, 1, 1, 1, 'el-icon-Cloudy', NULL, '2026-05-11 17:42:12', '2026-05-11 17:42:12', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3095, 3091, '0,3089,3091', 'MQ死信队列', 'M', 'aioveuMallOmsMqDeadLetter', 'mq-dead-letter', 'aioveuMallOmsMqDeadLetter/mq-dead-letter/index', NULL, 1, 1, 1, 2, 'el-icon-Coffee', NULL, '2026-05-11 17:42:59', '2026-05-11 17:42:59', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3096, 3091, '0,3089,3091', 'MQ消费幂等性', 'M', 'aioveuMallOmsMqConsumeIdempotent', 'mq-consume-idempotent', 'aioveuMallOmsMqConsumeIdempotent/mq-consume-idempotent/index', NULL, 1, 1, 1, 3, 'el-icon-CoffeeCup', NULL, '2026-05-11 17:43:46', '2026-05-11 17:43:46', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3097, 3092, '0,3089,3090,3092', '查询', 'B', NULL, NULL, NULL, 'aioveuMallPay:mq-send-record:list', 0, 1, 1, 1, NULL, NULL, '2026-05-11 17:44:28', '2026-05-11 17:44:28', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3098, 3092, '0,3089,3090,3092', '新增', 'B', NULL, NULL, NULL, 'aioveuMallPay:mq-send-record:create', 0, 1, 1, 2, NULL, NULL, '2026-05-11 17:44:44', '2026-05-11 17:44:44', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3099, 3092, '0,3089,3090,3092', '更新', 'B', NULL, NULL, NULL, 'aioveuMallPay:mq-send-record:update', 0, 1, 1, 3, NULL, NULL, '2026-05-11 17:45:17', '2026-05-11 17:45:17', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3100, 3092, '0,3089,3090,3092', '删除', 'B', NULL, NULL, NULL, 'aioveuMallPay:mq-send-record:delete', 0, 1, 1, 4, NULL, NULL, '2026-05-11 17:45:34', '2026-05-11 17:45:34', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3101, 3093, '0,3089,3090,3093', '查询', 'B', NULL, NULL, NULL, 'aioveuMallPayMqCompensationTask:mq-compensation-task:list', 0, 1, 1, 1, NULL, NULL, '2026-05-11 17:45:49', '2026-05-11 17:45:49', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3102, 3093, '0,3089,3090,3093', '新增', 'B', NULL, NULL, NULL, 'aioveuMallPayMqCompensationTask:mq-compensation-task:create', 0, 1, 1, 2, NULL, NULL, '2026-05-11 17:46:02', '2026-05-11 17:46:02', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3103, 3093, '0,3089,3090,3093', '更新', 'B', NULL, NULL, NULL, 'aioveuMallPayMqCompensationTask:mq-compensation-task:update', 0, 1, 1, 3, NULL, NULL, '2026-05-11 17:46:16', '2026-05-11 17:46:16', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3104, 3093, '0,3089,3090,3093', '删除', 'B', NULL, NULL, NULL, 'aioveuMallPayMqCompensationTask:mq-compensation-task:delete', 0, 1, 1, 4, NULL, NULL, '2026-05-11 17:46:29', '2026-05-11 17:46:29', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3105, 3094, '0,3089,3091,3094', '查询', 'B', NULL, NULL, NULL, 'aioveuMallOmsMqConsumeRecord:mq-consume-record:list', 0, 1, 1, 1, NULL, NULL, '2026-05-11 17:46:51', '2026-05-11 17:46:51', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3106, 3094, '0,3089,3091,3094', '新增', 'B', NULL, NULL, NULL, 'aioveuMallOmsMqConsumeRecord:mq-consume-record:create', 0, 1, 1, 2, NULL, NULL, '2026-05-11 17:47:05', '2026-05-11 17:47:05', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3107, 3094, '0,3089,3091,3094', '更新', 'B', NULL, NULL, NULL, 'aioveuMallOmsMqConsumeRecord:mq-consume-record:update', 0, 1, 1, 3, NULL, NULL, '2026-05-11 17:47:18', '2026-05-11 17:47:18', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3108, 3094, '0,3089,3091,3094', '删除', 'B', NULL, NULL, NULL, 'aioveuMallOmsMqConsumeRecord:mq-consume-record:delete', 0, 1, 1, 4, NULL, NULL, '2026-05-11 17:47:29', '2026-05-11 17:47:29', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3109, 3095, '0,3089,3091,3095', '查询', 'B', NULL, NULL, NULL, 'aioveuMallOmsMqDeadLetter:mq-dead-letter:list', 0, 1, 1, 1, NULL, NULL, '2026-05-11 17:47:44', '2026-05-11 17:47:44', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3110, 3095, '0,3089,3091,3095', '新增', 'B', NULL, NULL, NULL, 'aioveuMallOmsMqDeadLetter:mq-dead-letter:create', 0, 1, 1, 2, NULL, NULL, '2026-05-11 17:47:56', '2026-05-11 17:47:56', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3111, 3095, '0,3089,3091,3095', '更新', 'B', NULL, NULL, NULL, 'aioveuMallOmsMqDeadLetter:mq-dead-letter:update', 0, 1, 1, 3, NULL, NULL, '2026-05-11 17:48:09', '2026-05-11 17:48:09', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3112, 3095, '0,3089,3091,3095', '删除', 'B', NULL, NULL, NULL, 'aioveuMallOmsMqDeadLetter:mq-dead-letter:delete', 0, 1, 1, 4, NULL, NULL, '2026-05-11 17:48:22', '2026-05-11 17:48:22', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3113, 3096, '0,3089,3091,3096', '查询', 'B', NULL, NULL, NULL, 'aioveuMallOmsMqConsumeIdempotent:mq-consume-idempotent:list', 0, 1, 1, 1, NULL, NULL, '2026-05-11 17:48:37', '2026-05-11 17:48:37', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3114, 3096, '0,3089,3091,3096', '新增', 'B', NULL, NULL, NULL, 'aioveuMallOmsMqConsumeIdempotent:mq-consume-idempotent:create', 0, 1, 1, 2, NULL, NULL, '2026-05-11 17:48:52', '2026-05-11 17:48:52', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3115, 3096, '0,3089,3091,3096', '更新', 'B', NULL, NULL, NULL, 'aioveuMallOmsMqConsumeIdempotent:mq-consume-idempotent:update', 0, 1, 1, 3, NULL, NULL, '2026-05-11 17:49:04', '2026-05-11 17:49:04', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3116, 3096, '0,3089,3091,3096', '删除', 'B', NULL, NULL, NULL, 'aioveuMallOmsMqConsumeIdempotent:mq-consume-idempotent:delete', 0, 1, 1, 4, NULL, NULL, '2026-05-11 17:49:17', '2026-05-11 17:49:17', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3117, 3090, '0,3089,3090', '发送支付成功信息', 'M', 'aioveuMallPayMqSendMessage', 'mq-send-message', 'aioveuMallPayMqSendMessage/mq-send-message/index', NULL, 1, 1, 1, 3, 'el-icon-ChromeFilled', NULL, '2026-05-21 11:52:47', '2026-05-21 11:52:47', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3118, 3117, '0,3089,3090,3117', '查询', 'B', NULL, NULL, NULL, 'aioveuMallPay:mq-send-record:list', 0, 1, 1, 1, NULL, NULL, '2026-05-21 11:54:51', '2026-05-21 11:54:51', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3119, 0, '0', '支付回调管理', 'C', NULL, '/payCallback', 'Layout', NULL, 1, 1, 1, 7, 'backtop', NULL, '2026-05-29 18:21:56', '2026-05-29 18:21:56', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3120, 3119, '0,3119', '支付回调记录', 'M', 'aioveuMallPayCallbackRecord', 'pay-callback-record', 'aioveuMallPayCallbackRecord/pay-callback-record/index', NULL, 1, 1, 1, 1, 'el-icon-AlarmClock', NULL, '2026-05-29 18:23:07', '2026-05-29 18:23:07', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3121, 3120, '0,3119,3120', '查询', 'B', NULL, NULL, NULL, 'aioveuMallPayCallbackRecord:pay-callback-record:list', 0, 1, 1, 1, NULL, NULL, '2026-05-29 18:23:33', '2026-05-29 18:23:33', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3122, 3120, '0,3119,3120', '新增', 'B', NULL, NULL, NULL, 'aioveuMallPayCallbackRecord:pay-callback-record:create', 0, 1, 1, 2, NULL, NULL, '2026-05-29 18:23:48', '2026-05-29 18:23:48', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3123, 3120, '0,3119,3120', '更新', 'B', NULL, NULL, NULL, 'aioveuMallPayCallbackRecord:pay-callback-record:update', 0, 1, 1, 3, NULL, NULL, '2026-05-29 18:24:02', '2026-05-29 18:24:02', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3124, 3120, '0,3119,3120', '删除', 'B', NULL, NULL, NULL, 'aioveuMallPayCallbackRecord:pay-callback-record:delete', 0, 1, 1, 4, NULL, NULL, '2026-05-29 18:24:15', '2026-05-29 18:24:15', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3125, 0, '0', 'OAuth2管理', 'C', NULL, '/OAuth2', 'Layout', NULL, 1, 1, 1, 2, 'cnblogs', NULL, '2026-06-11 18:24:32', '2026-06-11 18:24:32', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3126, 3125, '0,3125', 'OAuth2授权信息', 'M', 'aioveuMallAuthOauth2Authorization', 'oauth2-authorization', 'aioveuMallAuthOauth2Authorization/oauth2-authorization/index', NULL, 1, 1, 1, 1, 'file', NULL, '2026-06-11 18:26:12', '2026-06-11 18:26:29', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3127, 3125, '0,3125', 'OAuth2授权同意', 'M', 'aioveuMallAuthOauth2AuthorizationConsent', 'oauth2-authorization-consent', 'aioveuMallAuthOauth2AuthorizationConsent/oauth2-authorization-consent/index', NULL, 1, 1, 1, 2, 'file', NULL, '2026-06-11 18:26:55', '2026-06-11 18:26:55', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3128, 3125, '0,3125', 'OAuth2注册客户端', 'M', 'aioveuMallAuthOauth2RegisteredClient', 'oauth2-registered-client', 'aioveuMallAuthOauth2RegisteredClient/oauth2-registered-client/index', NULL, 1, 1, 1, 3, 'file', NULL, '2026-06-11 18:27:18', '2026-06-11 18:27:18', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3129, 3125, '0,3125', 'OAuth2客户端状态管理', 'M', 'aioveuMallAuthOauth2RegisteredClientBiz', 'oauth2-registered-client-biz', 'aioveuMallAuthOauth2RegisteredClientBiz/oauth2-registered-client-biz/index', NULL, 1, 1, 1, 4, 'el-icon-Aim', NULL, '2026-06-11 18:28:17', '2026-06-11 18:35:40', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3130, 3126, '0,3125,3126', '查询', 'B', NULL, NULL, NULL, 'aioveuMallAuthOauth2Authorization:oauth2-authorization:list', 0, 1, 1, 1, NULL, NULL, '2026-06-11 18:30:32', '2026-06-11 18:30:32', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3131, 3126, '0,3125,3126', '新增', 'B', NULL, NULL, NULL, 'aioveuMallAuthOauth2Authorization:oauth2-authorization:create', 0, 1, 1, 2, NULL, NULL, '2026-06-11 18:30:43', '2026-06-11 18:30:43', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3132, 3126, '0,3125,3126', '修改', 'B', NULL, NULL, NULL, 'aioveuMallAuthOauth2Authorization:oauth2-authorization:update', 0, 1, 1, 3, NULL, NULL, '2026-06-11 18:30:54', '2026-06-11 18:30:54', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3133, 3126, '0,3125,3126', '删除', 'B', NULL, NULL, NULL, 'aioveuMallAuthOauth2Authorization:oauth2-authorization:delete', 0, 1, 1, 4, NULL, NULL, '2026-06-11 18:31:07', '2026-06-11 18:31:07', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3134, 3127, '0,3125,3127', '查询', 'B', NULL, NULL, NULL, 'aioveuMallAuthOauth2AuthorizationConsent:oauth2-authorization-consent:list', 0, 1, 1, 1, NULL, NULL, '2026-06-11 18:31:21', '2026-06-11 18:31:21', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3135, 3127, '0,3125,3127', '新增', 'B', NULL, NULL, NULL, 'aioveuMallAuthOauth2AuthorizationConsent:oauth2-authorization-consent:create', 0, 1, 1, 2, NULL, NULL, '2026-06-11 18:31:33', '2026-06-11 18:31:33', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3136, 3127, '0,3125,3127', '修改', 'B', NULL, NULL, NULL, 'aioveuMallAuthOauth2AuthorizationConsent:oauth2-authorization-consent:update', 0, 1, 1, 3, NULL, NULL, '2026-06-11 18:31:44', '2026-06-11 18:31:44', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3137, 3127, '0,3125,3127', '删除', 'B', NULL, NULL, NULL, 'aioveuMallAuthOauth2AuthorizationConsent:oauth2-authorization-consent:delete', 0, 1, 1, 4, NULL, NULL, '2026-06-11 18:31:58', '2026-06-11 18:31:58', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3138, 3128, '0,3125,3128', '查询', 'B', NULL, NULL, NULL, 'aioveuMallAuthOauth2RegisteredClient:oauth2-registered-client:list', 0, 1, 1, 1, NULL, NULL, '2026-06-11 18:32:13', '2026-06-11 18:32:13', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3139, 3128, '0,3125,3128', '新增', 'B', NULL, NULL, NULL, 'aioveuMallAuthOauth2RegisteredClient:oauth2-registered-client:create', 0, 1, 1, 2, NULL, NULL, '2026-06-11 18:32:24', '2026-06-11 18:32:24', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3140, 3128, '0,3125,3128', '修改', 'B', NULL, NULL, NULL, 'aioveuMallAuthOauth2RegisteredClient:oauth2-registered-client:update', 0, 1, 1, 3, NULL, NULL, '2026-06-11 18:32:34', '2026-06-11 18:32:34', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3141, 3128, '0,3125,3128', '删除', 'B', NULL, NULL, NULL, 'aioveuMallAuthOauth2RegisteredClient:oauth2-registered-client:delete', 0, 1, 1, 4, NULL, NULL, '2026-06-11 18:32:45', '2026-06-11 18:32:45', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3142, 3129, '0,3125,3129', '查询', 'B', NULL, NULL, NULL, 'aioveuMallAuthOauth2RegisteredClientBiz:oauth2-registered-client-biz:list', 0, 1, 1, 1, NULL, NULL, '2026-06-11 18:33:08', '2026-06-11 18:33:08', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3143, 3129, '0,3125,3129', '新增', 'B', NULL, NULL, NULL, 'aioveuMallAuthOauth2RegisteredClientBiz:oauth2-registered-client-biz:create', 0, 1, 1, 2, NULL, NULL, '2026-06-11 18:33:27', '2026-06-11 18:33:27', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3144, 3129, '0,3125,3129', '修改', 'B', NULL, NULL, NULL, 'aioveuMallAuthOauth2RegisteredClientBiz:oauth2-registered-client-biz:update', 0, 1, 1, 3, NULL, NULL, '2026-06-11 18:33:42', '2026-06-11 18:33:42', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3145, 3129, '0,3125,3129', '删除', 'B', NULL, NULL, NULL, 'aioveuMallAuthOauth2RegisteredClientBiz:oauth2-registered-client-biz:delete', 0, 1, 1, 4, NULL, NULL, '2026-06-11 18:33:59', '2026-06-11 18:33:59', NULL, 1);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3146, 2807, '0,2807', '订单导出任务管理', 'M', 'aioveuMallOmsOrderExportTask', 'oms-order-export-task', 'aioveuMallOmsOrderExportTask/oms-order-export-task/index', NULL, 1, 1, 1, 7, 'el-icon-Select', NULL, '2026-06-12 18:44:14', '2026-06-12 18:44:14', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3147, 3146, '0,2807,3146', '查询', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderExportTask:oms-order-export-task:list', 0, 1, 1, 1, NULL, NULL, '2026-06-12 18:44:35', '2026-06-12 18:44:35', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3148, 3146, '0,2807,3146', '新增', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderExportTask:oms-order-export-task:create', 0, 1, 1, 2, NULL, NULL, '2026-06-12 18:44:51', '2026-06-12 18:44:51', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3149, 3146, '0,2807,3146', '修改', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderExportTask:oms-order-export-task:update', 0, 1, 1, 3, NULL, NULL, '2026-06-12 18:45:12', '2026-06-12 18:45:12', NULL, 2);
INSERT INTO `sys_menu` (`id`, `parent_id`, `tree_path`, `name`, `type`, `route_name`, `route_path`, `component`, `perm`, `always_show`, `keep_alive`, `visible`, `sort`, `icon`, `redirect`, `create_time`, `update_time`, `params`, `scope`) VALUES (3150, 3146, '0,2807,3146', '删除', 'B', NULL, NULL, NULL, 'aioveuMallOmsOrderExportTask:oms-order-export-task:delete', 0, 1, 1, 4, NULL, NULL, '2026-06-12 18:45:24', '2026-06-12 18:45:24', NULL, 2);
COMMIT;

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tenant_id` bigint DEFAULT '0' COMMENT '租户ID',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '通知标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '通知内容',
  `type` tinyint NOT NULL COMMENT '通知类型（关联字典编码：notice_type）',
  `level` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '通知等级（字典code：notice_level）',
  `target_type` tinyint NOT NULL COMMENT '目标类型（1: 全体, 2: 指定）',
  `target_user_ids` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '目标人ID集合（多个使用英文逗号,分割）',
  `publisher_id` bigint DEFAULT NULL COMMENT '发布人ID',
  `publish_status` tinyint DEFAULT '0' COMMENT '发布状态（0: 未发布, 1: 已发布, -1: 已撤回）',
  `publish_time` datetime DEFAULT NULL COMMENT '发布时间',
  `revoke_time` datetime DEFAULT NULL COMMENT '撤回时间',
  `create_by` bigint NOT NULL COMMENT '创建人ID',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '更新人ID',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_deleted` tinyint(1) DEFAULT '0' COMMENT '是否删除（0: 未删除, 1: 已删除）',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_tenant_id` (`tenant_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='系统通知公告表';

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
BEGIN;
INSERT INTO `sys_notice` (`id`, `tenant_id`, `title`, `content`, `type`, `level`, `target_type`, `target_user_ids`, `publisher_id`, `publish_status`, `publish_time`, `revoke_time`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (1, 0, 'v3.0.0 版本发布 - 多租户功能上线', '<p>🎉 新版本发布，主要更新内容：</p><p>1. 新增多租户功能，支持租户隔离和数据管理</p><p>2. 优化系统性能，提升响应速度</p><p>3. 完善权限管理，增强安全性</p><p>4. 修复已知问题，提升系统稳定性</p>', 1, 'H', 1, NULL, 1, 1, '2024-12-15 10:00:00', NULL, 1, '2024-12-15 10:00:00', 1, '2024-12-15 10:00:00', 0);
INSERT INTO `sys_notice` (`id`, `tenant_id`, `title`, `content`, `type`, `level`, `target_type`, `target_user_ids`, `publisher_id`, `publish_status`, `publish_time`, `revoke_time`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (2, 0, '系统维护通知 - 2024年12月20日', '<p>⏰ 系统维护通知</p><p>系统将于 <strong>2024年12月20日（本周五）凌晨 2:00-4:00</strong> 进行例行维护升级。</p><p>维护期间系统将暂停服务，请提前做好数据备份工作。</p><p>给您带来的不便，敬请谅解！</p>', 2, 'H', 1, NULL, 1, 1, '2024-12-18 14:30:00', NULL, 1, '2024-12-18 14:30:00', 1, '2024-12-18 14:30:00', 0);
INSERT INTO `sys_notice` (`id`, `tenant_id`, `title`, `content`, `type`, `level`, `target_type`, `target_user_ids`, `publisher_id`, `publish_status`, `publish_time`, `revoke_time`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (3, 0, '安全提醒 - 防范钓鱼邮件', '<p>⚠️ 安全提醒</p><p>近期发现有不法分子通过钓鱼邮件进行网络攻击，请大家提高警惕：</p><p>1. 不要点击来源不明的邮件链接</p><p>2. 不要下载可疑附件</p><p>3. 遇到可疑邮件请及时联系IT部门</p><p>4. 定期修改密码，使用强密码策略</p>', 3, 'H', 1, NULL, 1, 1, '2024-12-10 09:00:00', NULL, 1, '2024-12-10 09:00:00', 1, '2024-12-10 09:00:00', 0);
INSERT INTO `sys_notice` (`id`, `tenant_id`, `title`, `content`, `type`, `level`, `target_type`, `target_user_ids`, `publisher_id`, `publish_status`, `publish_time`, `revoke_time`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (4, 0, '元旦假期安排通知', '<p>📅 元旦假期安排</p><p>根据国家法定节假日安排，公司元旦假期时间为：</p><p><strong>2024年12月30日（周一）至 2025年1月1日（周三）</strong>，共3天。</p><p>2024年12月29日（周日）正常上班。</p><p>祝大家元旦快乐，假期愉快！</p>', 4, 'M', 1, NULL, 1, 1, '2024-12-25 16:00:00', NULL, 1, '2024-12-25 16:00:00', 1, '2024-12-25 16:00:00', 0);
INSERT INTO `sys_notice` (`id`, `tenant_id`, `title`, `content`, `type`, `level`, `target_type`, `target_user_ids`, `publisher_id`, `publish_status`, `publish_time`, `revoke_time`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (5, 0, '新产品发布会邀请', '<p>🎊 新产品发布会邀请</p><p>公司将于 <strong>2025年1月15日下午14:00</strong> 在总部会议室举办新产品发布会。</p><p>届时将展示最新研发的产品和技术成果，欢迎全体员工参加。</p><p>请各部门提前安排好工作，准时参加。</p>', 5, 'M', 1, NULL, 1, 1, '2024-12-28 11:00:00', NULL, 1, '2024-12-28 11:00:00', 1, '2024-12-28 11:00:00', 0);
INSERT INTO `sys_notice` (`id`, `tenant_id`, `title`, `content`, `type`, `level`, `target_type`, `target_user_ids`, `publisher_id`, `publish_status`, `publish_time`, `revoke_time`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (6, 0, 'v2.16.1 版本更新', '<p>✨ 版本更新</p><p>v2.16.1 版本已发布，主要修复内容：</p><p>1. 修复 WebSocket 重复连接导致的后台线程阻塞问题</p><p>2. 优化通知公告功能，提升用户体验</p><p>3. 修复部分已知bug</p><p>建议尽快更新到最新版本。</p>', 1, 'M', 1, NULL, 1, 1, '2024-12-05 15:30:00', NULL, 1, '2024-12-05 15:30:00', 1, '2024-12-05 15:30:00', 0);
INSERT INTO `sys_notice` (`id`, `tenant_id`, `title`, `content`, `type`, `level`, `target_type`, `target_user_ids`, `publisher_id`, `publish_status`, `publish_time`, `revoke_time`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (7, 0, '年终总结会议通知', '<p>📋 年终总结会议通知</p><p>各部门年终总结会议将于 <strong>2024年12月30日上午9:00</strong> 召开。</p><p>请各部门负责人提前准备好年度工作总结和下年度工作计划。</p><p>会议地点：总部大会议室</p>', 5, 'M', 2, '1,2', 1, 1, '2024-12-22 10:00:00', NULL, 1, '2024-12-22 10:00:00', 1, '2024-12-22 10:00:00', 0);
INSERT INTO `sys_notice` (`id`, `tenant_id`, `title`, `content`, `type`, `level`, `target_type`, `target_user_ids`, `publisher_id`, `publish_status`, `publish_time`, `revoke_time`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (8, 0, '系统功能优化完成', '<p>✅ 系统功能优化</p><p>已完成以下功能优化：</p><p>1. 优化用户管理界面，提升操作体验</p><p>2. 增强数据导出功能，支持更多格式</p><p>3. 优化搜索功能，提升查询效率</p><p>4. 修复部分界面显示问题</p>', 1, 'L', 1, NULL, 1, 1, '2024-12-12 14:20:00', NULL, 1, '2024-12-12 14:20:00', 1, '2024-12-12 14:20:00', 0);
INSERT INTO `sys_notice` (`id`, `tenant_id`, `title`, `content`, `type`, `level`, `target_type`, `target_user_ids`, `publisher_id`, `publish_status`, `publish_time`, `revoke_time`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (9, 0, '员工培训计划', '<p>📚 员工培训计划</p><p>为提升员工专业技能，公司将于 <strong>2025年1月8日-10日</strong> 组织技术培训。</p><p>培训内容：</p><p>1. 新技术框架应用</p><p>2. 代码规范与最佳实践</p><p>3. 系统架构设计</p><p>请各部门合理安排工作，确保培训顺利进行。</p>', 5, 'M', 1, NULL, 1, 1, '2024-12-20 09:30:00', NULL, 1, '2024-12-20 09:30:00', 1, '2024-12-20 09:30:00', 0);
INSERT INTO `sys_notice` (`id`, `tenant_id`, `title`, `content`, `type`, `level`, `target_type`, `target_user_ids`, `publisher_id`, `publish_status`, `publish_time`, `revoke_time`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (10, 0, '数据备份提醒', '<p>💾 数据备份提醒</p><p>请各部门注意定期备份重要数据，建议每周至少备份一次。</p><p>备份方式：</p><p>1. 使用系统自带备份功能</p><p>2. 手动导出重要数据</p><p>3. 联系IT部门协助备份</p><p>数据安全，人人有责！</p>', 3, 'L', 1, NULL, 1, 1, '2024-12-08 08:00:00', NULL, 1, '2024-12-08 08:00:00', 1, '2024-12-08 08:00:00', 0);
COMMIT;

-- ----------------------------
-- Table structure for sys_oauth_client_wx_app
-- ----------------------------
DROP TABLE IF EXISTS `sys_oauth_client_wx_app`;
CREATE TABLE `sys_oauth_client_wx_app` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `client_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'OAuth2 client客户端 ID',
  `wx_appid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '微信小程序appid',
  `wx_appname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '微信小程序名称',
  `registered_email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '微信小程序注册邮箱',
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0' COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `enabled` tinyint NOT NULL DEFAULT '1' COMMENT '是否启用(1-启用;0-禁用)',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_client_id` (`client_id`) USING BTREE,
  UNIQUE KEY `uk_wx_appid` (`wx_appid`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='OAuth2客户端与微信小程序映射表';

-- ----------------------------
-- Records of sys_oauth_client_wx_app
-- ----------------------------
BEGIN;
INSERT INTO `sys_oauth_client_wx_app` (`id`, `client_id`, `wx_appid`, `wx_appname`, `registered_email`, `is_deleted`, `create_time`, `update_time`, `enabled`) VALUES (1, 'mall-app', 'wxe510ad6d4d60bfa8', '可我不敌心动', '1', 0, '2026-03-19 17:58:53', '2026-03-21 16:19:45', 1);
INSERT INTO `sys_oauth_client_wx_app` (`id`, `client_id`, `wx_appid`, `wx_appname`, `registered_email`, `is_deleted`, `create_time`, `update_time`, `enabled`) VALUES (2, 'mall-admin', 'ambitiouschild', '可我不敌可爱', '1', 0, '2026-03-19 17:59:10', '2026-07-05 10:28:26', 1);
INSERT INTO `sys_oauth_client_wx_app` (`id`, `client_id`, `wx_appid`, `wx_appname`, `registered_email`, `is_deleted`, `create_time`, `update_time`, `enabled`) VALUES (3, 'xinhuan-app', 'wxe0e6720ed2db3937', '可我不敌心欢', '2', 0, '2026-03-19 17:59:25', '2026-04-07 18:17:43', 1);
INSERT INTO `sys_oauth_client_wx_app` (`id`, `client_id`, `wx_appid`, `wx_appname`, `registered_email`, `is_deleted`, `create_time`, `update_time`, `enabled`) VALUES (5, '4', '1', '1', '2819850488@qq.com', 0, '2026-03-19 19:17:47', '2026-03-19 19:17:47', 1);
INSERT INTO `sys_oauth_client_wx_app` (`id`, `client_id`, `wx_appid`, `wx_appname`, `registered_email`, `is_deleted`, `create_time`, `update_time`, `enabled`) VALUES (12, 'mall-manager', 'wxda125635c09f641a', '可我不敌心软', 'ambitiouschild@qq.com', 0, '2026-06-12 15:32:58', '2026-06-12 15:32:58', 1);
COMMIT;

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tenant_id` bigint DEFAULT '0' COMMENT '租户ID',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名称',
  `code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色编码',
  `sort` int DEFAULT NULL COMMENT '显示顺序',
  `status` tinyint(1) DEFAULT '1' COMMENT '角色状态(1-正常 0-停用)',
  `data_scope` tinyint DEFAULT NULL COMMENT '数据权限(1-所有数据 2-部门及子部门数据 3-本部门数据 4-本人数据 5-自定义部门数据)',
  `create_by` bigint DEFAULT NULL COMMENT '创建人 ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint DEFAULT NULL COMMENT '更新人ID',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_deleted` tinyint(1) DEFAULT '0' COMMENT '逻辑删除标识(0-未删除 1-已删除)',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_tenant_name` (`tenant_id`,`name`,`is_deleted`) USING BTREE COMMENT '租户内角色名称唯一索引',
  UNIQUE KEY `uk_tenant_code` (`tenant_id`,`code`,`is_deleted`) USING BTREE COMMENT '租户内角色编码唯一索引',
  KEY `idx_tenant_id` (`tenant_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='系统角色表';

-- ----------------------------
-- Records of sys_role
-- ----------------------------
BEGIN;
INSERT INTO `sys_role` (`id`, `tenant_id`, `name`, `code`, `sort`, `status`, `data_scope`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (1, 0, '超级管理员', 'ROOT', 1, 1, 1, NULL, '2026-02-20 18:09:02', NULL, '2026-02-20 18:09:02', 0);
INSERT INTO `sys_role` (`id`, `tenant_id`, `name`, `code`, `sort`, `status`, `data_scope`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (2, 0, '系统管理员', 'ADMIN', 2, 1, 1, NULL, '2026-02-20 18:09:02', NULL, NULL, 0);
INSERT INTO `sys_role` (`id`, `tenant_id`, `name`, `code`, `sort`, `status`, `data_scope`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (3, 0, '访问游客', 'GUEST', 3, 1, 3, NULL, '2026-02-20 18:09:02', NULL, '2026-02-20 18:09:02', 0);
INSERT INTO `sys_role` (`id`, `tenant_id`, `name`, `code`, `sort`, `status`, `data_scope`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (4, 0, '部门主管', 'DEPT_MANAGER', 4, 1, 2, NULL, '2026-02-20 18:09:03', NULL, '2026-02-20 18:09:03', 0);
INSERT INTO `sys_role` (`id`, `tenant_id`, `name`, `code`, `sort`, `status`, `data_scope`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (5, 0, '部门成员', 'DEPT_MEMBER', 5, 1, 3, NULL, '2026-02-20 18:09:03', NULL, '2026-02-20 18:09:03', 0);
INSERT INTO `sys_role` (`id`, `tenant_id`, `name`, `code`, `sort`, `status`, `data_scope`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (6, 0, '普通员工', 'EMPLOYEE', 6, 1, 4, NULL, '2026-02-20 18:09:03', NULL, '2026-02-20 18:09:03', 0);
INSERT INTO `sys_role` (`id`, `tenant_id`, `name`, `code`, `sort`, `status`, `data_scope`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (7, 0, '自定义权限用户', 'CUSTOM_USER', 7, 1, 5, NULL, '2026-02-20 18:09:03', NULL, '2026-02-20 18:09:03', 0);
INSERT INTO `sys_role` (`id`, `tenant_id`, `name`, `code`, `sort`, `status`, `data_scope`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (13, 1, '演示租户管理员', 'DEMO_ADMIN', 1, 1, 1, NULL, '2026-02-20 18:09:03', NULL, '2026-02-20 18:09:03', 0);
INSERT INTO `sys_role` (`id`, `tenant_id`, `name`, `code`, `sort`, `status`, `data_scope`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (14, 1, '演示普通用户', 'DEMO_USER', 2, 1, 3, NULL, '2026-02-20 18:09:03', NULL, '2026-02-20 18:09:03', 0);
INSERT INTO `sys_role` (`id`, `tenant_id`, `name`, `code`, `sort`, `status`, `data_scope`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (15, 1, '演示租户系统管理员', 'ADMIN', 3, 1, 1, NULL, '2026-02-20 18:09:03', NULL, '2026-02-20 18:09:03', 0);
INSERT INTO `sys_role` (`id`, `tenant_id`, `name`, `code`, `sort`, `status`, `data_scope`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (16, 3, '租户管理员-XINHUAN', 'TENANT_ADMIN_XINHUAN', 1, 1, 1, NULL, '2026-04-07 16:12:19', NULL, '2026-04-07 16:12:19', 0);
INSERT INTO `sys_role` (`id`, `tenant_id`, `name`, `code`, `sort`, `status`, `data_scope`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (17, 4, '租户管理员-XINTENG', 'TENANT_ADMIN_XINTENG', 1, 1, 1, NULL, '2026-04-15 17:44:57', NULL, '2026-04-15 17:44:57', 0);
INSERT INTO `sys_role` (`id`, `tenant_id`, `name`, `code`, `sort`, `status`, `data_scope`, `create_by`, `create_time`, `update_by`, `update_time`, `is_deleted`) VALUES (18, 5, '租户管理员-XINDONG', 'TENANT_ADMIN_XINDONG', 1, 1, 1, NULL, '2026-04-15 17:45:50', NULL, '2026-04-15 17:45:50', 0);
COMMIT;

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept` (
  `tenant_id` bigint DEFAULT '0' COMMENT '租户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  UNIQUE KEY `uk_tenant_roleid_deptid` (`tenant_id`,`role_id`,`dept_id`) USING BTREE COMMENT '租户角色部门唯一索引',
  KEY `idx_role_dept_tenant_id` (`tenant_id`) USING BTREE,
  KEY `idx_tenant_role_dept` (`tenant_id`,`role_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='角色部门关联表(用于自定义数据权限)';

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------
BEGIN;
INSERT INTO `sys_role_dept` (`tenant_id`, `role_id`, `dept_id`) VALUES (0, 7, 1);
INSERT INTO `sys_role_dept` (`tenant_id`, `role_id`, `dept_id`) VALUES (0, 7, 2);
COMMIT;

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu` (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  `tenant_id` bigint DEFAULT '0' COMMENT '租户ID',
  UNIQUE KEY `uk_roleid_menuid` (`role_id`,`menu_id`) USING BTREE COMMENT '角色菜单唯一索引',
  KEY `idx_role_menu_tenant_id` (`tenant_id`) USING BTREE,
  KEY `idx_tenant_role` (`tenant_id`,`role_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='角色菜单关联表';

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
BEGIN;
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 1, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 5, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 6, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 7, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 8, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 9, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 10, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 110, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 120, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 210, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 220, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 230, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 240, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 250, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 251, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 260, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 270, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 280, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 310, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 501, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 502, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 503, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 504, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 601, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 701, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 702, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 703, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 704, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 705, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 706, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 707, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 708, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 709, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 801, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 802, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 803, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 804, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 805, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 910, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 911, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 912, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 913, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 1001, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 1002, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 1101, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 1102, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 1103, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 1104, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 1105, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 1106, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 1107, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 1201, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 1202, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 1203, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 1204, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 1205, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2101, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2102, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2103, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2104, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2105, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2106, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2107, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2201, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2202, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2203, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2204, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2205, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2301, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2302, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2303, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2304, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2401, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2402, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2403, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2404, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2501, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2502, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2503, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2504, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2511, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2512, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2513, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2514, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2701, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2702, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2703, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2704, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2705, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2801, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2802, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2803, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2804, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2805, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2806, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2807, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2808, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2809, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2810, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2811, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2812, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2813, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2814, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2816, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2817, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2818, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2819, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2820, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2821, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2822, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2823, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2824, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2825, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2826, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2827, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2828, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2829, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2830, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2831, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2832, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2833, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2834, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2835, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2836, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2837, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2838, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2839, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2840, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2841, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2842, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2843, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2844, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2845, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2846, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2847, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2848, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2849, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2850, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2851, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2852, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2853, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2854, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2855, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2856, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2857, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2858, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2859, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2860, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2861, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2862, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2863, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2864, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2865, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2866, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2867, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2868, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2869, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2870, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2871, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2872, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2873, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2874, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2875, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2876, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2877, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2878, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2879, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2880, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2881, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2882, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2883, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2884, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2885, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2886, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2887, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2888, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2889, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2890, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2891, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2892, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2893, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2894, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2895, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2896, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2897, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2898, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2899, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2900, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2901, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2902, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2903, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2904, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2905, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2906, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2907, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2908, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2909, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2910, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2911, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2912, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2913, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2914, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2915, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2916, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2917, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2918, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2919, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2920, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2921, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2922, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2923, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2924, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2925, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2926, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2927, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2928, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2929, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2930, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2931, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2932, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2933, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2934, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2935, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2936, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2937, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2938, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2939, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2940, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2941, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2942, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2943, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2944, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2945, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2946, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2947, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2948, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2949, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2950, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2951, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2952, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2953, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2954, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2955, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2956, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2957, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2958, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2959, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2960, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2961, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2962, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2963, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2964, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2965, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2966, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2967, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2968, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2969, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2970, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2971, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2972, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2973, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2974, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2975, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2976, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2977, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2978, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2979, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2980, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2981, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2982, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2983, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2984, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 2985, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3001, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3002, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3003, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3004, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3005, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3006, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3007, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3008, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3009, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3010, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3011, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3012, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3013, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3014, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3015, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3016, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3017, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3018, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3019, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3020, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3021, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3022, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3023, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3024, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3025, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3026, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3027, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3028, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3029, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3030, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3031, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3032, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3033, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3034, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3035, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3036, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3037, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3038, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3039, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3040, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3041, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3042, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3043, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3044, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3045, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3046, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3047, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3048, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3049, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3050, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3051, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3052, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3053, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3054, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3055, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3056, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3057, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3058, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3059, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3060, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3061, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3062, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3063, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3064, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3065, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3066, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3067, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3068, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3069, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3070, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3071, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3072, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3073, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3074, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3075, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3076, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3077, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3078, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3079, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3080, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3081, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3082, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3083, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3084, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3085, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3086, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3087, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3088, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3089, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3090, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3091, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3092, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3093, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3094, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3095, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3096, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3097, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3098, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3099, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3100, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3101, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3102, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3103, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3104, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3105, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3106, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3107, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3108, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3109, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3110, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3111, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3112, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3113, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3114, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3115, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3116, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3117, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3118, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3119, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3120, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3121, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3122, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3123, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3124, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3125, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3126, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3127, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3128, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3129, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3130, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3131, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3132, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3133, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3134, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3135, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3136, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3137, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3138, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3139, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3140, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3141, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3142, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3143, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3144, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3145, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3146, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3147, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3148, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3149, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (1, 3150, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 1, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 3, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 5, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 6, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 7, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 8, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 9, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 10, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 110, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 120, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 210, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 220, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 230, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 240, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 250, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 251, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 260, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 270, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 280, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 310, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 501, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 502, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 503, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 504, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 601, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 701, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 702, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 703, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 704, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 705, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 706, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 707, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 708, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 709, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 801, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 802, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 803, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 804, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 805, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 910, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 911, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 912, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 913, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 1001, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 1002, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 1101, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 1102, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 1103, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 1104, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 1105, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 1106, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 1107, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 1108, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 1201, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 1202, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 1203, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 1204, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 1205, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2101, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2102, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2103, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2104, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2105, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2106, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2107, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2201, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2202, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2203, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2204, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2205, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2301, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2302, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2303, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2304, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2401, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2402, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2403, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2404, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2501, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2502, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2503, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2504, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2511, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2512, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2513, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2514, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2701, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2702, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2703, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2704, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2705, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2801, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2802, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2803, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2804, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2805, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (2, 2806, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (4, 2, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (4, 210, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (4, 220, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (4, 240, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (4, 250, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (4, 260, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (4, 280, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (4, 2101, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (4, 2201, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (4, 2401, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (4, 2501, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (4, 2801, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (5, 2, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (5, 210, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (5, 220, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (5, 240, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (5, 250, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (5, 260, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (5, 280, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (5, 2101, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (5, 2201, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (5, 2401, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (5, 2501, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (5, 2801, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (6, 2, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (6, 210, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (6, 220, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (6, 240, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (6, 250, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (6, 260, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (6, 280, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (6, 2101, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (6, 2201, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (6, 2401, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (6, 2501, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (6, 2801, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (7, 2, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (7, 210, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (7, 220, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (7, 240, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (7, 250, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (7, 260, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (7, 280, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (7, 2101, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (7, 2201, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (7, 2401, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (7, 2501, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (7, 2801, 0);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 3, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 5, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 6, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 7, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 8, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 9, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 10, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 210, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 220, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 240, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 250, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 251, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 260, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 280, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 310, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 501, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 502, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 503, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 504, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 601, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 701, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 702, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 703, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 704, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 705, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 706, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 707, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 708, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 709, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 801, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 802, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 803, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 804, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 805, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 910, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 911, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 912, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 913, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 1001, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 1002, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2101, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2102, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2103, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2104, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2105, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2106, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2107, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2201, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2202, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2203, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2204, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2205, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2401, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2402, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2403, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2404, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2501, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2502, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2503, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2504, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2511, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2512, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2513, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2514, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2801, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2802, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2803, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2804, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2805, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (13, 2806, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (14, 2, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (14, 210, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (14, 220, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (14, 240, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (14, 250, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (14, 260, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (14, 280, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (14, 2101, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (14, 2201, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (14, 2401, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (14, 2501, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (14, 2801, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 3, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 5, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 6, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 7, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 8, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 9, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 10, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 210, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 220, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 240, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 250, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 251, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 260, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 280, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 310, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 501, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 502, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 503, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 504, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 601, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 701, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 702, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 703, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 704, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 705, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 706, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 707, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 708, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 709, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 801, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 802, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 803, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 804, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 805, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 910, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 911, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 912, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 913, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2101, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2102, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2103, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2104, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2105, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2106, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2107, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2201, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2202, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2203, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2204, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2205, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2401, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2402, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2403, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2404, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2501, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2502, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2503, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2504, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2511, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2512, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2513, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2514, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2801, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2802, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2803, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2804, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2805, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2806, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2807, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2808, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2809, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2810, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2811, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2812, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2813, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2814, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2816, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2817, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2818, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2819, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2820, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2821, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2822, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2823, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2824, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2825, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2826, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2827, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2828, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2829, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2830, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2831, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2832, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2833, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2834, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2835, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2836, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2837, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2838, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2839, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2840, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2841, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2842, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2843, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2844, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2845, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2846, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2847, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2848, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2849, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2850, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2851, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2852, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2853, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2854, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2855, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2856, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2857, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2858, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2859, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2860, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2861, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2862, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2863, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2864, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2865, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2866, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2867, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2868, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2869, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2870, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2871, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2872, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2873, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2874, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2875, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2876, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2877, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2878, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2879, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2880, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2881, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2882, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2883, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2884, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2885, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2886, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2887, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2888, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2889, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2890, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2891, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2892, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2893, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2894, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2895, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2896, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2897, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2898, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2899, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2900, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2901, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2902, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2903, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2904, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2905, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2906, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2907, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2908, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2909, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2910, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2911, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2912, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2913, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2914, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2915, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2916, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2917, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2918, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2919, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2920, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2921, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2922, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2923, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2924, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2925, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2926, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2927, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2928, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2929, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2930, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2931, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2932, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2933, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2934, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2935, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2936, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2937, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2938, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2939, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2940, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2941, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2942, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2943, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2944, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2945, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2946, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2947, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2948, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2949, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2950, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2951, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2952, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2953, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2954, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2955, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2956, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2957, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2958, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2959, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2960, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2961, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2962, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2963, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2964, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2965, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2966, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2967, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2968, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2969, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2970, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2971, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2972, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2973, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2974, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (15, 2975, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 3, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 5, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 6, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 7, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 8, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 9, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 10, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 210, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 220, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 240, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 250, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 251, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 260, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 280, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 310, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 501, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 502, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 503, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 504, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 601, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 701, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 702, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 703, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 704, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 705, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 706, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 707, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 708, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 709, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 801, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 802, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 803, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 804, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 805, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 910, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 911, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 912, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 913, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2101, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2102, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2103, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2104, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2105, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2106, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2107, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2201, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2202, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2203, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2204, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2205, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2401, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2402, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2403, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2404, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2501, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2502, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2503, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2504, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2511, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2512, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2513, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2514, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2801, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2802, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2803, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2804, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2805, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2806, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2807, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2808, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2809, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2810, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2811, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2812, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2813, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2814, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2816, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2817, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2818, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2819, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2820, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2821, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2822, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2823, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2824, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2825, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2826, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2827, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2828, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2829, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2830, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2831, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2832, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2833, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2834, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2835, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2836, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2837, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2838, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2839, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2840, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2841, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2842, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2843, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2844, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2845, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2846, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2847, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2848, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2849, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2850, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2851, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2852, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2853, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2854, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2855, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2856, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2857, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2858, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2859, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2860, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2861, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2862, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2863, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2864, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2865, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2866, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2867, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2868, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2869, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2870, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2871, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2872, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2873, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2874, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2875, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2876, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2877, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2878, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2879, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2880, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2881, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2882, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2883, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2884, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2885, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2886, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2887, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2888, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2889, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2890, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2891, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2892, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2893, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2894, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2895, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2896, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2897, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2898, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2899, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2900, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2901, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2902, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2903, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2904, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2905, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2906, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2907, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2908, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2909, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2910, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2911, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2912, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2913, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2914, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2915, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2916, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2917, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2918, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2919, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2920, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2921, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2922, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2923, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2924, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2925, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2926, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2927, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2928, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2929, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2930, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2931, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2932, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2933, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2934, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2935, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2936, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2937, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2938, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2939, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2940, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2941, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2942, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2943, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2944, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2945, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2946, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2947, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2948, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2949, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2950, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2951, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2952, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2953, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2954, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2955, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2956, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2957, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2958, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2959, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2960, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2961, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2962, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2963, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2964, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2965, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2966, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2967, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2968, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2969, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2970, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2971, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2972, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2973, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2974, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (16, 2975, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 3, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 5, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 6, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 7, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 8, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 9, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 10, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 210, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 220, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 240, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 250, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 251, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 260, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 280, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 310, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 501, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 502, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 503, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 504, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 601, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 701, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 702, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 703, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 704, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 705, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 706, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 707, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 708, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 709, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 801, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 802, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 803, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 804, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 805, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 910, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 911, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 912, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 913, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2101, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2102, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2103, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2104, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2105, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2106, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2107, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2201, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2202, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2203, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2204, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2205, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2401, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2402, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2403, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2404, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2501, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2502, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2503, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2504, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2511, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2512, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2513, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2514, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2801, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2802, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2803, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2804, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2805, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2806, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2807, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2808, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2809, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2810, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2811, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2812, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2813, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2814, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2816, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2817, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2818, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2819, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2820, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2821, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2822, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2823, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2824, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2825, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2826, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2827, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2828, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2829, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2830, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2831, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2832, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2833, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2834, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2835, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2836, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2837, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2838, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2839, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2840, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2841, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2842, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2843, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2844, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2845, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2846, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2847, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2848, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2849, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2850, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2851, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2852, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2853, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2854, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2855, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2856, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2857, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2858, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2859, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2860, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2861, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2862, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2863, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2864, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2865, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2866, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2867, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2868, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2869, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2870, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2871, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2872, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2873, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2874, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2875, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2876, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2877, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2878, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2879, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2880, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2881, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2882, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2883, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2884, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2885, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2886, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2887, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2888, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2889, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2890, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2891, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2892, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2893, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2894, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2895, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2896, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2897, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2898, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2899, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2900, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2901, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2902, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2903, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2904, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2905, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2906, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2907, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2908, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2909, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2910, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2911, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2912, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2913, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2914, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2915, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2916, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2917, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2918, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2919, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2920, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2921, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2922, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2923, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2924, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2925, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2926, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2927, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2928, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2929, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2930, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2931, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2932, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2933, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2934, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2935, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2936, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2937, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2938, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2939, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2940, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2941, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2942, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2943, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2944, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2945, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2946, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2947, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2948, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2949, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2950, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2951, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2952, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2953, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2954, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2955, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2956, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2957, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2958, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2959, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2960, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2961, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2962, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2963, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2964, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2965, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2966, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2967, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2968, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2969, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2970, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2971, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2972, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2973, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2974, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (17, 2975, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 3, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 5, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 6, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 7, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 8, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 9, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 10, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 210, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 220, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 240, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 250, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 251, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 260, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 280, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 310, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 501, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 502, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 503, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 504, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 601, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 701, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 702, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 703, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 704, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 705, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 706, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 707, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 708, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 709, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 801, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 802, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 803, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 804, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 805, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 910, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 911, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 912, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 913, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2101, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2102, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2103, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2104, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2105, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2106, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2107, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2201, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2202, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2203, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2204, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2205, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2401, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2402, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2403, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2404, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2501, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2502, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2503, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2504, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2511, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2512, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2513, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2514, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2801, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2802, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2803, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2804, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2805, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2806, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2807, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2808, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2809, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2810, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2811, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2812, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2813, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2814, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2816, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2817, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2818, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2819, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2820, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2821, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2822, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2823, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2824, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2825, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2826, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2827, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2828, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2829, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2830, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2831, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2832, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2833, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2834, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2835, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2836, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2837, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2838, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2839, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2840, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2841, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2842, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2843, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2844, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2845, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2846, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2847, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2848, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2849, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2850, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2851, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2852, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2853, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2854, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2855, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2856, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2857, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2858, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2859, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2860, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2861, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2862, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2863, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2864, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2865, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2866, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2867, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2868, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2869, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2870, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2871, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2872, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2873, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2874, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2875, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2876, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2877, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2878, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2879, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2880, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2881, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2882, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2883, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2884, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2885, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2886, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2887, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2888, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2889, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2890, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2891, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2892, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2893, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2894, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2895, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2896, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2897, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2898, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2899, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2900, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2901, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2902, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2903, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2904, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2905, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2906, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2907, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2908, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2909, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2910, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2911, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2912, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2913, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2914, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2915, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2916, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2917, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2918, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2919, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2920, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2921, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2922, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2923, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2924, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2925, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2926, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2927, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2928, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2929, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2930, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2931, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2932, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2933, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2934, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2935, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2936, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2937, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2938, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2939, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2940, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2941, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2942, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2943, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2944, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2945, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2946, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2947, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2948, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2949, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2950, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2951, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2952, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2953, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2954, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2955, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2956, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2957, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2958, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2959, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2960, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2961, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2962, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2963, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2964, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2965, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2966, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2967, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2968, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2969, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2970, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2971, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2972, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2973, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2974, 5);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`, `tenant_id`) VALUES (18, 2975, 5);
COMMIT;

-- ----------------------------
-- Table structure for sys_tenant
-- ----------------------------
DROP TABLE IF EXISTS `sys_tenant`;
CREATE TABLE `sys_tenant` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '租户ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '租户名称',
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '租户编码（唯一）',
  `contact_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '联系人姓名',
  `contact_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '联系人电话',
  `contact_email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '联系人邮箱',
  `domain` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '租户域名（用于域名识别）',
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '租户Logo',
  `plan_id` bigint DEFAULT NULL COMMENT '套餐ID',
  `status` tinyint DEFAULT '1' COMMENT '状态(1-正常 0-禁用)',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
  `expire_time` datetime DEFAULT NULL COMMENT '过期时间（NULL表示永不过期）',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_code` (`code`) USING BTREE,
  UNIQUE KEY `uk_domain` (`domain`) USING BTREE,
  KEY `idx_status` (`status`) USING BTREE,
  KEY `idx_plan_id` (`plan_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='系统租户表';

-- ----------------------------
-- Records of sys_tenant
-- ----------------------------
BEGIN;
INSERT INTO `sys_tenant` (`id`, `name`, `code`, `contact_name`, `contact_phone`, `contact_email`, `domain`, `logo`, `plan_id`, `status`, `remark`, `expire_time`, `create_time`, `update_time`) VALUES (0, '可我不敌心动（平台租户）', 'PLATFORM', '雒世松', '13061656199', '2819850488@qq.com', 'mall.aioveu.com', NULL, NULL, 1, '可我不敌心动（平台租户）', NULL, '2026-02-20 18:09:18', '2026-03-13 15:12:58');
INSERT INTO `sys_tenant` (`id`, `name`, `code`, `contact_name`, `contact_phone`, `contact_email`, `domain`, `logo`, `plan_id`, `status`, `remark`, `expire_time`, `create_time`, `update_time`) VALUES (1, '振源超市', 'DEMO', '雒世红', '13061656199', '2819850488@qq.com', 'mall2.aioveu.com', NULL, 3, 1, '振源超市（演示租户）', NULL, '2026-02-20 18:09:18', '2026-03-23 17:04:57');
INSERT INTO `sys_tenant` (`id`, `name`, `code`, `contact_name`, `contact_phone`, `contact_email`, `domain`, `logo`, `plan_id`, `status`, `remark`, `expire_time`, `create_time`, `update_time`) VALUES (2, '长风破浪', 'CHANG', '雒世松', '13061656199', '2819850488@qq.com', 'mall23.aioveu.com', NULL, 3, 1, '长风破浪', NULL, '2026-03-24 13:15:09', '2026-03-24 13:15:14');
INSERT INTO `sys_tenant` (`id`, `name`, `code`, `contact_name`, `contact_phone`, `contact_email`, `domain`, `logo`, `plan_id`, `status`, `remark`, `expire_time`, `create_time`, `update_time`) VALUES (3, '可我不敌心欢', 'XINHUAN', '雒世松', '13061656199', '2819850488@qq.com', 'xinhuan.aioveu.com', NULL, 3, 1, '可我不敌心欢', NULL, '2026-04-07 16:12:18', '2026-04-07 16:12:18');
INSERT INTO `sys_tenant` (`id`, `name`, `code`, `contact_name`, `contact_phone`, `contact_email`, `domain`, `logo`, `plan_id`, `status`, `remark`, `expire_time`, `create_time`, `update_time`) VALUES (4, '可我不敌心疼', 'XINTENG', '雒世松', '13061656199', '2819850488@qq.com', 'xinteng.aioveu.com', NULL, 3, 1, '可我不敌心疼', NULL, '2026-04-15 17:44:57', '2026-04-15 17:44:57');
INSERT INTO `sys_tenant` (`id`, `name`, `code`, `contact_name`, `contact_phone`, `contact_email`, `domain`, `logo`, `plan_id`, `status`, `remark`, `expire_time`, `create_time`, `update_time`) VALUES (5, '可我不敌心动', 'XINDONG', '雒世松', '13061656199', '2819850488@qq.com', 'xindong.aioveu.com', NULL, 3, 1, '可我不敌心动', NULL, '2026-04-15 17:45:50', '2026-04-15 17:45:50');
COMMIT;

-- ----------------------------
-- Table structure for sys_tenant_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_tenant_menu`;
CREATE TABLE `sys_tenant_menu` (
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`tenant_id`,`menu_id`) USING BTREE,
  KEY `idx_tenant_menu_menu_id` (`menu_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='租户菜单关联表';

-- ----------------------------
-- Records of sys_tenant_menu
-- ----------------------------
BEGIN;
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 1);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 3);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 3);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 3);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 3);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 3);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 5);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 5);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 5);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 5);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 5);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 6);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 6);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 6);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 6);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 6);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 7);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 7);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 7);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 7);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 7);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 8);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 8);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 8);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 8);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 8);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 9);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 9);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 9);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 9);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 9);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 10);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 10);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 10);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 10);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 10);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 110);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 120);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 210);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 210);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 210);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 210);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 210);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 220);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 220);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 220);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 220);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 220);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 230);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 240);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 240);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 240);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 240);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 240);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 250);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 250);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 250);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 250);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 250);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 251);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 251);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 251);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 251);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 251);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 260);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 260);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 260);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 260);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 260);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 270);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 280);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 280);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 280);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 280);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 280);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 310);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 310);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 310);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 310);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 310);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 501);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 501);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 501);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 501);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 501);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 502);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 502);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 502);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 502);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 502);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 503);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 503);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 503);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 503);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 503);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 504);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 504);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 504);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 504);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 504);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 601);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 601);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 601);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 601);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 601);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 701);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 701);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 701);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 701);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 701);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 702);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 702);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 702);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 702);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 702);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 703);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 703);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 703);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 703);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 703);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 704);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 704);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 704);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 704);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 704);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 705);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 705);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 705);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 705);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 705);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 706);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 706);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 706);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 706);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 706);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 707);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 707);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 707);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 707);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 707);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 708);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 708);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 708);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 708);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 708);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 709);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 709);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 709);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 709);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 709);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 801);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 801);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 801);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 801);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 801);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 802);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 802);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 802);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 802);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 802);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 803);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 803);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 803);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 803);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 803);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 804);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 804);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 804);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 804);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 804);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 805);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 805);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 805);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 805);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 805);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 910);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 910);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 910);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 910);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 910);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 911);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 911);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 911);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 911);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 911);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 912);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 912);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 912);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 912);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 912);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 913);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 913);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 913);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 913);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 913);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 1001);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 1002);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 1101);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 1102);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 1103);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 1104);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 1105);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 1106);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 1107);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 1201);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 1202);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 1203);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 1204);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 1205);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2101);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2101);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2101);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2101);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2101);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2102);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2102);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2102);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2102);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2102);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2103);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2103);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2103);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2103);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2103);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2104);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2104);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2104);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2104);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2104);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2105);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2105);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2105);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2105);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2105);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2106);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2106);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2106);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2106);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2106);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2107);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2107);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2107);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2107);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2107);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2201);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2201);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2201);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2201);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2201);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2202);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2202);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2202);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2202);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2202);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2203);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2203);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2203);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2203);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2203);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2204);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2204);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2204);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2204);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2204);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2205);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2205);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2205);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2205);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2205);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2301);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2302);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2303);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2304);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2401);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2401);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2401);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2401);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2401);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2402);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2402);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2402);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2402);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2402);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2403);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2403);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2403);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2403);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2403);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2404);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2404);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2404);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2404);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2404);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2501);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2501);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2501);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2501);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2501);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2502);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2502);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2502);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2502);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2502);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2503);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2503);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2503);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2503);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2503);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2504);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2504);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2504);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2504);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2504);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2511);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2511);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2511);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2511);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2511);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2512);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2512);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2512);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2512);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2512);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2513);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2513);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2513);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2513);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2513);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2514);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2514);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2514);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2514);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2514);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2701);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2702);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2703);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2704);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2705);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2801);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2801);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2801);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2801);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2801);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2802);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2802);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2802);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2802);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2802);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2803);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2803);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2803);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2803);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2803);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2804);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2804);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2804);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2804);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2804);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2805);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2805);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2805);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2805);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2805);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (0, 2806);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2806);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2806);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2806);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2806);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2807);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2807);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2807);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2807);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2808);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2808);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2808);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2808);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2809);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2809);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2809);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2809);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2810);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2810);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2810);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2810);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2811);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2811);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2811);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2811);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2812);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2812);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2812);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2812);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2813);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2813);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2813);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2813);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2814);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2814);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2814);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2814);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2816);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2816);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2816);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2816);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2817);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2817);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2817);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2817);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2818);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2818);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2818);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2818);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2819);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2819);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2819);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2819);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2820);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2820);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2820);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2820);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2821);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2821);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2821);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2821);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2822);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2822);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2822);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2822);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2823);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2823);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2823);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2823);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2824);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2824);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2824);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2824);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2825);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2825);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2825);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2825);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2826);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2826);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2826);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2826);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2827);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2827);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2827);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2827);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2828);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2828);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2828);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2828);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2829);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2829);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2829);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2829);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2830);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2830);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2830);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2830);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2831);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2831);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2831);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2831);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2832);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2832);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2832);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2832);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2833);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2833);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2833);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2833);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2834);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2834);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2834);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2834);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2835);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2835);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2835);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2835);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2836);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2836);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2836);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2836);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2837);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2837);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2837);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2837);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2838);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2838);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2838);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2838);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2839);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2839);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2839);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2839);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2840);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2840);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2840);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2840);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2841);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2841);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2841);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2841);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2842);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2842);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2842);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2842);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2843);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2843);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2843);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2843);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2844);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2844);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2844);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2844);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2845);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2845);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2845);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2845);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2846);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2846);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2846);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2846);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2847);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2847);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2847);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2847);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2848);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2848);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2848);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2848);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2849);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2849);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2849);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2849);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2850);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2850);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2850);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2850);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2851);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2851);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2851);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2851);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2852);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2852);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2852);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2852);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2853);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2853);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2853);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2853);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2854);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2854);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2854);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2854);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2855);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2855);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2855);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2855);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2856);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2856);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2856);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2856);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2857);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2857);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2857);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2857);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2858);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2858);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2858);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2858);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2859);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2859);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2859);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2859);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2860);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2860);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2860);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2860);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2861);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2861);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2861);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2861);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2862);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2862);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2862);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2862);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2863);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2863);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2863);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2863);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2864);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2864);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2864);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2864);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2865);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2865);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2865);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2865);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2866);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2866);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2866);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2866);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2867);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2867);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2867);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2867);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2868);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2868);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2868);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2868);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2869);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2869);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2869);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2869);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2870);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2870);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2870);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2870);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2871);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2871);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2871);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2871);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2872);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2872);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2872);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2872);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2873);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2873);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2873);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2873);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2874);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2874);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2874);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2874);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2875);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2875);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2875);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2875);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2876);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2876);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2876);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2876);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2877);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2877);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2877);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2877);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2878);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2878);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2878);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2878);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2879);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2879);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2879);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2879);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2880);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2880);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2880);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2880);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2881);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2881);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2881);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2881);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2882);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2882);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2882);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2882);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2883);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2883);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2883);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2883);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2884);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2884);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2884);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2884);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2885);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2885);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2885);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2885);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2886);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2886);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2886);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2886);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2887);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2887);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2887);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2887);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2888);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2888);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2888);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2888);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2889);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2889);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2889);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2889);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2890);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2890);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2890);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2890);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2891);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2891);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2891);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2891);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2892);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2892);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2892);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2892);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2893);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2893);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2893);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2893);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2894);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2894);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2894);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2894);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2895);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2895);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2895);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2895);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2896);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2896);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2896);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2896);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2897);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2897);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2897);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2897);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2898);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2898);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2898);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2898);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2899);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2899);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2899);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2899);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2900);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2900);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2900);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2900);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2901);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2901);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2901);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2901);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2902);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2902);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2902);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2902);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2903);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2903);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2903);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2903);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2904);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2904);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2904);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2904);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2905);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2905);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2905);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2905);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2906);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2906);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2906);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2906);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2907);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2907);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2907);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2907);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2908);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2908);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2908);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2908);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2909);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2909);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2909);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2909);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2910);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2910);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2910);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2910);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2911);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2911);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2911);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2911);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2912);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2912);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2912);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2912);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2913);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2913);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2913);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2913);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2914);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2914);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2914);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2914);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2915);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2915);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2915);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2915);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2916);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2916);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2916);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2916);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2917);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2917);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2917);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2917);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2918);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2918);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2918);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2918);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2919);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2919);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2919);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2919);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2920);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2920);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2920);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2920);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2921);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2921);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2921);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2921);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2922);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2922);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2922);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2922);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2923);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2923);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2923);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2923);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2924);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2924);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2924);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2924);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2925);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2925);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2925);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2925);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2926);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2926);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2926);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2926);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2927);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2927);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2927);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2927);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2928);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2928);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2928);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2928);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2929);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2929);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2929);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2929);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2930);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2930);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2930);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2930);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2931);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2931);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2931);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2931);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2932);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2932);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2932);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2932);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2933);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2933);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2933);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2933);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2934);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2934);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2934);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2934);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2935);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2935);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2935);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2935);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2936);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2936);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2936);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2936);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2937);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2937);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2937);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2937);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2938);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2938);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2938);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2938);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2939);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2939);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2939);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2939);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2940);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2940);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2940);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2940);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2941);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2941);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2941);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2941);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2942);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2942);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2942);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2942);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2943);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2943);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2943);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2943);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2944);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2944);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2944);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2944);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2945);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2945);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2945);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2945);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2946);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2946);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2946);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2946);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2947);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2947);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2947);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2947);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2948);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2948);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2948);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2948);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2949);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2949);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2949);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2949);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2950);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2950);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2950);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2950);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2951);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2951);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2951);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2951);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2952);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2952);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2952);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2952);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2953);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2953);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2953);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2953);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2954);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2954);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2954);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2954);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2955);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2955);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2955);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2955);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2956);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2956);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2956);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2956);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2957);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2957);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2957);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2957);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2958);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2958);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2958);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2958);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2959);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2959);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2959);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2959);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2960);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2960);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2960);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2960);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2961);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2961);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2961);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2961);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2962);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2962);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2962);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2962);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2963);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2963);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2963);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2963);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2964);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2964);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2964);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2964);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2965);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2965);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2965);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2965);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2966);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2966);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2966);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2966);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2967);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2967);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2967);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2967);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2968);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2968);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2968);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2968);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2969);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2969);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2969);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2969);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2970);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2970);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2970);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2970);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2971);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2971);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2971);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2971);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2972);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2972);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2972);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2972);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2973);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2973);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2973);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2973);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2974);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2974);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2974);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2974);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (1, 2975);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (3, 2975);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (4, 2975);
INSERT INTO `sys_tenant_menu` (`tenant_id`, `menu_id`) VALUES (5, 2975);
COMMIT;

-- ----------------------------
-- Table structure for sys_tenant_plan
-- ----------------------------
DROP TABLE IF EXISTS `sys_tenant_plan`;
CREATE TABLE `sys_tenant_plan` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '套餐ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '套餐名称',
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '套餐编码',
  `status` tinyint DEFAULT '1' COMMENT '状态(1-启用 0-停用)',
  `sort` int DEFAULT '0' COMMENT '排序',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '备注',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_code` (`code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='租户套餐表';

-- ----------------------------
-- Records of sys_tenant_plan
-- ----------------------------
BEGIN;
INSERT INTO `sys_tenant_plan` (`id`, `name`, `code`, `status`, `sort`, `remark`, `create_time`, `update_time`) VALUES (1, '基础套餐', 'BASIC', 1, 1, '仅系统管理菜单', '2026-02-20 18:09:01', '2026-02-20 18:09:01');
INSERT INTO `sys_tenant_plan` (`id`, `name`, `code`, `status`, `sort`, `remark`, `create_time`, `update_time`) VALUES (2, '高级套餐', 'PRO', 1, 2, '全部租户菜单', '2026-02-20 18:09:01', '2026-02-20 18:09:01');
INSERT INTO `sys_tenant_plan` (`id`, `name`, `code`, `status`, `sort`, `remark`, `create_time`, `update_time`) VALUES (3, '豪华套餐', 'LUXURY', 1, 3, '包含更多功能', '2026-03-13 15:18:03', '2026-03-13 15:18:03');
COMMIT;

-- ----------------------------
-- Table structure for sys_tenant_plan_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_tenant_plan_menu`;
CREATE TABLE `sys_tenant_plan_menu` (
  `plan_id` bigint NOT NULL COMMENT '套餐ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`plan_id`,`menu_id`) USING BTREE,
  KEY `idx_plan_menu_menu_id` (`menu_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='租户套餐菜单关联表';

-- ----------------------------
-- Records of sys_tenant_plan_menu
-- ----------------------------
BEGIN;
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 3);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 3);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 5);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 5);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 6);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 6);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 7);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 7);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 8);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 8);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 9);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 9);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 10);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 10);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 210);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 210);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 210);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 220);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 220);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 220);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 240);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 240);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 240);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 250);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 250);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 250);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 251);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 251);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 251);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 260);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 260);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 260);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 280);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 280);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 280);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 310);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 310);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 501);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 501);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 502);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 502);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 503);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 503);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 504);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 504);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 601);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 601);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 701);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 701);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 702);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 702);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 703);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 703);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 704);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 704);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 705);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 705);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 706);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 706);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 707);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 707);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 708);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 708);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 709);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 709);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 801);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 801);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 802);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 802);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 803);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 803);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 804);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 804);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 805);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 805);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 910);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 910);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 911);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 911);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 912);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 912);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 913);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 913);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2101);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2101);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2101);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2102);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2102);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2102);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2103);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2103);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2103);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2104);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2104);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2104);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2105);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2105);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2105);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2106);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2106);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2106);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2107);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2107);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2107);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2201);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2201);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2201);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2202);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2202);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2202);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2203);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2203);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2203);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2204);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2204);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2204);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2205);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2205);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2205);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2401);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2401);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2401);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2402);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2402);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2402);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2403);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2403);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2403);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2404);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2404);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2404);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2501);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2501);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2501);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2502);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2502);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2502);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2503);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2503);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2503);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2504);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2504);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2504);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2511);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2511);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2511);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2512);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2512);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2512);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2513);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2513);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2513);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2514);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2514);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2514);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2801);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2801);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2801);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2802);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2802);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2802);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2803);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2803);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2803);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2804);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2804);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2804);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2805);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2805);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2805);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (1, 2806);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2806);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2806);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2807);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2808);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2809);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2809);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2810);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2810);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2811);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2812);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2813);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2814);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2816);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2817);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2818);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2819);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2820);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2821);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2822);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2823);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2824);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2825);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2826);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2827);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2828);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2829);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2830);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2831);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2832);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2833);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2834);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2835);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2836);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2837);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2838);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2839);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2840);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2841);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2842);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2843);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2844);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2845);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2846);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2847);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2848);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2849);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2850);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2851);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2852);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2853);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2854);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2855);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2856);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2857);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2858);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2859);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2860);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2861);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2862);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2863);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2864);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2865);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2866);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2867);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2868);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2869);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2870);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2871);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2872);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2873);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2874);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2875);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2876);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2876);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2877);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2877);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2878);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2878);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2879);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2879);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2880);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2880);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2881);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2881);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2882);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2882);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2883);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2883);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2884);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2884);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2885);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2885);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2886);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2886);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2887);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2887);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2888);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2888);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2889);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2889);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2890);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2890);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2891);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2891);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2892);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2892);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2893);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2893);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2894);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2894);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2895);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2895);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2896);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2896);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2897);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2897);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2898);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2898);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2899);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2899);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2900);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2900);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2901);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2901);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2902);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2902);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2903);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2903);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2904);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2904);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2905);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2905);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2906);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2906);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2907);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2907);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2908);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2908);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2909);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2909);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2910);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2910);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2911);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2911);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2912);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2912);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2913);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2913);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2914);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2914);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2915);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2915);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2916);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2916);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2917);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2917);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2918);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2918);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2919);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2919);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (2, 2920);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2920);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2921);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2922);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2923);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2924);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2925);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2926);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2927);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2928);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2929);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2930);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2931);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2932);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2933);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2934);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2935);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2936);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2937);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2938);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2939);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2940);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2941);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2942);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2943);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2944);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2945);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2946);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2947);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2948);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2949);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2950);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2951);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2952);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2953);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2954);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2955);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2956);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2957);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2958);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2959);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2960);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2961);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2962);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2963);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2964);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2965);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2966);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2967);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2968);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2969);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2970);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2971);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2972);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2973);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2974);
INSERT INTO `sys_tenant_plan_menu` (`plan_id`, `menu_id`) VALUES (3, 2975);
COMMIT;

-- ----------------------------
-- Table structure for sys_tenant_wx_app
-- ----------------------------
DROP TABLE IF EXISTS `sys_tenant_wx_app`;
CREATE TABLE `sys_tenant_wx_app` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tenant_id` bigint NOT NULL COMMENT '租户ID',
  `wx_appid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '微信小程序ID',
  `app_secret` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '小程序/公众号密钥',
  `app_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '应用名称',
  `app_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'MINI_PROGRAM' COMMENT '应用类型: MINI_PROGRAM-小程序, OFFICIAL_ACCOUNT-公众号',
  `status` tinyint DEFAULT '1' COMMENT '状态: 0-禁用, 1-启用',
  `wx_appname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '微信小程序名称',
  `registered_email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '微信小程序注册邮箱',
  `is_default` tinyint DEFAULT '0' COMMENT '是否为默认小程序',
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0' COMMENT '逻辑删除：0-未删除 1-已删除',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_tenant_wx` (`tenant_id`,`wx_appid`) USING BTREE,
  UNIQUE KEY `uk_wx_appid` (`wx_appid`) USING BTREE,
  KEY `idx_wx_appid` (`wx_appid`) USING BTREE,
  KEY `idx_tenant_app_type` (`tenant_id`,`app_type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='租户与微信小程序关联表';

-- ----------------------------
-- Records of sys_tenant_wx_app
-- ----------------------------
BEGIN;
INSERT INTO `sys_tenant_wx_app` (`id`, `tenant_id`, `wx_appid`, `app_secret`, `app_name`, `app_type`, `status`, `wx_appname`, `registered_email`, `is_default`, `is_deleted`, `create_time`, `update_time`) VALUES (1, 5, 'wxe510ad6d4d60bfa8', '1839111563bcf001bae776543c31829f', '可我不敌心动', 'MINI_PROGRAM', 1, '可我不敌心动', '1', 0, 0, '2026-03-19 17:56:12', '2026-04-15 17:47:44');
INSERT INTO `sys_tenant_wx_app` (`id`, `tenant_id`, `wx_appid`, `app_secret`, `app_name`, `app_type`, `status`, `wx_appname`, `registered_email`, `is_default`, `is_deleted`, `create_time`, `update_time`) VALUES (2, 0, 'wxda125635c09f641a', 'wxda125635c09f641a', '可我不敌心软', 'MINI_PROGRAM', 1, '可我不敌心软', '1', 0, 0, '2026-03-19 17:56:25', '2026-06-12 15:33:35');
INSERT INTO `sys_tenant_wx_app` (`id`, `tenant_id`, `wx_appid`, `app_secret`, `app_name`, `app_type`, `status`, `wx_appname`, `registered_email`, `is_default`, `is_deleted`, `create_time`, `update_time`) VALUES (3, 3, 'wxe0e6720ed2db3937', '198ba269116e97343dae40cf88bfa232', '可我不敌心欢', 'MINI_PROGRAM', 1, '可我不敌心欢', '1', 0, 0, '2026-03-19 17:56:42', '2026-04-07 21:44:32');
INSERT INTO `sys_tenant_wx_app` (`id`, `tenant_id`, `wx_appid`, `app_secret`, `app_name`, `app_type`, `status`, `wx_appname`, `registered_email`, `is_default`, `is_deleted`, `create_time`, `update_time`) VALUES (4, 4, 'wxd25369beff763442', '67b14cf2ca92be87ad6e170bfb1d750c', '可我不敌心疼', 'MINI_PROGRAM', 1, '可我不敌心疼', '2819850488@qq.com', 1, 0, '2026-03-19 19:18:02', '2026-04-15 17:48:28');
INSERT INTO `sys_tenant_wx_app` (`id`, `tenant_id`, `wx_appid`, `app_secret`, `app_name`, `app_type`, `status`, `wx_appname`, `registered_email`, `is_default`, `is_deleted`, `create_time`, `update_time`) VALUES (5, 0, 'ambitiouschild', 'xx', '可我不敌可爱', '', 1, '可我不敌可爱', 'xx', 1, 0, '2026-04-07 21:38:54', '2026-07-05 10:29:12');
COMMIT;

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `tenant_id` bigint DEFAULT '0' COMMENT '租户ID',
  `username` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '用户名',
  `nickname` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '昵称',
  `gender` tinyint(1) DEFAULT '1' COMMENT '性别((1-男 2-女 0-保密)',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '密码',
  `dept_id` int DEFAULT NULL COMMENT '部门ID',
  `open_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '微信openid，用于微信登录',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '用户头像',
  `mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '联系方式',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态(1-正常 0-禁用)',
  `email` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '用户邮箱',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `create_by` bigint DEFAULT NULL COMMENT '创建人ID',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `update_by` bigint DEFAULT NULL COMMENT '修改人ID',
  `is_deleted` tinyint(1) DEFAULT '0' COMMENT '逻辑删除标识(0-未删除 1-已删除)',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_username_tenant` (`username`,`tenant_id`,`is_deleted`) USING BTREE,
  KEY `idx_tenant_id` (`tenant_id`) USING BTREE,
  KEY `idx_openid` (`open_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='系统用户表';

-- ----------------------------
-- Records of sys_user
-- ----------------------------
BEGIN;
INSERT INTO `sys_user` (`id`, `tenant_id`, `username`, `nickname`, `gender`, `password`, `dept_id`, `open_id`, `avatar`, `mobile`, `status`, `email`, `create_time`, `create_by`, `update_time`, `update_by`, `is_deleted`) VALUES (1, 0, 'root', '平台租户超级管理员', 0, '{bcrypt}$2a$10$xVWsNOhHrCxh5UbpCE7/HuJ.PAOKcYAqRxD2CO2nVnJS.IAXkr5aq', NULL, NULL, 'https://cdn.aioveu.com/aioveu/1001/image/20260313/394a14547737403c806261d1022429c4.png', '18812345677', 1, 'youlaitech@163.com', '2026-02-20 18:09:09', NULL, '2026-02-20 18:09:09', NULL, 0);
INSERT INTO `sys_user` (`id`, `tenant_id`, `username`, `nickname`, `gender`, `password`, `dept_id`, `open_id`, `avatar`, `mobile`, `status`, `email`, `create_time`, `create_by`, `update_time`, `update_by`, `is_deleted`) VALUES (2, 0, 'admin', '平台租户系统管理员', 1, '{bcrypt}$2a$10$xVWsNOhHrCxh5UbpCE7/HuJ.PAOKcYAqRxD2CO2nVnJS.IAXkr5aq', 1, NULL, 'https://foruda.gitee.com/images/1723603502796844527/03cdca2a_716974.gif', '18812345678', 1, 'youlaitech@163.com', '2026-02-20 18:09:09', NULL, '2026-02-20 18:09:09', NULL, 0);
INSERT INTO `sys_user` (`id`, `tenant_id`, `username`, `nickname`, `gender`, `password`, `dept_id`, `open_id`, `avatar`, `mobile`, `status`, `email`, `create_time`, `create_by`, `update_time`, `update_by`, `is_deleted`) VALUES (3, 0, 'test', '平台租户测试天命人', 1, '{bcrypt}$2a$10$xVWsNOhHrCxh5UbpCE7/HuJ.PAOKcYAqRxD2CO2nVnJS.IAXkr5aq', 3, NULL, 'https://foruda.gitee.com/images/1723603502796844527/03cdca2a_716974.gif', '18812345679', 1, 'youlaitech@163.com', '2026-02-20 18:09:10', NULL, '2026-02-20 18:09:10', NULL, 0);
INSERT INTO `sys_user` (`id`, `tenant_id`, `username`, `nickname`, `gender`, `password`, `dept_id`, `open_id`, `avatar`, `mobile`, `status`, `email`, `create_time`, `create_by`, `update_time`, `update_by`, `is_deleted`) VALUES (4, 1, 'admin', '演示租户管理员', 1, '{bcrypt}$2a$10$xVWsNOhHrCxh5UbpCE7/HuJ.PAOKcYAqRxD2CO2nVnJS.IAXkr5aq', 4, NULL, 'https://foruda.gitee.com/images/1723603502796844527/03cdca2a_716974.gif', '18812345680', 1, 'demo@youlai.tech', '2026-02-20 18:09:10', NULL, '2026-02-20 18:09:10', NULL, 0);
INSERT INTO `sys_user` (`id`, `tenant_id`, `username`, `nickname`, `gender`, `password`, `dept_id`, `open_id`, `avatar`, `mobile`, `status`, `email`, `create_time`, `create_by`, `update_time`, `update_by`, `is_deleted`) VALUES (5, 1, 'test', '演示测试人员', 1, '{bcrypt}$2a$10$xVWsNOhHrCxh5UbpCE7/HuJ.PAOKcYAqRxD2CO2nVnJS.IAXkr5aq', 6, NULL, 'https://foruda.gitee.com/images/1723603502796844527/03cdca2a_716974.gif', '18812345681', 1, 'test@youlai.tech', '2026-02-20 18:09:10', NULL, '2026-02-20 18:09:10', NULL, 0);
INSERT INTO `sys_user` (`id`, `tenant_id`, `username`, `nickname`, `gender`, `password`, `dept_id`, `open_id`, `avatar`, `mobile`, `status`, `email`, `create_time`, `create_by`, `update_time`, `update_by`, `is_deleted`) VALUES (6, 0, 'dept_manager', '部门主管', 1, '{bcrypt}$2a$10$xVWsNOhHrCxh5UbpCE7/HuJ.PAOKcYAqRxD2CO2nVnJS.IAXkr5aq', 1, NULL, 'https://foruda.gitee.com/images/1723603502796844527/03cdca2a_716974.gif', '18812345680', 1, 'manager@youlaitech.com', '2026-02-20 18:09:10', NULL, '2026-02-20 18:09:10', NULL, 0);
INSERT INTO `sys_user` (`id`, `tenant_id`, `username`, `nickname`, `gender`, `password`, `dept_id`, `open_id`, `avatar`, `mobile`, `status`, `email`, `create_time`, `create_by`, `update_time`, `update_by`, `is_deleted`) VALUES (7, 0, 'dept_member', '部门成员', 1, '{bcrypt}$2a$10$xVWsNOhHrCxh5UbpCE7/HuJ.PAOKcYAqRxD2CO2nVnJS.IAXkr5aq', 1, NULL, 'https://foruda.gitee.com/images/1723603502796844527/03cdca2a_716974.gif', '18812345681', 1, 'member@youlaitech.com', '2026-02-20 18:09:10', NULL, '2026-02-20 18:09:10', NULL, 0);
INSERT INTO `sys_user` (`id`, `tenant_id`, `username`, `nickname`, `gender`, `password`, `dept_id`, `open_id`, `avatar`, `mobile`, `status`, `email`, `create_time`, `create_by`, `update_time`, `update_by`, `is_deleted`) VALUES (8, 0, 'employee', '普通员工', 1, '{bcrypt}$2a$10$xVWsNOhHrCxh5UbpCE7/HuJ.PAOKcYAqRxD2CO2nVnJS.IAXkr5aq', 2, NULL, 'https://foruda.gitee.com/images/1723603502796844527/03cdca2a_716974.gif', '18812345682', 1, 'employee@youlaitech.com', '2026-02-20 18:09:10', NULL, '2026-02-20 18:09:10', NULL, 0);
INSERT INTO `sys_user` (`id`, `tenant_id`, `username`, `nickname`, `gender`, `password`, `dept_id`, `open_id`, `avatar`, `mobile`, `status`, `email`, `create_time`, `create_by`, `update_time`, `update_by`, `is_deleted`) VALUES (9, 0, 'custom_user', '自定义权限用户', 1, '{bcrypt}$2a$10$xVWsNOhHrCxh5UbpCE7/HuJ.PAOKcYAqRxD2CO2nVnJS.IAXkr5aq', 3, NULL, 'https://foruda.gitee.com/images/1723603502796844527/03cdca2a_716974.gif', '18812345683', 1, 'custom@youlaitech.com', '2026-02-20 18:09:10', NULL, '2026-02-20 18:09:10', NULL, 0);
INSERT INTO `sys_user` (`id`, `tenant_id`, `username`, `nickname`, `gender`, `password`, `dept_id`, `open_id`, `avatar`, `mobile`, `status`, `email`, `create_time`, `create_by`, `update_time`, `update_by`, `is_deleted`) VALUES (10, 3, 'xinhuan', '可我不敌心欢管理员', 1, '{bcrypt}$2a$10$GkjbOuqB/FbLnjnOmoWLmOyufWjQVCGcqLWCn.OMJUDGoYJEt/1aG', 7, NULL, 'https://cdn.aioveu.com/aioveu/1001/image/20260420/481dfeddb3424d80aada8d9aabf4b424.png', NULL, 1, NULL, '2026-04-07 16:12:19', 1, '2026-04-07 16:12:19', NULL, 0);
INSERT INTO `sys_user` (`id`, `tenant_id`, `username`, `nickname`, `gender`, `password`, `dept_id`, `open_id`, `avatar`, `mobile`, `status`, `email`, `create_time`, `create_by`, `update_time`, `update_by`, `is_deleted`) VALUES (11, 4, 'xinteng', '可我不敌心疼管理员', 1, '{bcrypt}$2a$10$RzIjJ5SrVtguFNJdGADzI.1xXkFAgjepq00yGOKWX6hSoo5pn2IbG', 8, NULL, NULL, NULL, 1, NULL, '2026-04-15 17:44:57', 1, '2026-04-15 17:44:57', NULL, 0);
INSERT INTO `sys_user` (`id`, `tenant_id`, `username`, `nickname`, `gender`, `password`, `dept_id`, `open_id`, `avatar`, `mobile`, `status`, `email`, `create_time`, `create_by`, `update_time`, `update_by`, `is_deleted`) VALUES (12, 5, 'xindong', '可我不敌心动管理员', 1, '{bcrypt}$2a$10$iQSSFDF8Q.0YfAWKaCDh8eQ/IVW9n2GPeqEtAV.pUoteoxKUAq/E6', 9, NULL, NULL, NULL, 1, NULL, '2026-04-15 17:45:50', 1, '2026-04-15 17:45:50', NULL, 0);
COMMIT;

-- ----------------------------
-- Table structure for sys_user_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_notice`;
CREATE TABLE `sys_user_notice` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `notice_id` bigint NOT NULL COMMENT '公共通知id',
  `user_id` bigint NOT NULL COMMENT '用户id',
  `tenant_id` bigint DEFAULT '0' COMMENT '租户ID',
  `is_read` bigint DEFAULT '0' COMMENT '读取状态（0: 未读, 1: 已读）',
  `read_time` datetime DEFAULT NULL COMMENT '阅读时间',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `is_deleted` tinyint DEFAULT '0' COMMENT '逻辑删除(0: 未删除, 1: 已删除)',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_tenant_id` (`tenant_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='用户通知公告关联表';

-- ----------------------------
-- Records of sys_user_notice
-- ----------------------------
BEGIN;
INSERT INTO `sys_user_notice` (`id`, `notice_id`, `user_id`, `tenant_id`, `is_read`, `read_time`, `create_time`, `update_time`, `is_deleted`) VALUES (1, 1, 2, 0, 1, NULL, '2026-02-20 18:09:16', '2026-02-20 18:09:16', 0);
INSERT INTO `sys_user_notice` (`id`, `notice_id`, `user_id`, `tenant_id`, `is_read`, `read_time`, `create_time`, `update_time`, `is_deleted`) VALUES (2, 2, 2, 0, 1, NULL, '2026-02-20 18:09:16', '2026-02-20 18:09:16', 0);
INSERT INTO `sys_user_notice` (`id`, `notice_id`, `user_id`, `tenant_id`, `is_read`, `read_time`, `create_time`, `update_time`, `is_deleted`) VALUES (3, 3, 2, 0, 1, NULL, '2026-02-20 18:09:16', '2026-02-20 18:09:16', 0);
INSERT INTO `sys_user_notice` (`id`, `notice_id`, `user_id`, `tenant_id`, `is_read`, `read_time`, `create_time`, `update_time`, `is_deleted`) VALUES (4, 4, 2, 0, 1, NULL, '2026-02-20 18:09:16', '2026-02-20 18:09:16', 0);
INSERT INTO `sys_user_notice` (`id`, `notice_id`, `user_id`, `tenant_id`, `is_read`, `read_time`, `create_time`, `update_time`, `is_deleted`) VALUES (5, 5, 2, 0, 1, NULL, '2026-02-20 18:09:17', '2026-02-20 18:09:17', 0);
INSERT INTO `sys_user_notice` (`id`, `notice_id`, `user_id`, `tenant_id`, `is_read`, `read_time`, `create_time`, `update_time`, `is_deleted`) VALUES (6, 6, 2, 0, 1, NULL, '2026-02-20 18:09:17', '2026-02-20 18:09:17', 0);
INSERT INTO `sys_user_notice` (`id`, `notice_id`, `user_id`, `tenant_id`, `is_read`, `read_time`, `create_time`, `update_time`, `is_deleted`) VALUES (7, 7, 2, 0, 1, NULL, '2026-02-20 18:09:17', '2026-02-20 18:09:17', 0);
INSERT INTO `sys_user_notice` (`id`, `notice_id`, `user_id`, `tenant_id`, `is_read`, `read_time`, `create_time`, `update_time`, `is_deleted`) VALUES (8, 8, 2, 0, 1, NULL, '2026-02-20 18:09:17', '2026-02-20 18:09:17', 0);
INSERT INTO `sys_user_notice` (`id`, `notice_id`, `user_id`, `tenant_id`, `is_read`, `read_time`, `create_time`, `update_time`, `is_deleted`) VALUES (9, 9, 2, 0, 1, NULL, '2026-02-20 18:09:17', '2026-02-20 18:09:17', 0);
INSERT INTO `sys_user_notice` (`id`, `notice_id`, `user_id`, `tenant_id`, `is_read`, `read_time`, `create_time`, `update_time`, `is_deleted`) VALUES (10, 10, 2, 0, 1, NULL, '2026-02-20 18:09:17', '2026-02-20 18:09:17', 0);
COMMIT;

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role` (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `tenant_id` bigint DEFAULT '0' COMMENT '租户ID',
  PRIMARY KEY (`user_id`,`role_id`) USING BTREE,
  KEY `idx_user_role_tenant_id` (`tenant_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='用户角色关联表';

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
BEGIN;
INSERT INTO `sys_user_role` (`user_id`, `role_id`, `tenant_id`) VALUES (1, 1, 0);
INSERT INTO `sys_user_role` (`user_id`, `role_id`, `tenant_id`) VALUES (2, 2, 0);
INSERT INTO `sys_user_role` (`user_id`, `role_id`, `tenant_id`) VALUES (3, 3, 0);
INSERT INTO `sys_user_role` (`user_id`, `role_id`, `tenant_id`) VALUES (6, 4, 0);
INSERT INTO `sys_user_role` (`user_id`, `role_id`, `tenant_id`) VALUES (7, 5, 0);
INSERT INTO `sys_user_role` (`user_id`, `role_id`, `tenant_id`) VALUES (8, 6, 0);
INSERT INTO `sys_user_role` (`user_id`, `role_id`, `tenant_id`) VALUES (9, 7, 0);
INSERT INTO `sys_user_role` (`user_id`, `role_id`, `tenant_id`) VALUES (4, 13, 1);
INSERT INTO `sys_user_role` (`user_id`, `role_id`, `tenant_id`) VALUES (4, 15, 1);
INSERT INTO `sys_user_role` (`user_id`, `role_id`, `tenant_id`) VALUES (5, 14, 1);
INSERT INTO `sys_user_role` (`user_id`, `role_id`, `tenant_id`) VALUES (10, 16, 3);
INSERT INTO `sys_user_role` (`user_id`, `role_id`, `tenant_id`) VALUES (11, 17, 4);
INSERT INTO `sys_user_role` (`user_id`, `role_id`, `tenant_id`) VALUES (12, 18, 5);
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
