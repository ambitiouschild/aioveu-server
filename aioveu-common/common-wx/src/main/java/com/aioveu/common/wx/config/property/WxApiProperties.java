package com.aioveu.common.wx.config.property;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;

/**
 * @ClassName WxApiProperties
 * @Description: TODO 微信接口配置属性
 * @Author aioveus
 * @Author 可我不敌可爱
 * @Creed: Talk is cheap,show me the code
 * @Date 2026/12/27 12:22
 * @Version: 1.0
 **/

@ConfigurationProperties(prefix = "wx.api")
@Data
public class WxApiProperties {

    private boolean enabled = true;
    private String tokenUrl = "https://api.weixin.qq.com/cgi-bin/token";
    private String jscode2sessionUrl = "https://api.weixin.qq.com/sns/jscode2session";
    private String phoneUrl = "https://api.weixin.qq.com/wxa/business/getuserphonenumber";
    private int readTimeout = 10000;
    private long tokenCacheOffsetSeconds = 300;
}
