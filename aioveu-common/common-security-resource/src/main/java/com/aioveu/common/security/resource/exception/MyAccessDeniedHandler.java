package com.aioveu.common.security.resource.exception;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.aioveu.common.core.result.Result;
import com.aioveu.common.core.result.ResultCode;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.web.access.AccessDeniedHandler;
import org.springframework.stereotype.Component;

import java.io.IOException;
/**
 * @Description: TODO 自定义无权限异常
 * @Author: 雒世松
 * @Date: 2025/6/5 16:11
 * @param
 * @return:
 **/

@Slf4j
@Component
public class MyAccessDeniedHandler implements AccessDeniedHandler {

    @Override
    public void handle(HttpServletRequest request, HttpServletResponse response, AccessDeniedException accessDeniedException) throws IOException, ServletException {

        // ✅ 加这三行，403 一定经过这
        log.error("🔥🔥🔥 ACCESS_DENIED_403 uri={}", request.getRequestURI());
        log.error("🔥🔥🔥 ACCESS_DENIED_403 msg={}", accessDeniedException.getMessage(), accessDeniedException);

        response.setContentType("application/json");
        response.setStatus(HttpServletResponse.SC_FORBIDDEN);
        ObjectMapper mapper = new ObjectMapper();
        mapper.writeValue(response.getOutputStream(), Result.failed(ResultCode.ACCESS_UNAUTHORIZED));
    }
}
