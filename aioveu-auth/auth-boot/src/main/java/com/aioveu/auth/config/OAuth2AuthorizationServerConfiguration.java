
package com.aioveu.auth.config;

import cn.binarywang.wx.miniapp.api.WxMaService;
import cn.hutool.captcha.generator.CodeGenerator;
import cn.hutool.core.util.StrUtil;
import com.aioveu.auth.config.property.AuthSecurityProperties;
import com.aioveu.auth.filter.CaptchaValidationFilter;
import com.aioveu.auth.oauth2.extension.customRefreshToken.CustomRefreshTokenAuthenticationConverter;
import com.aioveu.auth.oauth2.extension.customRefreshToken.CustomRefreshTokenAuthenticationProvider;
import com.aioveu.auth.service.SysUserDetailsService;
import com.aioveu.auth.model.MemberDetails;
import com.aioveu.tenant.api.TenantFeignClient;
import com.fasterxml.jackson.databind.Module;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.nimbusds.jose.jwk.JWKSet;
import com.nimbusds.jose.jwk.RSAKey;
import com.nimbusds.jose.jwk.source.ImmutableJWKSet;
import com.nimbusds.jose.jwk.source.JWKSource;
import com.nimbusds.jose.proc.SecurityContext;
import com.aioveu.auth.oauth2.extension.captcha.CaptchaAuthenticationConverter;
import com.aioveu.auth.oauth2.extension.captcha.CaptchaAuthenticationProvider;
import com.aioveu.auth.oauth2.extension.password.PasswordAuthenticationConverter;
import com.aioveu.auth.oauth2.extension.password.PasswordAuthenticationProvider;
import com.aioveu.auth.oauth2.extension.smscode.SmsCodeAuthenticationConverter;
import com.aioveu.auth.oauth2.extension.smscode.SmsCodeAuthenticationProvider;
import com.aioveu.auth.oauth2.extension.wechat.WechatAuthenticationConverter;
import com.aioveu.auth.oauth2.extension.wechat.WechatAuthenticationProvider;
import com.aioveu.auth.oauth2.handler.MyAuthenticationFailureHandler;
import com.aioveu.auth.oauth2.handler.MyAuthenticationSuccessHandler;
import com.aioveu.auth.oauth2.oidc.CustomOidcAuthenticationConverter;
import com.aioveu.auth.oauth2.oidc.CustomOidcAuthenticationProvider;
import com.aioveu.auth.service.CustomOidcUserInfoService;
import com.aioveu.auth.service.MemberDetailsService;
import com.aioveu.common.core.constant.RedisConstants;
import lombok.RequiredArgsConstructor;
import lombok.SneakyThrows;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Primary;
import org.springframework.core.Ordered;
import org.springframework.core.annotation.Order;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.lob.DefaultLobHandler;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.config.Customizer;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.jackson2.SecurityJackson2Modules;
import org.springframework.security.oauth2.jwt.JwtDecoder;
import org.springframework.security.oauth2.jwt.NimbusJwtEncoder;
import org.springframework.security.oauth2.server.authorization.JdbcOAuth2AuthorizationConsentService;
import org.springframework.security.oauth2.server.authorization.JdbcOAuth2AuthorizationService;
import org.springframework.security.oauth2.server.authorization.OAuth2AuthorizationConsentService;
import org.springframework.security.oauth2.server.authorization.OAuth2AuthorizationService;
import org.springframework.security.oauth2.server.authorization.client.JdbcRegisteredClientRepository;
import org.springframework.security.oauth2.server.authorization.client.RegisteredClientRepository;
import org.springframework.security.oauth2.server.authorization.config.annotation.web.configurers.OAuth2AuthorizationServerConfigurer;
import org.springframework.security.oauth2.server.authorization.jackson2.OAuth2AuthorizationServerJackson2Module;
import org.springframework.security.oauth2.server.authorization.settings.AuthorizationServerSettings;
import org.springframework.security.oauth2.server.authorization.token.*;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.www.BasicAuthenticationFilter;
import org.springframework.security.web.util.matcher.AntPathRequestMatcher;
import org.springframework.security.web.util.matcher.RequestMatcher;

import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.interfaces.RSAPrivateKey;
import java.security.interfaces.RSAPublicKey;
import java.util.List;
import java.util.UUID;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;

