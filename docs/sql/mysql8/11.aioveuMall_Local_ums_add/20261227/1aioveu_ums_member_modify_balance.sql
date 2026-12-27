


-- 想让新用户注册送点余额（比如 0.01 元体验金）
ALTER TABLE ums_member
    MODIFY COLUMN balance BIGINT NULL DEFAULT 1000 COMMENT '账户余额(分)，注册送10元体验金';