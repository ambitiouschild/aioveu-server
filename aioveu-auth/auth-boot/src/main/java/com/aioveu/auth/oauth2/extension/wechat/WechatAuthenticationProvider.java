package com.aioveu.auth.oauth2.extension.wechat;

import cn.binarywang.wx.miniapp.api.WxMaService;
import cn.binarywang.wx.miniapp.bean.WxMaJscode2SessionResult;
import com.aioveu.auth.config.WxMiniAppConfiguration;
import com.aioveu.auth.model.MemberDetails;
import com.aioveu.auth.service.MemberDetailsService;
import com.aioveu.auth.util.OAuth2AuthenticationProviderUtils;
import com.aioveu.common.core.constant.JwtClaimConstants;
import com.aioveu.common.core.constant.RedisConstants;
import com.aioveu.common.core.result.Result;
import com.aioveu.tenant.api.TenantFeignClient;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import me.chanjar.weixin.common.error.WxErrorException;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.security.authentication.AuthenticationProvider;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.oauth2.core.AuthorizationGrantType;
import org.springframework.security.oauth2.core.ClaimAccessor;
import org.springframework.security.oauth2.core.ClientAuthenticationMethod;
import org.springframework.security.oauth2.core.OAuth2AccessToken;
import org.springframework.security.oauth2.core.OAuth2AuthenticationException;
import org.springframework.security.oauth2.core.OAuth2Error;
import org.springframework.security.oauth2.core.OAuth2ErrorCodes;
import org.springframework.security.oauth2.core.OAuth2RefreshToken;
import org.springframework.security.oauth2.core.OAuth2Token;
import org.springframework.security.oauth2.core.endpoint.OAuth2ParameterNames;
import org.springframework.security.oauth2.server.authorization.OAuth2Authorization;
import org.springframework.security.oauth2.server.authorization.OAuth2AuthorizationService;
import org.springframework.security.oauth2.server.authorization.OAuth2TokenType;
import org.springframework.security.oauth2.server.authorization.authentication.OAuth2AccessTokenAuthenticationToken;
import org.springframework.security.oauth2.server.authorization.authentication.OAuth2ClientAuthenticationToken;
import org.springframework.security.oauth2.server.authorization.client.RegisteredClient;
import org.springframework.security.oauth2.server.authorization.context.AuthorizationServerContextHolder;
import org.springframework.security.oauth2.server.authorization.token.DefaultOAuth2TokenContext;
import org.springframework.security.oauth2.server.authorization.token.OAuth2TokenContext;
import org.springframework.security.oauth2.server.authorization.token.OAuth2TokenGenerator;
import org.springframework.util.StringUtils;

import java.security.Principal;
import java.util.Map;

/**
 * @Description: TODO 微信授权认证 Provider
 *                      实现Spring Security的AuthenticationProvider接口，处理微信小程序的OAuth2认证流程
 *                      负责验证微信code、获取用户信息、生成访问令牌和刷新令牌
 *                      核心功能详细说明：
 *                          1. 认证流程概述
 *                              多步骤验证：客户端验证 → 微信API调用 → 用户信息加载 → 令牌生成
 *                              异常处理：每个步骤都有完善的错误处理和日志记录
 *                              标准兼容：严格遵循OAuth2.0和Spring Security规范
 *                          2. 微信集成流程
 *                              Code验证：通过微信code2Session接口验证临时登录凭证
 *                              OpenID获取：从微信响应中提取用户唯一标识openId
 *                              错误处理：捕获微信API异常并转换为认证异常
 *                          3. 令牌生成策略
 *                              访问令牌：Bearer类型的JWT令牌，包含用户身份和权限信息
 *                              刷新令牌：条件性生成，不提供给公共客户端以增强安全性
 *                              声明支持：支持JWT声明，便于资源服务器验证
 *                          4. 安全考虑
 *                              客户端验证：确保只有注册的客户端可以使用微信认证流程
 *                              公共客户端限制：不为公共客户端生成刷新令牌
 *                              令牌存储：授权信息持久化到数据库，支持令牌撤销和验证
 *                          5. 扩展性设计
 *                              依赖注入：通过构造函数注入，支持不同的实现替换
 *                              参数验证：使用断言确保组件正确初始化
 *                              类型安全：支持方法确保只处理对应的认证令牌类型
 *                              这个Provider是OAuth2授权服务器的核心组件，将微信小程序的登录流程无缝集成到标准的OAuth2认证框架中，
 *                              为前端应用提供了安全、标准的认证解决方案
 * @Author: 雒世松
 * @Date: 2025/6/5 17:49
 * @param
 * @return:
 **/

