package com.aioveu.ums.aioveu01Member.model.form;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.Setter;

import java.io.Serial;
import java.io.Serializable;

/**
 * @ClassName: MemberCompleteForm
 * @Description TODO  完善会员资料（昵称/头像/手机号）表单对象
 * @Author 可我不敌可爱
 * @Author 雒世松
 * @Date 2026/12/24 18:55
 * @Version 1.0
 **/


@Getter
@Setter
@Schema(description = "完善会员资料（昵称/头像/手机号）表单对象")
public class MemberCompleteForm implements Serializable {

    @Serial
    private static final long serialVersionUID = 1L;
    @Schema(description = "昵称")
    @Size(max=50, message="昵称长度不能超过50个字符")
    private String nickName;

    @Schema(description = "手机号")
    @Size(max=20, message="手机号长度不能超过20个字符")
    private String mobile;

    @Schema(description = "头像URL")
    @Size(max=255, message="头像URL长度不能超过255个字符")
    private String avatarUrl;

    private String phoneCode;  // 微信授权code
}