/**
 * @Description: TODO 授权服务器配置
 *                   登录请求的完整流程
 *                          前端登录请求 (HTTP请求)
 *                              ↓
 *                          [网关层] Gateway全局过滤器（如CORS、日志等）
 *                              ↓
 *                          [网关层] TokenValidationGlobalFilter (你自定义的JWT黑名单检查) ← 对登录请求可能不生效
 *                              ↓
 *                          路由到认证服务的 /oauth2/token 端点  认证服务（auth）的 /oauth2/token 端点
 *                              ↓
 *                          [认证服务] ClientAuthenticationFilter (Spring Security OAuth2内置) （客户端认证）← 客户端认证在这里完成  认证内容 client_id + client_secret  验证哪个应用在请求令牌
 *                              ↓
 *                          [认证服务] OAuth2TokenEndpointFilter (Spring Security OAuth2内置)  （令牌端点处理）
 *                              ↓
 *                          [认证服务] 认证过滤器处理（如PasswordAuthenticationConverter） 前端提交的参数 密码模式参数解析器 - OAuth2密码模式认证转换器  (你的自定义转换器) ← 此时客户端已认证   验证用户身份是否合法
 *                              ↓
 *                          [认证服务] 认证提供者调用（如PasswordAuthenticationProvider）  密码模式身份验证提供者 (你的自定义提供者) ← 实际认证逻辑    验证用户身份是否合法
 *                              ↓
 *                          [认证服务] 认证服务调用用户服务（通过UserFeignClient）
 *                              ↓
 *                          [用户服务]（system）返回用户数据
 *                              ↓
 *                          [认证服务] 认证服务完成认证并生成令牌
 *                              ↓
 *                          返回JWT令牌给前端
 *
 *
 *
 * <a href="https://github.com/spring-projects/spring-authorization-server/blob/49b199c5b41b5f9279d9758fc2f5d24ed1fe4afa/samples/demo-authorizationserver/src/main/java/sample/config/AuthorizationServerConfig.java#L112">AuthorizationServerConfig</a>
 * @Author: 雒世松
 * @Date: 2025/6/5 17:40
 * @param
 * @return:
 **/

/* * 主要功能：
 * 1. 配置多种认证方式（密码、验证码、微信、短信）
 * 2. 管理JWT令牌的生成和验证
 * 3. 注册OAuth2客户端应用
 * 4. 配置授权端点安全
 *
 * 认证流程架构
 * HTTP请求 → 认证转换器 → 认证提供者 → 令牌生成器 → 响应处理器
 *
 * */

@Configuration   // 标记为配置类，包含Spring Bean定义
@RequiredArgsConstructor   // Lombok注解，自动注入final字段的依赖
@Slf4j  // SLF4J日志注解
public class OAuth2AuthorizationServerConfiguration {


    // 微信小程序服务，用于微信登录认证
    private final WxMaService wxMaService;

    // 会员详情服务，用于加载用户信息
    private final MemberDetailsService memberDetailsService;

    // 自定义OIDC用户信息服务，用于OpenID Connect用户信息端点
    private final CustomOidcUserInfoService customOidcUserInfoService;

    // JWT令牌定制器，用于在JWT令牌中添加自定义声明
    private final OAuth2TokenCustomizer<JwtEncodingContext> jwtCustomizer;

    // ✅ token_version / 黑名单 / 用户会话
    private final RedisTemplate<String, Object> redisTemplate;

    // Redis模板，用于存储JWK密钥对等数据
    private final StringRedisTemplate stringRedisTemplate;

    // 验证码生成器，用于图形验证码生成
    private final CodeGenerator codeGenerator;

    private final WxMiniAppConfiguration wxMiniAppConfiguration; // ✅ 不再是 @Autowired
    private final TenantFeignClient tenantFeignClient;
    /**
     * 是否重用刷新令牌（配置驱动，默认 false）
     * reuseRefreshTokens的正确使用位置只有一个：
     * 👉 决定是否把「旧的 RefreshToken」保存到新的 OAuth2Authorization里
     * ✅ false= 每次刷新都生成新 refresh_token（推荐，安全）
     * ❌ true= 复用旧的 refresh_token（不安全，不推荐）
     */
    @Value("${custom.oauth2.reuse-refresh-tokens:false}")
    private final boolean reuseRefreshTokens = false; // 设置为 false 表示每次刷新都生成新的 refresh_token
    // 不重用刷新令牌（每次刷新都生成新的）
    // 重用刷新令牌