@Slf4j
@RequiredArgsConstructor   // Lombok注解，自动注入final字段的依赖
public class WechatAuthenticationProvider implements AuthenticationProvider {


    /**
     * OAuth2错误文档URI（RFC 6749标准文档）
     */
    private static final String ERROR_URI = "https://datatracker.ietf.org/doc/html/rfc6749#section-5.2";

    // 依赖注入的组件
    private final OAuth2AuthorizationService authorizationService;   // OAuth2授权服务，用于保存授权信息
    private final OAuth2TokenGenerator<? extends OAuth2Token> tokenGenerator;  // OAuth2令牌生成器

    private final MemberDetailsService memberDetailsService;  // 会员详情服务，用于加载用户信息

    private final WxMaService wxMaService;
    private final StringRedisTemplate stringRedisTemplate;
    private final WxMiniAppConfiguration wxMiniAppConfiguration; // ✅ 不再是 @Autowired

    // 微信小程序服务，用于调用微信API
    private final TenantFeignClient tenantFeignClient;

    /**
     *  TODO 构造函数，依赖注入必要的服务组件
     *
     * Constructs an {@code OAuth2ResourceOwnerPasswordAuthenticationProviderNew} using the provided parameters.
     *
     * @param authorizationService the authorization service  授权服务，不能为null
     * @param tokenGenerator       the token generator  令牌生成器，不能为null
     * @param memberDetailsService 会员详情服务，不能为null
     * @param wxMaService 微信小程序服务，不能为null
     */
//    public WechatAuthenticationProvider(
//            OAuth2AuthorizationService authorizationService,
//            OAuth2TokenGenerator<? extends OAuth2Token> tokenGenerator,
//            MemberDetailsService memberDetailsService,
//            WxMaService wxMaService,
//            RedisTemplate<String, Object> redisTemplate,
//            WxMiniAppConfig wxMiniAppConfig // ✅ 构造函数注入
//
//    ) {
//
//        log.info("使用断言验证参数非空，确保组件正确初始化");
//        Assert.notNull(authorizationService, "authorizationService cannot be null");
//        Assert.notNull(tokenGenerator, "tokenGenerator cannot be null");
//        Assert.notNull(memberDetailsService, "userDetailsService cannot be null");
//        Assert.notNull(wxMaService, "wxMaService cannot be null");
//        this.authorizationService = authorizationService;
//        this.tokenGenerator = tokenGenerator;
//        this.memberDetailsService = memberDetailsService;
//        this.wxMaService = wxMaService;
//        this.redisTemplate = redisTemplate;
//        this.wxMiniAppConfig = wxMiniAppConfig;
//    }


