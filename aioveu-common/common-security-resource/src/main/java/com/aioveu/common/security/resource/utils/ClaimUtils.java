package com.aioveu.common.security.resource.utils;


import lombok.extern.slf4j.Slf4j;
import org.springframework.security.oauth2.jwt.Jwt;

import java.math.BigInteger;

/**
 * @ClassName: GetClaimAsLong
 * @Description TODO
 * @Author aioveu
 * @Author 雒世松
 * @Date 2026/7/3 2:11
 * @Version 1.0
 **/
@Slf4j
public class ClaimUtils {

    public static Long getClaimAsLong(Jwt jwt, String claim) {
        if (jwt == null || claim == null) return null;
        Object v = jwt.getClaim(claim);
        if (v == null) return null;
        if (v instanceof Long) return (Long) v;
        if (v instanceof Integer) return ((Integer) v).longValue();
        if (v instanceof Short) return ((Short) v).longValue();
        if (v instanceof BigInteger) return ((BigInteger) v).longValue();
        if (v instanceof String s) {          // ✅ 兼容字符串 "14"
            try { return Long.valueOf(s); }
            catch (NumberFormatException e) { return null; }
        }
        return null;
    }
}
