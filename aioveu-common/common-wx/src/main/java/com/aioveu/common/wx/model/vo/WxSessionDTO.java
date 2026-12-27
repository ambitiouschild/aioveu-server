package com.aioveu.common.wx.model.vo;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.io.Serial;
import java.io.Serializable;

/**
 * @ClassName WxSessionDTO
 * @Description: TODO 微信配置信息
 * @Author aioveus
 * @Author 可我不敌可爱
 * @Creed: Talk is cheap,show me the code
 * @Date 2026/12/27 12:12
 * @Version: 1.0
 **/

@Schema(description ="微信配置信息视图对象")
@Data
public class WxSessionDTO implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;

    @Schema(description="openId")
    private String openId;

    @Schema(description="sessionKey")
    private String sessionKey;

    @Schema(description="unionId")
    private String unionId;

    @Schema(description="失败错误信息")
    private String errMsg;   // 失败时填

}
