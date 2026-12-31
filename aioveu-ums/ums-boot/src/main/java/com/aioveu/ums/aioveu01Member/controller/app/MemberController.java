package com.aioveu.ums.aioveu01Member.controller.app;


import com.aioveu.common.core.result.Result;
import com.aioveu.common.security.resource.helper.JwtSecurityUtils;
import com.aioveu.pms.model.vo.ProductHistoryVO;
import com.aioveu.ums.aioveu01Member.model.entity.UmsMember;
import com.aioveu.ums.aioveu01Member.model.form.MemberCompleteForm;
import com.aioveu.ums.aioveu01Member.model.vo.UmsMemberVO;
import com.aioveu.ums.aioveu01Member.service.UmsMemberService;
import com.aioveu.ums.dto.MemberAddressDTO;
import com.aioveu.ums.dto.MemberAuthDTO;
import com.aioveu.ums.dto.MemberRegisterDTO;
import com.aioveu.ums.dto.MemberRegisterForm;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Set;

@Slf4j
@Tag(name = "App-会员管理")
@RestController
@RequestMapping("/aioveu/api/v8/app/ums/members")
@RequiredArgsConstructor
public class MemberController {
    private final UmsMemberService memberService;

    @Operation(summary= "根据会员ID获取openId")
    @GetMapping("/{memberId}/openId")
    public Result<String> getOpenIdByMemberId(@Parameter(name = "会员ID") @PathVariable Long memberId) {
        UmsMember member = memberService.getOne(new LambdaQueryWrapper<UmsMember>()
                .eq(UmsMember::getId, memberId)
                .select(UmsMember::getOpenId));
        String openId = member.getOpenId();
        return Result.success(openId);
    }

    @Operation(summary= "注册会员")
    @PostMapping("/register")
    public Result<MemberRegisterDTO> registerMember(@RequestBody MemberRegisterForm memberRegisterForm) {
        MemberRegisterDTO memberRegisterDTO = memberService.registerMember(memberRegisterForm);
        return Result.success(memberRegisterDTO);
    }

    @Operation(summary= "完善会员资料（昵称/头像/手机号）")
    @PostMapping("/profile/complete")
    public Result<Void> completeProfile(@RequestBody MemberCompleteForm memberCompleteForm) {

        // memberId 从 token 取，不信任前端传的
        Long memberId = JwtSecurityUtils.getMemberId();
        Long tenantId = JwtSecurityUtils.getTenantId();      // 业务阶段 JWT 有
        boolean result = memberService.completeProfile(
                memberId, memberCompleteForm.getNickName(), memberCompleteForm.getAvatarUrl(),
                memberCompleteForm.getMobile(),memberCompleteForm.getPhoneCode(),tenantId
        );
        return Result.judge(result);
    }

    @Operation(summary= "获取登录会员信息")
    @GetMapping("/me")
    public Result<UmsMemberVO> getCurrMemberInfo() {
        log.error("🚨🚨🚨 CONTROLLER ME 进来了！！！");  // ← 加这行
//        UmsMemberVO umsMemberVO = memberService.getCurrMemberInfoByMemberId();
        UmsMemberVO umsMemberVO = memberService.getCurrMemberInfoByOpenIdAndTenantId();
        return Result.success(umsMemberVO);
    }

    @Operation(summary= "扣减会员余额")
    @PutMapping("/{memberId}/balances/_deduct")
    public Result deductBalance(@PathVariable Long memberId, @RequestParam Long amount) {
        boolean result = memberService.update(new LambdaUpdateWrapper<UmsMember>()
                .setSql("balance = balance - " + amount)
                .eq(UmsMember::getId, memberId));
        return Result.judge(result);
    }

    @Operation(summary= "添加浏览历史")
    @PostMapping("/view/history")
    public <T> Result<T> addProductViewHistory(@RequestBody ProductHistoryVO product) {
        Long memberId = JwtSecurityUtils.getMemberId();
        memberService.addProductViewHistory(product, memberId);
        return Result.success();
    }

    @Operation(summary= "获取浏览历史")
    @GetMapping("/view/history")
    public Result<Set<ProductHistoryVO>> getProductViewHistory() {
        Long memberId = JwtSecurityUtils.getMemberId();
        Set<ProductHistoryVO> historyList = memberService.getProductViewHistory(memberId);
        return Result.success(historyList);

    }

    @Operation(summary= "根据 openId 获取会员认证信息")
    @GetMapping("/openId/{openId}")
    public Result<MemberAuthDTO> getMemberByOpenId(@Parameter(name = "微信唯一身份标识") @PathVariable String openId) {
        MemberAuthDTO memberAuthInfo = memberService.getMemberByOpenId(openId);
        return Result.success(memberAuthInfo);
    }

    @Operation(summary= "根据 openId 和 tenantId 获取会员认证信息")
    @GetMapping("/openIdAndTenantId/{openId}")
    public Result<MemberAuthDTO> loadMemberByOpenIdAndTenantId(
            @PathVariable("openId") String openId,
            @RequestParam Long tenantId
    ){
        MemberAuthDTO memberAuthInfo = memberService.loadMemberByOpenIdAndTenantId(openId,tenantId);
        return Result.success(memberAuthInfo);
    }

    @Operation(summary= "根据手机号获取会员认证信息",hidden = true)
    @GetMapping("/mobile/{mobile}")
    public Result<MemberAuthDTO> getMemberByMobile(
            @Parameter(name = "手机号码") @PathVariable String mobile
    ) {
        MemberAuthDTO memberAuthInfo = memberService.getMemberByMobile(mobile);
        return Result.success(memberAuthInfo);
    }

    @Operation(summary ="获取会员地址列表")
    @GetMapping("/{memberId}/addresses")
    public Result<List<MemberAddressDTO>> listMemberAddress(
            @Parameter(name = "会员ID") @PathVariable Long memberId
    ) {
        List<MemberAddressDTO> addresses = memberService.listMemberAddress(memberId);
        return Result.success(addresses);
    }


}
