package com.aioveu.tenant.api;

import com.aioveu.common.core.annotation.Log;
import com.aioveu.common.core.enums.LogModuleEnum;
import com.aioveu.common.core.result.Result;
import com.aioveu.common.security.core.model.dto.UserAuthCredentials;
import com.aioveu.feign.config.FeignDecoderConfiguration;
import com.aioveu.tenant.api.fallback.TenantFeignFallbackClient;
import com.aioveu.tenant.dto.ManagerMenuCategoryWithItemsVO;
import com.aioveu.tenant.dto.ManagerMenuHomeBannerVo;
import com.aioveu.tenant.dto.ManagerMenuHomeCategoryVo;
import com.aioveu.tenant.dto.TenantVO;
import com.aioveu.tenant.dto.TenantWxAppInfo;
import com.aioveu.tenant.dto.TenantWxAppVo;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

/**
 * @ClassName: TenantFeignClient
 * @Description TODO
 * @Author 可我不敌可爱
 * @Author 雒世松
 * @Date 2026/2/23 20:46
 * @Version 1.0
 **/


@FeignClient(value = "aioveu-tenant",
        fallback = TenantFeignFallbackClient.class,
        configuration = {FeignDecoderConfiguration.class}
        )
//如果服务提供方返回的是 Result<List<TenantVO>>这类包装对象，
// 那么客户端的 Feign 接口方法返回值也需要改为 Result<List<TenantVO>>，或者定义一个对应的 ResponseEntity。
//或者必须解构
//这是一个典型的服务间接口契约不一致导致的序列化/反序列化错误。
// 需要对比并统一服务提供方和消费方关于 getAccessibleTenantsByUsername接口的返回值类型定义。

//@RequestMapping("/api/v1")  // FeignClient 接口上不允许使用 @RequestMapping注解。需要在每个方法上写完整路径。
public interface TenantFeignClient {

    /**
     * 根据用户名和租户ID获取认证信息（用于多租户登录）
     *
     * @param username 用户名
     * @param tenantId 租户ID
     * @return {@link UserAuthCredentials}
     */
    @Operation(summary = "根据用户名和租户ID获取认证信息（用于多租户登录）", hidden = true)
    @GetMapping("/aioveu/api/v8/admin/tenant/users/{username}/{tenantId}/UserAuthCredentials")
    @Log(value = "根据用户名和租户ID获取认证信息（用于多租户登录）", module = LogModuleEnum.TENANT)
    Result<UserAuthCredentials> getUserAuthCredentialsByUsernameAndTenantId(@PathVariable String username, @PathVariable Long tenantId);


    /**
     * 获取当前用户的租户列表
     * <p>
     * 根据当前登录用户查询其所属的所有租户
     * </p>
     *
     * @return 租户列表
     */
    @Operation(summary = "新增:根据用户名获取可登录的租户列表")
    @GetMapping("/aioveu/api/v8/admin/tenant/users/tenants/{username}")
    @Log(value = "新增：根据用户名获取可登录的租户列表）", module = LogModuleEnum.TENANT)
    Result<List<TenantVO>> getAccessibleTenantsByUsername(@PathVariable String username);

    /**
     * 切换租户
     * <p>
     * 切换当前用户的租户上下文，需要验证用户是否有权限访问该租户
     * </p>
     *
     * @param tenantId 目标租户ID
     * @return 切换结果
     */
    @Operation(summary = "切换租户")
    @PostMapping("/aioveu/api/v8/admin/tenant/tenants/{tenantId}/switch")
    @Log(value = "新增：根据用户名获取可登录的租户列表）", module = LogModuleEnum.TENANT)
    Result<TenantVO> switchTenant(
            @Parameter(description = "租户ID") @PathVariable Long tenantId
    );

