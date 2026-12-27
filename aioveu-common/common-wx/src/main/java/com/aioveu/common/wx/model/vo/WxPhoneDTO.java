package com.aioveu.common.wx.model.vo;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.io.Serial;
import java.io.Serializable;

/**
 * @ClassName WxSessionDTO
 * @Description: TODO 微信手机号信息
 * @Author aioveus
 * @Author 可我不敌可爱
 * @Creed: Talk is cheap,show me the code
 * @Date 2026/12/27 12:12
 * @Version: 1.0
 **/

@Schema(description ="微信手机号视图对象")
@Data
public class WxPhoneDTO implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;
    
    @Schema(description="手机号码-带区号")
    private String phoneNumber;      // 带区号可能

    @Schema(description="纯手机号")
    private String purePhoneNumber; // 纯号

    @Schema(description="国家编码")
    private String countryCode;

    @Schema(description="appid,watermark 校验用")
    private String appid;            // watermark 校验用

}
