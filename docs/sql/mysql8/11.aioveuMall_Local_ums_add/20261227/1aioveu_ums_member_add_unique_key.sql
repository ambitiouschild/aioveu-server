


-- 看索引结构
SHOW INDEX FROM ums_member

     -- 删旧的单列唯一
ALTER TABLE ums_member DROP INDEX uk_mobile;
ALTER TABLE ums_member DROP INDEX uk_openid;

-- 建联合唯一（租户内手机号唯一）
ALTER TABLE ums_member ADD UNIQUE KEY uk_mobile_tenant (mobile, tenant_id);

ALTER TABLE ums_member ADD UNIQUE KEY uk_openid_tenant (open_id, tenant_id);