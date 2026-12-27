package com.aioveu.common.wx.config;

import com.aioveu.common.wx.config.property.WxApiProperties;
import com.aioveu.common.wx.service.WxApiService;
import com.aioveu.common.wx.service.impl.WxApiServiceImpl;
import org.springframework.boot.autoconfigure.AutoConfiguration;
import org.springframework.boot.autoconfigure.condition.ConditionalOnMissingBean;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.context.annotation.Bean;
import org.springframework.data.redis.core.RedisTemplate;

/**
 * @ClassName WxAutoConfiguration
 * @Description: TODO 微信接口自动装配
 * @Author aioveus
 * @Author 可我不敌可爱
 * @Creed: Talk is cheap,show me the code
 * @Date 2026/12/27 12:26
 * @Version: 1.0
 **/

@AutoConfiguration   // Boot 3：等同于 @Configuration，但专为自动装配设计
@ConditionalOnProperty(prefix = "wx.api", name = "enabled", havingValue = "true", matchIfMissing = false)
@EnableConfigurationProperties(WxApiProperties.class)
public class WxAutoConfiguration {

    @Bean
    @ConditionalOnMissingBean
    public WxApiService wxApiService(RedisTemplate<String, String> redisTemplate,
                                     WxApiProperties props) {
        return new WxApiServiceImpl(redisTemplate, props);
    }
}