    /**
     * 授权服务器端点配置
     *
     *      * 这是授权服务器的核心配置，定义令牌端点、认证流程等
     *      *
     *      * @Order(Ordered.HIGHEST_PRECEDENCE) 确保此过滤器链最先执行，优先级最高
     *      *
     *      * 流程：请求 → 认证转换器 → 认证提供者 → 令牌生成 → 响应处理
     */
    @Bean
    @Order(Ordered.HIGHEST_PRECEDENCE)  // 最高优先级，确保授权服务器端点先于资源服务器处理
    public SecurityFilterChain authorizationServerSecurityFilterChain(
            HttpSecurity http,
            AuthenticationManager authenticationManager,    // Spring Security认证管理器
            OAuth2AuthorizationService authorizationService,   // OAuth2授权服务
            OAuth2TokenGenerator<?> tokenGenerator,
            SysUserDetailsService sysUserDetailsService,// 令牌生成器
            CaptchaValidationFilter captchaValidationFilter   // ✅ 直接注入

    ) throws Exception {


        log.info("认证服务（auth）中的登录入口");
        log.info("配置授权服务器安全过滤器链");
        // 应用OAuth2授权服务器的默认安全配置
        //但被 Spring Authorization Server 的默认安全策略拦了
        log.info("应用OAuth2授权服务器的默认安全配置");

/*        这一行干了三件大事
        做的事情                                        结果
        注册 OAuth2 协议端点                          /oauth2/token
        注册 OAuth2TokenEndpointFilter                登录入口
        注册客户端认证过滤器                          BasicAuthenticationFilter*/

        org.springframework.security.oauth2.server.authorization.config.annotation.web.configuration.OAuth2AuthorizationServerConfiguration.applyDefaultSecurity(http);


        // 方案A：在令牌端点过滤器之前添加验证码过滤器
        // 这是最理想的位置，可以拦截所有令牌端点请求
        log.info("在应用默认安全配置前添加验证码过滤器");
        log.info("先添加过滤器，再应用默认配置");
        log.info("❌ 错误：OAuth2TokenEndpointFilter 还没有注册,添加到 BasicAuthenticationFilter 之前");
        log.info("这个过滤器是 Spring Security 内置的，在 OAuth2TokenEndpointFilter 之前执行");
        http
                .securityMatcher(
                        "/oauth2/token",
                        "/oauth2/jwks",
                        "/oauth2/authorize",
                        "/oauth2/revoke",
                        "/.well-known/openid-configuration"
                )
                // ✅ 就这一行，别的你什么都别动
                .addFilterBefore(
                        captchaValidationFilter,
                        BasicAuthenticationFilter.class
                )
                .oauth2ResourceServer(oauth2 -> oauth2.jwt(Customizer.withDefaults()))
                .csrf(csrf -> csrf.disable());

/*        AuthenticationProvider 是正确位置‌：验证码属于‌凭证验证逻辑‌的一部分，应嵌入 AuthenticationProvider（
        如自定义 DaoAuthenticationProvider 子类）。
        在此处处理能确保验证码校验与密码校验在同一事务/安全上下文中执行，且符合“认证逻辑下沉”的安全最佳实践 。*/



        //TODO  认证服务（auth）中的登录入口
        // 自定义授权服务器配置
        // 在 AuthorizationServerConfig 中配置的令牌端点
        http.getConfigurer(OAuth2AuthorizationServerConfigurer.class)
                // 自定义授权模式转换器(Converter)
                // 配置令牌端点（/oauth2/token）
                .tokenEndpoint(tokenEndpoint -> tokenEndpoint
                        // 配置认证请求转换器（将HTTP请求转换为认证令牌）   Converter职责单一：只负责参数提取和验证
                        .accessTokenRequestConverters(
                                authenticationConverters -> // <1>
                                        // 自定义授权模式转换器(Converter)
                                        // 添加四种自定义认证模式的请求转换器
                                        authenticationConverters.addAll(

                                                List.of(
                                                        new PasswordAuthenticationConverter(),  // 密码模式转换器  // 密码模式登录入口
                                                        new CaptchaAuthenticationConverter(),   // 图形验证码模式转换器  // 验证码登录入口
                                                        new WechatAuthenticationConverter(),   // 微信登录模式转换器   // 微信登录入口
                                                        new SmsCodeAuthenticationConverter() ,   // 短信验证码模式转换器   // 短信登录入口
//                                                        new OAuth2RefreshTokenAuthenticationConverter() //添加Spring Security自带的刷新令牌转换器
                                                        new CustomRefreshTokenAuthenticationConverter()  // ✅ 添加自定义刷新令牌转换器
                                                )
                                        )
                        )
                        // 配置认证提供者（执行实际的认证逻辑）  Provider职责单一：只负责业务认证逻辑
                        .authenticationProviders(
                                authenticationProviders -> // <2>
                                        // 自定义授权模式提供者(Provider)
                                        // 添加四种自定义认证模式的提供者

                                        authenticationProviders.addAll(

                                                List.of(
                                                        // 密码模式：使用用户名密码认证 // ✅ 这里是 Object RedisTemplate
                                                        new PasswordAuthenticationProvider(authenticationManager, authorizationService, tokenGenerator,sysUserDetailsService,stringRedisTemplate),
                                                        // 验证码模式：验证图形验证码+密码
                                                        new CaptchaAuthenticationProvider(authenticationManager, authorizationService, tokenGenerator, stringRedisTemplate, codeGenerator),
                                                        // 微信模式：使用微信code认证
                                                        // 微信认证提供者使用WxMaService进行微信登录验证
                                                        new WechatAuthenticationProvider(authorizationService, tokenGenerator, memberDetailsService, wxMaService,stringRedisTemplate, wxMiniAppConfiguration,tenantFeignClient),
                                                        // 短信模式：使用手机号+短信验证码认证
                                                        new SmsCodeAuthenticationProvider(authorizationService, tokenGenerator, memberDetailsService, stringRedisTemplate),
                                                        // 添加Spring Security自带的刷新令牌提供者 推荐：只用你自己的（因为你做了 token_version）
                                                        // new OAuth2RefreshTokenAuthenticationProvider(authorizationService, tokenGenerator)

                                                        new CustomRefreshTokenAuthenticationProvider(authorizationService, tokenGenerator,memberDetailsService, sysUserDetailsService,stringRedisTemplate, reuseRefreshTokens)

                                                )
                                        )
                        )
                        // 自定义认证成功响应处理器
                        .accessTokenResponseHandler(new MyAuthenticationSuccessHandler()) // 自定义成功响应
                        // 自定义认证失败响应处理器
                        .errorResponseHandler(new MyAuthenticationFailureHandler()) // 自定义失败响应
                )
                // Enable OpenID Connect 1.0 自定义
                .oidc(oidcCustomizer ->
                        oidcCustomizer.userInfoEndpoint(userInfoEndpointCustomizer ->
                                {
                                    // 自定义用户信息请求转换器
                                    userInfoEndpointCustomizer.userInfoRequestConverter(new CustomOidcAuthenticationConverter(customOidcUserInfoService));
                                    // 自定义用户信息认证提供者
                                    userInfoEndpointCustomizer.authenticationProvider(new CustomOidcAuthenticationProvider(authorizationService));
                                }
                        )
                );
        // 配置异常处理
        http

                //核心思路是让后端对 API 请求返回 JSON 错误响应，而不是重定向到 HTML 页面。
//                .exceptionHandling((exceptions) -> exceptions
//                        .defaultAuthenticationEntryPointFor(
//                                // 对于HTML请求，重定向到登录页面
//                                //这个请求是在你调用 uni.request之后产生的，但不是由你的代码直接发起的。它可能是由以下原因之一产生的
//                                //后端响应的重定向
//                                new LoginUrlAuthenticationEntryPoint("/login"),  // 👈 这里就是重定向的配置
//                                //这个配置的意思是当请求的Accept头包含text/html（即浏览器请求）,并且认证失败时,会重定向到/login页面
//
//
//                                //从你的日志看，小程序发起的请求可能被解析为 HTML 请求，或者有默认的 Accept: */*头，
//                                // 这可能导致匹配到 MediaTypeRequestMatcher(MediaType.TEXT_HTML)。
//                                new MediaTypeRequestMatcher(MediaType.TEXT_HTML)
//                        )
//
//                )
                // 配置OAuth2资源服务器（JWT验证）
                .oauth2ResourceServer(oauth2ResourceServer ->
                        oauth2ResourceServer.jwt(Customizer.withDefaults()));  // 使用默认JWT配置
        return http.build();
    }