    /**
     * 检查用户是否可以访问指定租户
     * <p>
     * 验证该用户名在目标租户下是否存在账户
     * </p>
     *
     * @param userId   用户ID
     * @param tenantId 租户ID
     * @return true-可访问，false-不可访问
     */
    @Operation(summary = "检查用户是否可以访问指定租户")
    @GetMapping("/aioveu/api/v8/admin/tenant/tenants/canAccessTenant")
    @Log(value = "检查用户是否可以访问指定租户）", module = LogModuleEnum.TENANT)
    Result<Boolean> canAccessTenant(
            @Parameter(description = "用户ID") @RequestParam Long userId,
            @Parameter(description = "租户ID") @RequestParam Long tenantId
    );

    /**
     * 检查是否具备租户切换权限
     * <p>
     * 验证是否具备租户切换权限
     * </p>
     * @return true-可切换，false-不可切换
     */
    @Operation(summary = "检查是否具备租户切换权限")
    @GetMapping("/aioveu/api/v8/admin/tenant/tenants/hasTenantSwitchPermission")
    @Log(value = "检查是否具备租户切换权限）", module = LogModuleEnum.TENANT)
    Result<Boolean> hasTenantSwitchPermission();

    @Operation(summary = "通过 clientId 获取租户和小程序信息")
    @GetMapping("/aioveu/api/v8/app/tenant/oauth-client-wx-app/getTenantWxAppInfoByClientId") // ✅ 应该改为GET
    @Log(value = "通过 clientId 获取租户和小程序信息）", module = LogModuleEnum.TENANT)
    Result<TenantWxAppInfo> getTenantWxAppInfoByClientId(
            @Parameter(description = "客户端ID", required = true) @RequestParam("clientId") String  clientId
    );

    @Operation(summary = "通过 clientId 获取tenantId")
    @GetMapping("/aioveu/api/v8/app/tenant/oauth-client-wx-app/getTenantIdByClientId") // ✅ 应该改为GET
    @Log(value = "通过 clientId 获取tenantId）", module = LogModuleEnum.TENANT)
    Result<Long> getTenantIdByClientId(
            @Parameter(description = "客户端ID", required = true) @RequestParam("clientId") String  clientId
    );


    @Operation(summary = "通过 tenantId 获取租户和小程序信息")
    @GetMapping("/aioveu/api/v8/admin/tenant/oauth-client-wx-app/getTenantWxAppInfoByTenantId") // ✅ 应该改为GET
    @Log(value = "通过 tenantId 获取租户和小程序信息）", module = LogModuleEnum.TENANT)
    Result<TenantWxAppInfo> getTenantWxAppInfoByTenantId(
            @Parameter(description = "tenantId") @RequestParam("tenantId") Long  tenantId
    );

    //调用方拿到的已经是“解构后的对象”


    /**
     * 获取用户的工作台菜单（包含分类和菜单项）
     */

    @Operation(summary = "获取用户的工作台菜单（包含分类和菜单项）")
    @GetMapping("/aioveu/api/v8/app/tenant/manager-menu-category/categories-with-items")
    Result<List<ManagerMenuCategoryWithItemsVO>> getWorkbenchCategoriesWithItems(
            @RequestHeader("X-Tenant-Id") Long tenantId
    );



    @Operation(summary = "根据tenantId查询对应的管理端首页分类数据")
    @GetMapping("/aioveu/api/v8/app/tenant/manager-menu-home-category/page")
    Result<List<ManagerMenuHomeCategoryVo>> getManagerMenuHomeCategoryList(
            @RequestHeader("X-Tenant-Id") Long tenantId
    );


    @Operation(summary = "根据tenantId查询对应的管理端首页banners数据")
    @GetMapping("/aioveu/api/v8/app/tenant/manager-menu-home-banner/page")
    Result<List<ManagerMenuHomeBannerVo>> getManagerMenuHomeBanners(
            @RequestHeader("X-Tenant-Id") Long tenantId
    );

    @Operation(summary = "通过 tenantId 获取租户微信配置")
    @GetMapping("/aioveu/api/v8/admin/tenant/tenant-wx-app/getConfigByTenantId/{tenantId}")
    Result<TenantWxAppVo> getWxConfigByTenantId(
            @PathVariable Long tenantId
    );

}
