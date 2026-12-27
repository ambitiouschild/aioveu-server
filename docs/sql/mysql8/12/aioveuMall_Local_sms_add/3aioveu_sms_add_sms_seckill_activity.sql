-- 秒杀活动（场次）

-- ----------------------------
-- Table structure for sms_seckill_activity
-- ----------------------------
DROP TABLE IF EXISTS `sms_seckill_activity`;
CREATE TABLE `sms_seckill_activity`  (
                                      `id` bigint NOT NULL AUTO_INCREMENT,
                                      `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '活动名称，如 8点场',
                                      `start_time` datetime NULL DEFAULT NULL COMMENT '开始时间',
                                      `end_time` datetime NULL DEFAULT NULL COMMENT '结束时间',
                                      `status` tinyint(1) NOT NULL COMMENT '状态(1:开启；0:关闭)',
                                      `sort` int NULL DEFAULT NULL COMMENT '排序',
                                      `redirect_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '跳转链接',
                                      `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
                                      `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                      `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                      `deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-正常 1-删除',
                                      `version` int NOT NULL DEFAULT 0 COMMENT '版本号（用于乐观锁）',
                                      `tenant_id` bigint NOT NULL COMMENT '租户ID',
                                      PRIMARY KEY (`id`) USING BTREE,
                                      INDEX idx_time (start_time, end_time),
                                      INDEX `idx_tenant`(`tenant_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4
    COLLATE = utf8mb4_general_ci COMMENT = '秒杀活动场次' ROW_FORMAT = DYNAMIC;

-- 秒杀商品（活动-商品 关联）
CREATE TABLE sms_seckill_product (
                                     `id`              BIGINT PRIMARY KEY AUTO_INCREMENT,
                                     `activity_id`      BIGINT NOT NULL COMMENT '秒杀活动ID',
                                     `spu_id `         BIGINT NOT NULL COMMENT '商品SPU ID',
                                     `sku_id `         BIGINT COMMENT '参与秒杀的SKU，NULL表示全SKU',
                                     `seckill_price`    BIGINT NOT NULL COMMENT '秒杀价(分)',
                                     `seckill_stock`    INT    NOT NULL DEFAULT 0 COMMENT '秒杀库存',
                                     `limit_per_order`  INT    DEFAULT 1 COMMENT '每单限购',
                                     `status` tinyint(1) NOT NULL COMMENT '状态(1:开启；0:关闭)',
                                     `sort` int NULL DEFAULT NULL COMMENT '排序',
                                     `redirect_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '跳转链接',
                                     `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
                                     `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                     `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                     `deleted` tinyint(1) NOT NULL DEFAULT 0 COMMENT '逻辑删除：0-正常 1-删除',
                                     `version` int NOT NULL DEFAULT 0 COMMENT '版本号（用于乐观锁）',
                                     `tenant_id` bigint NOT NULL COMMENT '租户ID',
                                     UNIQUE KEY uk_activity_spu_sku (activity_id, spu_id, sku_id, tenant_id),
                                     INDEX idx_spu (spu_id),
                                     INDEX `idx_tenant`(`tenant_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4
    COLLATE = utf8mb4_general_ci COMMENT = '秒杀商品' ROW_FORMAT = DYNAMIC;