    /**
     * JWK（JSON Web Key）源配置
     * 用于生成和存储JWT签名所需的RSA密钥对
     *
     * 实现机制：优先从Redis获取现有密钥，不存在时生成新密钥并存储
     *
     * TODO 在你的认证服务中，已经有一个JWKSource<SecurityContext> jwkSource()Bean，
     *     它从Redis中获取JWKSet。同时，Spring Authorization Server会自动暴露/oauth2/jwks端点，
     *     该端点会调用jwkSource来获取当前的JWK Set。
     *
     * TODO    但是，如果由于某些原因，你希望从Redis中直接获取公钥（即资源服务器直接读Redis，而不通过认证服务的端点），
     *     那么你需要自定义一个JwtDecoder，直接从Redis中获取JWK Set。
     *     这种方式不太标准，因为资源服务器和认证服务共享了Redis，增加了耦合。通常建议通过端点暴露公钥。
     *
     * TODO  你的配置是标准的OAuth2授权服务器和资源服务器之间的公钥分发方式。
     *      认证服务负责生成和存储密钥对，并通过标准端点暴露公钥；其他微服务通过配置该端点来获取公钥，用于JWT验证。
     *       这种设计符合OAuth2和OIDC的标准，并且Spring Security OAuth2提供了自动配置，使得实现起来非常方便。
     *       JWT验证架构解析这意味着：
     *          1.认证服务将JWK（包含公钥）存储在Redis中
     *          2.认证服务通过/oauth2/jwks端点暴露公钥   Spring Authorization Server自动提供的端点
     *          3.其他微服务通过配置的jwk-set-uri获取公钥来验证JWT  // Spring Boot自动根据jwk-set-uri创建JwtDecoder\
     *          // 不需要手动配置JwtDecoder Bean
     *
     * @return JWKSource JWT密钥源
     */
    // 1. 保持你的密钥存储（已实现）  // 从Redis加载JWKSet ✅
    @Bean // <5>
    @SneakyThrows   // Lombok注解，自动处理受检异常
    public JWKSource<SecurityContext> jwkSource() {

        // 尝试从Redis中获取JWKSet(JWT密钥对，包含非对称加密的公钥和私钥) JWK 存 Redis
        // 1️先从 Redis 获取
        String key = RedisConstants.JWK_SET_KEY;   // = "jwk_set"
        String jwkSetStr = null;

        // ① 读 Redis（带重试，抗启动时序）有明确次数，编译器和人都更好读
        for (int i = 1; i <= 3; i++) {
            try {
                jwkSetStr = stringRedisTemplate.opsForValue().get(key);
                log.error("🔑 [jwkSource] 第{}次读Redis jwk_set, 结果={}",
                        i, jwkSetStr == null ? "NULL" : "有值(len=" + jwkSetStr.length() + ")");
                break;   // 读到（哪怕是null）就跳出，不再重试
            } catch (Exception e) {
                log.error("🔑 [jwkSource] 第{}次读Redis异常: {}", i, e.getMessage());
                jwkSetStr = null;
                if (i == 3) break;
                try { Thread.sleep(1000); } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                    break;
                }
            }
        }