    /**
     *       TODO       执行微信小程序认证流程
     *              1. 验证客户端身份和授权类型
     *              2. 通过微信code获取openId
     *              3. 根据openId加载用户信息
     *              4. 生成访问令牌和刷新令牌
     *              5. 保存授权信息并返回认证结果
     *
     * @param authentication 认证令牌，包含客户端信息和请求参数
     * @return 包含访问令牌的认证结果
     * @throws AuthenticationException 认证过程中出现的各种异常
     */
    @Override
    public Authentication authenticate(Authentication authentication) throws AuthenticationException {

        log.info("=====微信授权认证 Provider=====");
        log.info("1. 类型转换和客户端认证验证");
        WechatAuthenticationToken wechatAuthenticationToken = (WechatAuthenticationToken) authentication;

        log.info("验证客户端身份，如果客户端未认证则抛出异常");
        OAuth2ClientAuthenticationToken clientPrincipal = OAuth2AuthenticationProviderUtils
                .getAuthenticatedClientElseThrowInvalidClient(wechatAuthenticationToken);
        RegisteredClient registeredClient = clientPrincipal.getRegisteredClient();

        // 验证客户端是否支持授权类型(grant_type=wechat_mini_app)
        log.info("2. 验证客户端是否支持微信小程序授权类型");
        log.info("客户端验证：确保只有注册的客户端可以使用微信认证流程");
        if (!registeredClient.getAuthorizationGrantTypes().contains(WechatAuthenticationToken.WECHAT_MINI_APP)) {
            throw new OAuth2AuthenticationException(OAuth2ErrorCodes.UNAUTHORIZED_CLIENT);
        }

        // 微信 code 获取 openId
        log.info("前端请求中的微信小程序code验证和openId获取");
        Map<String, Object> additionalParameters = wechatAuthenticationToken.getAdditionalParameters();

        log.info("前端请求中的微信小程序code");

        //如果 additionalParameters.get("code")返回的不是字符串，这个强制转换就会出问题。
        String code = (String) additionalParameters.get(OAuth2ParameterNames.CODE);

        if (!StringUtils.hasText(code)) {
            throw new OAuth2AuthenticationException(
                    new OAuth2Error(OAuth2ErrorCodes.INVALID_REQUEST, "code is required", ERROR_URI)
            );
        }
        //------------------------------------------------
        // 在获取 code 之后，获取 clientId
        // 5. ★ 关键修改：获取 clientId
        String clientId = registeredClient.getClientId();  // OAuth2 客户端ID
        log.info("获取客户端ID: {}", clientId);


        //------------------------------------------------
        // 7. ★ 动态设置微信配置
        // 注意：这里需要根据 wxAppid 动态获取对应的 WxMaService
//        WxMaService wxMaServiceForApp = getWxMaServiceByAppId(wxAppid);

        /**
         * 根据 wxAppid 获取对应的微信服务
         */
//        private WxMaService getWxMaServiceByAppId(String wxAppid) {
//            // 这里需要你实现多小程序配置
//            // 方案1：从配置中心动态获取
//            // 方案2：从数据库读取 appid 和 secret
//            // 方案3：使用 WxMaService 的工厂模式
//
//            // 示例：从内存缓存获取
//            return wxMaService;  // 暂时返回全局的，实际需要动态获取
//        }

        log.info("Code验证：通过微信code2Session接口验证临时登录凭证");
        WxMaJscode2SessionResult sessionInfo;
        try {

            log.info("调用微信API，通过code获取session信息（包含openId和session_key）");
            // 1. 根据客户端ID获取对应的wxMaService
            WxMaService wxMaService = wxMiniAppConfiguration.getWxMaServiceByClientId(clientId);
            sessionInfo = wxMaService.getUserService().getSessionInfo(code);
        } catch (WxErrorException e) {
            log.info("微信API调用失败，记录日志并抛出认证异常");
            log.error("微信小程序登录失败", e);
            throw new OAuth2AuthenticationException(
                    new OAuth2Error(
                            OAuth2ErrorCodes.INVALID_GRANT,
                            "微信登录失败：" + e.getError().getErrorMsg(),
                            ERROR_URI
                    )
            );
        }


        String openId = sessionInfo.getOpenid(); //微信接口字段：openid✅（全小写，不管它）**  ✅ 接收微信
        log.info("openId获取：从微信响应中提取用户唯一标识openId:{}",openId);


        // clientId → tenantId（客户端绑定租户，配置事实，非用户态）
        Result<Long> teannatResult = tenantFeignClient.getTenantIdByClientId(clientId);
        Long tenantId = teannatResult.getData();

        if (tenantId == null) {
            throw new OAuth2AuthenticationException(
                    new OAuth2Error(OAuth2ErrorCodes.INVALID_CLIENT,
                            "客户端未绑定租户: " + clientId, ERROR_URI));
        }
        log.info("【Wechat】clientId={} → tenantId={}", clientId, tenantId);
        //clientId 已经是 OAuth2 已认证身份
        //资源服务器用 clientId 映射租户 ✅
        //JWT 只负责“是谁”，不管“属于哪个租户”
        //登录期（系统态）接口：租户 ID 按参数传,❌ 不要依赖“租户上下文工具类”, 租户上下文 = 用户态,参数传递 = 系统态
        MemberDetails memberDetails = memberDetailsService.loadMemberByOpenIdAndTenantId(openId, tenantId);
        // ✅ principalName = openId（与 JWT sub 保持一致）
        String principalName = memberDetails.getOpenId();
        tenantId = memberDetails.getTenantId();
        log.info("4. 根据openId加载用户信息principalName:{},tenantId:{}", principalName,tenantId);
        log.info("4. 根据openId加载用户信息:{}", memberDetails);

        //----------------------------------------------------------

        //------------------------------------------------

        //// 使用 UsernamePasswordAuthenticationToken 类型，而不是 Authentication
        //使用 UsernamePasswordAuthenticationToken具体实现类，而不是 Authentication接口
        UsernamePasswordAuthenticationToken usernamePasswordAuthentication = new UsernamePasswordAuthenticationToken(
                memberDetails,     // ❌ 这里传入了完整的 MemberDetails 对象  // ✅ MemberDetails 当 principal
//                memberDetails.getPassword());  // 密码用于认证验证
                //如果只存用户名，令牌里的个人信息就没了
                //你这里其实不需要密码，因为是微信登录
//                memberDetails.getUsername(),  // 只存用户名  // ❗只放了用户名
                null,  // 密码不需要
                memberDetails.getAuthorities());  // 权限
        log.info("5. 构建用户名密码认证令牌（用于后续的令牌生成）");
        //----------------------------------------------------------
        // ✅ ===== 写 token_version（唯一正确位置）=====
        Long memberId = memberDetails.getId(); // 或 getUserId()，看你 MemberDetails 的字段名

        if (memberId != null) {
            String versionKey = RedisConstants.Auth.MEMBER_TOKEN_VERSION + memberId;
//            Long tokenVersion = stringRedisTemplate.opsForValue().increment(versionKey); //INCR返回的就是 Long,INCR返回的就是 Long

            Boolean absent = stringRedisTemplate.opsForValue()
                    .setIfAbsent(versionKey, "1");

            Long tokenVersion = absent != null && absent
                    ? 1L
                    : stringRedisTemplate.opsForValue().increment(versionKey);

            String after = stringRedisTemplate.opsForValue().get(versionKey);
            log.info("【TokenVersion】【Redis 二次校验】key={}, value={}",
                    versionKey, after);

            memberDetails.setTokenVersion(tokenVersion);

            log.info("【Wechat TokenVersion】用户 {} 微信登录, token_version:{}",
                    memberId, tokenVersion);
        }




//        log.info("userDetails租户ID: {}",userDetails.getTenantId());
//        // 设置租户ID到details
//        Map<String, Object> details = new HashMap<>();
//        details.put("tenant_id", userDetails.getTenantId());
//        usernamePasswordAuthentication.setDetails(details);
//
//        // 验证设置
//        log.info("设置的租户ID: {}", details.get("tenant_id"));
//        log.info("设置的详情: {}", usernamePasswordAuthentication.getDetails());
        /*
        *      TODO         核心要点总结
                              1.租户ID传递路径：
                                从 UserDetails→ Authentication.details→ JWT Claims
                                使用 TenantContextHolder进行线程上下文传递
                              2.关键修改点：
                                在创建 UsernamePasswordAuthenticationToken后设置 details
                                在 OAuth2TokenCustomizer中将租户ID添加到JWT Claims
                                使用 TenantContextHolder管理租户上下文
        * */
        // 访问令牌(Access Token) 构造器
        log.info("6. 构建令牌上下文，准备生成访问令牌");
        DefaultOAuth2TokenContext.Builder tokenContextBuilder = DefaultOAuth2TokenContext.builder()
                .registeredClient(registeredClient)   // 注册的客户端信息
                .principal(usernamePasswordAuthentication)  // 用户主体信息
                .authorizationServerContext(AuthorizationServerContextHolder.getContext())  // 授权服务器上下文
                .authorizationGrantType(WechatAuthenticationToken.WECHAT_MINI_APP)   // 授权类型：微信小程序
                .authorizationGrant(wechatAuthenticationToken); // 授权请求信息

        // 生成访问令牌(Access Token)
        log.info("7. 生成访问令牌(Access Token)");
        OAuth2TokenContext tokenContext = tokenContextBuilder.tokenType(OAuth2TokenType.ACCESS_TOKEN).build();
        OAuth2Token generatedAccessToken = this.tokenGenerator.generate(tokenContext);


        if (generatedAccessToken == null) {
            log.info("令牌生成失败处理");
            OAuth2Error error = new OAuth2Error(OAuth2ErrorCodes.SERVER_ERROR,
                    "The token generator failed to generate the access token.", ERROR_URI);
            throw new OAuth2AuthenticationException(error);
        }


        OAuth2AccessToken accessToken = new OAuth2AccessToken(
                OAuth2AccessToken.TokenType.BEARER,  // Bearer令牌类型
                generatedAccessToken.getTokenValue(),   // 令牌值
                generatedAccessToken.getIssuedAt(),  // 颁发时间
                generatedAccessToken.getExpiresAt(),   // 过期时间
                tokenContext.getAuthorizedScopes());  // 授权范围
        log.info("8. 构建标准的OAuth2访问令牌:{}", accessToken);



        //方案 1（最推荐）：从 Authorization 里拿
        OAuth2Authorization.Builder authorizationBuilder = OAuth2Authorization.withRegisteredClient(registeredClient)
                .principalName(principalName) // openId // 主体名称
                .authorizationGrantType(WechatAuthenticationToken.WECHAT_MINI_APP)  // 授权类型
                //Spring 会尝试把这个对象序列化后存进数据库
//                .attribute(Principal.class.getName(), usernamePasswordAuthentication);  // 存储完整的 Authentication
//                .attribute(Principal.class.getName(), usernamePasswordAuthentication.getName());
                // attribute 里只存 principalName（String）
                .attribute(JwtClaimConstants.Tenant.ID, String.valueOf(tenantId)) // ✅ String
                .attribute(Principal.class.getName(), principalName);
        //然后这个认证信息被序列化到数据库。刷新令牌时，Spring Security 尝试反序列化，但 MemberDetails不在 Jackson 白名单中。
        log.info("9. 构建授权信息:{}", authorizationBuilder);

        log.info("10. 处理令牌声明（如果令牌支持声明）");
        if (generatedAccessToken instanceof ClaimAccessor) {
            authorizationBuilder.token(accessToken, (metadata) ->
                    metadata.put(OAuth2Authorization.Token.CLAIMS_METADATA_NAME, ((ClaimAccessor) generatedAccessToken).getClaims()));
        } else {
            authorizationBuilder.accessToken(accessToken);
        }


        OAuth2RefreshToken refreshToken = null;
        if (registeredClient.getAuthorizationGrantTypes().contains(AuthorizationGrantType.REFRESH_TOKEN) &&
                // Do not issue refresh token to public client
                // 不为公共客户端生成刷新令牌（公共客户端使用NONE认证方式）
                !clientPrincipal.getClientAuthenticationMethod().equals(ClientAuthenticationMethod.NONE)) {

            tokenContext = tokenContextBuilder.tokenType(OAuth2TokenType.REFRESH_TOKEN).build();
            OAuth2Token generatedRefreshToken = this.tokenGenerator.generate(tokenContext);

            // 生成刷新令牌(Refresh token)
            log.info("11. 生成刷新令牌(Refresh Token) - 条件性生成");

            log.info("验证生成的刷新令牌类型");
            if (!(generatedRefreshToken instanceof OAuth2RefreshToken)) {
                OAuth2Error error = new OAuth2Error(OAuth2ErrorCodes.SERVER_ERROR,
                        "The token generator failed to generate the refresh token.", ERROR_URI);
                throw new OAuth2AuthenticationException(error);
            }

            refreshToken = (OAuth2RefreshToken) generatedRefreshToken;
            authorizationBuilder.refreshToken(refreshToken);
        }


        OAuth2Authorization authorization = authorizationBuilder.build();
        this.authorizationService.save(authorization);
        log.info("12. 保存授权信息到数据库:{}", authorization);

        log.info("13. 返回最终的访问令牌认证结果");
        return new OAuth2AccessTokenAuthenticationToken(
                registeredClient,   // 注册的客户端
                clientPrincipal,   // 客户端认证信息
                accessToken,   // 访问令牌
                refreshToken,   // 刷新令牌（可能为null）
                additionalParameters);  // 附加参数
    }


    /**
     * TODO  判断该Provider是否支持指定的认证令牌类型
     *
     * @param authentication 认证类型的Class对象
     * @return 如果支持WechatAuthenticationToken类型返回true，否则返回false
     */
    @Override
    public boolean supports(Class<?> authentication) {
        return WechatAuthenticationToken.class.isAssignableFrom(authentication);
    }

}