        if (StrUtil.isNotBlank(jwkSetStr)) {
            // 如果存在，解析JWKSet并返回
            // 如果Redis中存在JWKSet，直接解析并使用
            JWKSet jwkSet = JWKSet.parse(jwkSetStr);
            String kid = jwkSet.getKeys().isEmpty() ? "无" : jwkSet.getKeys().get(0).getKeyID();
            log.error("✅ [jwkSource] 使用Redis现有密钥, kid={}  ← 签名将用这把", kid);

            return new ImmutableJWKSet<>(jwkSet);
        }

        // ③ 没读到 → 生成新的（这是废钥匙产口，重点告警）
        log.error("⚠️ [jwkSource] Redis无密钥! 现场生成新密钥对（这就是废钥匙来源）");

        KeyPair keyPair = generateRsaKey();
        RSAPublicKey publicKey = (RSAPublicKey) keyPair.getPublic();
        RSAPrivateKey privateKey = (RSAPrivateKey) keyPair.getPrivate();

        // 构建RSAKey
        // 构建RSA密钥对象
        RSAKey rsaKey = new RSAKey.Builder(publicKey)
                .privateKey(privateKey)   // 设置私钥（用于签名）
                .keyID(UUID.randomUUID().toString())  // 设置密钥ID（唯一标识）
                .build();

        // 构建JWKSet
        // 创建JWKSet（包含一个或多个JWK）
        JWKSet jwkSet = new JWKSet(rsaKey);
        log.error("🆕 [jwkSource] 生成新密钥 kid={}", rsaKey.getKeyID());
        // 将JWKSet存储在Redis中
        // 将JWKSet持久化到Redis，避免服务器重启后密钥丢失
        // 3️存入 Redis（带 TTL）
        //使用 setIfAbsent（原子化）
     /*   适合 多实例部署，防止：
        实例 A 生成 key
        实例 B 覆盖 key
        JWT 签名不一致*/
        Boolean ok = stringRedisTemplate.opsForValue()
                            .setIfAbsent(
                                    RedisConstants.JWK_SET_KEY,
                                    jwkSet.toString(false),
                                    365,
                                    TimeUnit.DAYS
                            );

        log.error("📝 [jwkSource] setIfAbsent写回Redis结果={}", ok);

        if (Boolean.FALSE.equals(ok)) {
            // ④ 写不进去 = Redis其实有别人写的 → 丢弃自己造的，改用Redis那把
            String real = stringRedisTemplate.opsForValue().get(key);
            log.error("🔄 [jwkSource] 写入失败(Redis已有), 改用Redis那把, 丢弃自造的{}", rsaKey.getKeyID());
            if (StrUtil.isNotBlank(real)) {
                JWKSet realSet = JWKSet.parse(real);
                log.error("✅ [jwkSource] 最终使用Redis密钥 kid={}",
                        realSet.getKeys().get(0).getKeyID());
                return new ImmutableJWKSet<>(realSet);
            }
            log.error("🚨 [jwkSource] 写入失败且Redis也读不到, 只能用自造的(可能分叉!)");
        }

        return new ImmutableJWKSet<>(jwkSet);


    }

    /**
     * 生成RSA密钥对（2048位）
     * 用于JWT令牌的签名和验证
     *
     * @return KeyPair RSA密钥对（公钥+私钥）
     */
    private static KeyPair generateRsaKey() { // <6>
        KeyPair keyPair;
        try {
            KeyPairGenerator keyPairGenerator = KeyPairGenerator.getInstance("RSA");
            keyPairGenerator.initialize(2048);  // 使用2048位密钥长度，平衡安全性和性能
            keyPair = keyPairGenerator.generateKeyPair();
        } catch (Exception ex) {
            throw new IllegalStateException(ex);
        }
        return keyPair;
    }


    /**
     * JWT解码器
     * 用于资源服务器验证JWT令牌的签名和有效性
     */
    @Bean
    public JwtDecoder jwtDecoder(JWKSource<SecurityContext> jwkSource) {
        return org.springframework.security.oauth2.server.authorization.config.annotation.web.configuration.OAuth2AuthorizationServerConfiguration.jwtDecoder(jwkSource);
    }

    /**
     * 授权服务器设置
     * 配置授权服务器的基本参数，如签发者地址等
     */
    @Bean
    public AuthorizationServerSettings authorizationServerSettings() {
        return AuthorizationServerSettings.builder().build();   // 使用默认配置
    }

    /**
     * 密码编码器 ✅ PasswordEncoder 放 security-core：完全正确
     * 使用Spring Security的委托密码编码器，支持多种编码格式
     */
//    @Bean
//    public PasswordEncoder passwordEncoder() {
//        return PasswordEncoderFactories.createDelegatingPasswordEncoder();
//    }


    /*
    * 现在你缺少的是 JdbcRegisteredClientRepositoryBean 的定义。
    * 在你的 Service 中需要的是 JdbcRegisteredClientRepository类型，
    * 但你的配置类返回的是 RegisteredClientRepository接口类型。
    *
    * 由于 JdbcRegisteredClientRepository实现了 RegisteredClientRepository接口，
    * Spring 容器会将这两个 Bean 都视为 RegisteredClientRepository类型，导致注入时有两个候选 Bean，无法确定该注入哪一个。
    * 方案1：使用 @Primary 注解（推荐）
        在 registeredClientRepository方法上添加 @Primary注解，指定它为首选 Bean：
    *
    * */
    @Bean
    @Primary
    public JdbcRegisteredClientRepository jdbcRegisteredClientRepository(JdbcTemplate jdbcTemplate) {
        log.info("创建JdbcRegisteredClientRepository Bean");
        JdbcRegisteredClientRepository registeredClientRepository =
                new JdbcRegisteredClientRepository(jdbcTemplate);

        // 可选：初始化客户端
        // initMallAppClient(registeredClientRepository);
        // initMallAdminClient(registeredClientRepository);

        return registeredClientRepository;
    }

    /**
     * 注册客户端仓库
     * 管理OAuth2客户端应用注册信息（基于数据库存储）
     */
//    @Bean
//    public RegisteredClientRepository registeredClientRepository(JdbcTemplate jdbcTemplate) {
//        // ① 注入JdbcTemplate
//
//        log.info("【RegisteredClientRepository】@Bean方法参数 JdbcTemplate jdbcTemplate注入了数据库连接");
//        // 创建基于JDBC的客户端仓库
//        JdbcRegisteredClientRepository registeredClientRepository =
//                new JdbcRegisteredClientRepository(jdbcTemplate);
//        // ② 使用JdbcTemplate创建客户端仓库
//        log.info("【RegisteredClientRepository】new JdbcRegisteredClientRepository(jdbcTemplate)创建了基于JDBC的客户端仓库");
//
//        // 初始化 OAuth2 客户端
//        // 初始化系统所需的客户端应用
////        initMallAppClient(registeredClientRepository);   // 商城APP客户端
////        initMallAdminClient(registeredClientRepository);  // 管理后台客户端
//
//        /*
//        * 所有这三个@Bean方法都通过JdbcTemplate参数注入了数据库连接，
//        * 然后使用它创建相应的Spring Security OAuth2服务。
//        * JdbcTemplate本身是由Spring Boot根据application.yml中的spring.datasource
//        * 配置自动创建和注入的。
//        * */
//
//        return registeredClientRepository;
//    }


    /**
     * OAuth2授权服务
     * 管理OAuth2授权的存储和检索（基于数据库）
     */
    // 2. 优化数据库存储（建议实现）  // 自定义行映射器，不存完整JWT
    @Bean
    public OAuth2AuthorizationService authorizationService(JdbcTemplate jdbcTemplate,
                                                           RegisteredClientRepository registeredClientRepository) {

        // 创建基于JDBC的OAuth2授权服务。这个服务使用JdbcTemplate和客户端仓库来存储和检索OAuth2授权数据。
        // 创建基于JDBC的OAuth2授权服务
        JdbcOAuth2AuthorizationService service =
                new JdbcOAuth2AuthorizationService(jdbcTemplate, registeredClientRepository);

        log.info("【RegisteredClientRepository】new JdbcOAuth2AuthorizationService" +
                "(jdbcTemplate, registeredClientRepository)创建了基于JDBC的授权服务");

        // 创建并配置用于处理数据库中OAuth2授权数据的行映射器。
        JdbcOAuth2AuthorizationService.OAuth2AuthorizationRowMapper rowMapper = new JdbcOAuth2AuthorizationService.OAuth2AuthorizationRowMapper(registeredClientRepository);
        rowMapper.setLobHandler(new DefaultLobHandler());  // 设置大对象处理器

        // 配置Jackson ObjectMapper用于序列化/反序列化
        ObjectMapper objectMapper = new ObjectMapper();
        ClassLoader classLoader = JdbcOAuth2AuthorizationService.class.getClassLoader();
        List<Module> securityModules = SecurityJackson2Modules.getModules(classLoader);
        objectMapper.registerModules(securityModules);   // 注册Spring Security模块
        objectMapper.registerModule(new OAuth2AuthorizationServerJackson2Module());  // 注册OAuth2授权服务器模块
        // You will need to write the Mixin for your class so Jackson can marshall it.


        // ✅ 关键：添加 MemberDetails 的 Mixin
        objectMapper.addMixIn(
                MemberDetails.class,  // 你的 MemberDetails 类
                com.aioveu.auth.oauth2.jackson.MemberDetailsMixin.class  // Mixin 类
        );


        // ✅ 关键：添加 RoleDataScope 的 Mixin
        objectMapper.addMixIn(
                com.aioveu.common.core.model.RoleDataScope.class,  // 你的 MemberDetails 类
                com.aioveu.auth.oauth2.jackson.RoleDataScopeMixin.class  // Mixin 类
        );



        // 将配置好的ObjectMapper设置到行映射器中。
        rowMapper.setObjectMapper(objectMapper);

        // 将自定义的行映射器设置到授权服务中。
        service.setAuthorizationRowMapper(rowMapper);

        return service;
    }

    /**
     * OAuth2授权同意服务
     * 管理用户对客户端的授权同意记录
     */
    @Bean
    public OAuth2AuthorizationConsentService authorizationConsentService(JdbcTemplate jdbcTemplate,
                                                                         RegisteredClientRepository registeredClientRepository) {

        log.info("【RegisteredClientRepository】new JdbcOAuth2AuthorizationConsentService" +
                "(jdbcTemplate, registeredClientRepository)创建了基于JDBC的同意服务");

        // Will be used by the ConsentController
        return new JdbcOAuth2AuthorizationConsentService(jdbcTemplate, registeredClientRepository);
    }



    /**
     * OAuth2令牌生成器
     * 组合JWT生成器、访问令牌生成器和刷新令牌生成器
     */
    @Bean
    OAuth2TokenGenerator<?> tokenGenerator(JWKSource<SecurityContext> jwkSource) {

        // JWT生成器（使用NimbusJwtEncoder）
        JwtGenerator jwtGenerator = new JwtGenerator(new NimbusJwtEncoder(jwkSource));
        jwtGenerator.setJwtCustomizer(jwtCustomizer);   // 设置JWT定制器


        // 访问令牌生成器
        OAuth2AccessTokenGenerator accessTokenGenerator = new OAuth2AccessTokenGenerator();

        // 刷新令牌生成器
        OAuth2RefreshTokenGenerator refreshTokenGenerator = new OAuth2RefreshTokenGenerator();

        // 委托令牌生成器（按顺序尝试不同的生成器）
        return new DelegatingOAuth2TokenGenerator(
                jwtGenerator, accessTokenGenerator, refreshTokenGenerator);
    }


    /**
     * Spring Security认证管理器
     */
    @Bean
    public AuthenticationManager authenticationManager(AuthenticationConfiguration authenticationConfiguration) throws Exception {
        return authenticationConfiguration.getAuthenticationManager();
    }





//    @Bean
//    @Order(1) // 关键：比 default(2) 高，但低于授权服务器链
//    public SecurityFilterChain adminApiSecurityFilterChain(HttpSecurity http) throws Exception {
//        http
//                .securityMatcher(
//                        "/aioveu/api/v8/admin/auth/oauth2-authorization/**",
//                        "/aioveu/api/v8/admin/auth/oauth2-authorization-consent/**",
//                        "/aioveu/api/v8/admin/auth/oauth2-registered-client/**",
//                        "/aioveu/api/v8/admin/auth/oauth2-registered-client-biz/**"
//                )
//                //“所有请求，只要有 Token / 登录过，就放行”
//                .authorizeHttpRequests(auth -> auth
//                        .anyRequest().authenticated()
//                )
//                .oauth2ResourceServer(oauth2 -> oauth2
//                        .jwt(Customizer.withDefaults())
//                )
//                .csrf(csrf -> csrf.disable());
//
//        return http.build();
//    }

    //用 AntPathRequestMatcher（最稳） 方案一（✅ 强烈推荐，最简单）
    //把 defaultSecurityFilterChain里的 requestMatchers(...)全部换成 AntPathRequestMatcher.antMatcher(...)
    // 比授权服务器链低
    @Bean
    @Order(2)
    public SecurityFilterChain defaultSecurityFilterChain(
            HttpSecurity http,
            AuthSecurityProperties authSecurityProperties

    ) throws Exception {


        log.error("✅ ✅ ✅ 进入 defaultSecurityFilterChain ✅ ✅ ✅");


        List<RequestMatcher> matchers = authSecurityProperties.getWhitelistPaths()
                .stream()
                .map(AntPathRequestMatcher::antMatcher)
                .collect(Collectors.toList());

        //Spring 认为你没有“访问这个路径的权限”
        //“这个请求有没有权限访问 /aioveu/api/v8/admin/auth/auth/logout？”
//        👉 白名单 ≠ 不验 Token
//👉         白名单 = 不验“你能不能访问这个接口”
        http
                .securityMatcher(
                        AntPathRequestMatcher.antMatcher("/aioveu/api/v8/**")
                )
                .authorizeHttpRequests(authorize -> authorize
                        // ✅ 1️公共 / 验证码（不需要 Token） ✅ 白名单
                        .requestMatchers(matchers.toArray(new RequestMatcher[0]))
                        .permitAll()    //“我根本不想管你有没有权限”
                        // ✅ 2️登出（你自己定义的接口）  有 Token 就放行（logout / oauth2 管理）
                        .requestMatchers(
                                AntPathRequestMatcher.antMatcher("/aioveu/api/v8/**/auth/logout"),
                                AntPathRequestMatcher.antMatcher("/aioveu/api/v8/admin/auth/**")
                        ).authenticated()   // ✅ 有 Token 就放行   //“只要登录过，我就认为你有权限访问”
                        // ✅ 4️兜底（防误伤）
                        .anyRequest()
                        .authenticated()
                        // denyAll 只适合极端安全场景
//                        .denyAll()

                )
                .oauth2ResourceServer(oauth2 -> oauth2.jwt(Customizer.withDefaults()))
                .csrf(csrf -> csrf.disable());

        return http.build();
    }

}
