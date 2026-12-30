package com.aioveu.ums.aioveu01Member.service.impl;

import cn.hutool.core.bean.BeanUtil;
import cn.hutool.core.lang.Assert;
import cn.hutool.core.util.StrUtil;
import com.aioveu.common.core.constant.MemberConstants;
import com.aioveu.common.core.result.Result;
import com.aioveu.common.core.result.ResultCode;
import com.aioveu.common.core.tenant.TenantContextHolder;
import com.aioveu.common.security.resource.helper.JwtSecurityUtils;
import com.aioveu.common.web.exception.BizException;
import com.aioveu.common.wx.model.vo.WxPhoneDTO;
import com.aioveu.common.wx.service.WxApiService;
import com.aioveu.pms.model.vo.ProductHistoryVO;
import com.aioveu.tenant.api.TenantFeignClient;
import com.aioveu.tenant.dto.TenantWxAppVo;
import com.aioveu.ums.aioveu01Member.converter.UmsMemberConverter;
import com.aioveu.ums.aioveu01Member.mapper.UmsMemberMapper;
import com.aioveu.ums.aioveu01Member.model.entity.UmsMember;
import com.aioveu.ums.aioveu01Member.model.form.UmsMemberForm;
import com.aioveu.ums.aioveu01Member.model.query.UmsMemberQuery;
import com.aioveu.ums.aioveu01Member.model.vo.UmsMemberVO;
import com.aioveu.ums.aioveu01Member.service.UmsMemberService;
import com.aioveu.ums.aioveu02MemberAddress.converter.UmsMemberAddressConverter;
import com.aioveu.ums.aioveu02MemberAddress.model.entity.UmsMemberAddress;
import com.aioveu.ums.aioveu02MemberAddress.service.UmsMemberAddressService;
import com.aioveu.ums.dto.MemberAddressDTO;
import com.aioveu.ums.dto.MemberAuthDTO;
import com.aioveu.ums.dto.MemberRegisterDTO;
import com.aioveu.ums.dto.MemberRegisterForm;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.Arrays;
import java.util.List;
import java.util.Set;

/**
 * @Description: TODO 会员业务实现类   实现会员相关的核心业务逻辑，包括会员信息管理、地址管理、浏览历史记录等
 *                  核心功能详细说明：
 *                   1. 会员信息管理
 *                      分页查询：支持按昵称模糊查询会员列表
 *                      会员注册：将注册信息保存到数据库，返回会员ID
 *                      认证查询：通过openId或手机号获取会员认证信息
 *                   2. 浏览历史功能
 *                      Redis存储：使用ZSet有序集合存储浏览记录
 *                      自动清理：只保留最近10条记录，避免数据过多
 *                      时间排序：按浏览时间倒序排列，最新记录在前
 *                   3. 安全认证集成
 *                      当前用户：通过SecurityUtils获取登录会员信息
 *                      字段过滤：查询时只选择必要字段，提高安全性
 *                   4. 数据转换策略
 *                      专用转换器：使用MemberConvert、AddressConvert进行对象转换
 *                      BeanUtil工具：简单属性复制使用Hutool工具
 *                   5. 异常处理
 *                      业务异常：会员不存在时抛出明确的BizException
 *                      断言校验：关键业务操作使用断言确保执行成功
 *                      这个实现类很好地遵循了单一职责原则，每个方法都有明确的职责，同时通过依赖注入和转换器模式实现了良好的解耦。

 * @Author: 雒世松
 * @Date: 2025/6/5 18:59
 * @param
 * @return:
 **/

@Service   // 标记为Spring的服务层组件，由Spring容器管理
@RequiredArgsConstructor   // Lombok注解，为final字段生成构造函数
@Slf4j  // Lombok注解，提供日志记录功能
public class UmsMemberServiceImpl extends ServiceImpl<UmsMemberMapper, UmsMember> implements UmsMemberService {

    // 依赖注入开始
    private final RedisTemplate redisTemplate;  // Redis操作模板，用于缓存操作
    private final UmsMemberConverter umsMemberConverter; // 会员对象转换器，用于DTO/Entity/VO之间的转换

    private final UmsMemberAddressConverter umsMemberAddressConverter;  // 地址对象转换器
    private final UmsMemberAddressService addressService;  // 会员地址服务
    // 依赖注入结束

    private final WxApiService wxApiService;
    private final TenantFeignClient tenantFeignClient;

    /**
     *   todo  分页查询会员列表（支持按昵称模糊查询）
     *
     * @param page 分页参数对象，包含页码、每页大小等信息
     * @param nickname 会员昵称（可选，用于模糊查询）
     * @return 分页结果，包含会员数据列表和分页信息
     */
    @Override
    public IPage<UmsMember> list(Page<UmsMember> page, String nickname) {

        log.info("调用Mapper层的自定义分页查询方法");
        List<UmsMember> list = this.baseMapper.list(page, nickname);

        log.info("将查询结果设置到分页对象中");
        page.setRecords(list);
        return page;
    }


    /**
     *   TODO           添加商品浏览历史记录到Redis
     *              使用ZSet实现，按时间戳排序，只保留最近10条记录
     *
     * @param product 商品浏览历史VO对象，包含商品信息
     * @param userId 会员ID
     */
    @Override
    public void addProductViewHistory(ProductHistoryVO product, Long userId) {

        log.info("验证用户ID是否有效");
        if (userId != null) {

            log.info("生成Redis键：USER_PRODUCT_HISTORY + userId");
            String key = MemberConstants.USER_PRODUCT_HISTORY + userId;

            log.info("将商品信息添加到ZSet，分数为当前时间戳（实现按时间排序）");
            redisTemplate.opsForZSet().add(key, product, System.currentTimeMillis());

            log.info("获取当前ZSet的大小（记录条数）");
            Long size = redisTemplate.opsForZSet().size(key);

            log.info("如果记录数超过10条，移除最早的记录（保持最多10条）");
            if (size > 10) {
                redisTemplate.opsForZSet().removeRange(key, 0, size - 11);
            }
        }
    }


    /**
     *  todo 获取会员的商品浏览历史记录（最近10条）
     *
     * @param userId 会员ID
     * @return 商品浏览历史记录集合，按时间倒序排列（最近浏览的在前面）
     */
    @Override
    public Set<ProductHistoryVO> getProductViewHistory(Long userId) {

        log.info("从ZSet中获取最近10条记录，reverseRange实现倒序排列");
        return redisTemplate.opsForZSet().reverseRange(MemberConstants.USER_PRODUCT_HISTORY + userId,
                0,   // 起始索引
                9);    // 结束索引（共10条记录）
    }

    /**
     *        TODO           根据微信openId获取会员认证信息
     *                  主要用于微信登录认证场景
     *
     * @param openId 微信用户唯一标识
     * @return 会员认证信息DTO，包含会员ID、openId、状态等关键信息
     *         如果会员不存在返回null
     */
    @Override
    public MemberAuthDTO getMemberByOpenId(String openId) {


        log.info("构建查询条件：按openId精确匹配，只查询必要字段");
        UmsMember entity = this.getOne(new LambdaQueryWrapper<UmsMember>()
                .eq(UmsMember::getOpenId, openId)
                .select(UmsMember::getId,     // 会员ID
                        UmsMember::getOpenId,  // 微信openId
                        UmsMember::getStatus  // 会员状态
                )
        );


        if (entity == null) {
            log.info("会员不存在时返回null，由调用方处理");
           return null;
        }

        log.info("使用转换器将Entity转换为认证DTO");
        return umsMemberConverter.entity2openIdAuthDTO(entity);
    }

    /**
     * 根据 openId 和 tenantId获取会员认证信息
     *
     * @param openId
     * @return
     */
    @Override
    public MemberAuthDTO loadMemberByOpenIdAndTenantId(String openId, Long tenantId) {

        // ✅ 参数优先；没传则从上下文取（ClientIdTenantResolutionFilter 已设）
        Long effectiveTenantId = tenantId != null
                ? tenantId
                : TenantContextHolder.getTenantId();

        log.info("【ums】loadMemberByOpenIdAndTenantId入参tenantId={},认证阶段上下文tenantId={}", tenantId,TenantContextHolder.getTenantId());
        if (effectiveTenantId == null) {
            throw new IllegalStateException(
                    "租户上下文未初始化，请确认请求经 ClientIdTenantResolutionFilter 解析");
        }

        UmsMember umsMember = this.getOne(new LambdaQueryWrapper<UmsMember>()
                .eq(UmsMember::getOpenId, openId)
                .eq(UmsMember::getTenantId, effectiveTenantId)   // ← 用 effectiveTenantId
                .select(UmsMember::getId,     // 会员ID
                        UmsMember::getNickName,  // 昵称
                        UmsMember::getMobile,  // 手机号
                        UmsMember::getOpenId,  // 微信openId
                        UmsMember::getTenantId,  // tenantId
                        UmsMember::getStatus  // 会员状态
                )
        );
        log.info("【Ums】构建查询条件：按openId 和 tenantId精确匹配，只查询必要字段,umsMember:{}",umsMember);
        if (umsMember == null) {
            log.info("【Ums】会员不存在时返回null，由调用方处理");
            return null;
        }

        MemberAuthDTO memberAuthDTO =  umsMemberConverter.entity2openIdAuthDTO(umsMember);
        log.info("【Ums】使用转换器将Entity转换为认证memberAuthDTO:{}",memberAuthDTO);

        return memberAuthDTO;

    }

    /**
     *        todo                              根据手机号获取会员认证信息
     *                                      主要用于手机号登录认证场景
     *
     * @param mobile 手机号码
     * @return 会员认证信息DTO
     * @throws BizException 当会员不存在时抛出业务异常
     */
    @Override
    public MemberAuthDTO getMemberByMobile(String mobile) {

        log.info("构建查询条件：按手机号精确匹配");
        UmsMember entity = this.getOne(new LambdaQueryWrapper<UmsMember>()
                .eq(UmsMember::getMobile, mobile)
                .select(UmsMember::getId,   // 会员ID
                        UmsMember::getMobile,   // 手机号
                        UmsMember::getStatus   // 会员状态
                )
        );
        log.info("会员不存在时抛出业务异常");
        if (entity == null) {
            throw new BizException(ResultCode.USER_NOT_EXIST);
        }
        return umsMemberConverter.entity2MobileAuthDTO(entity);
    }

    /**
     *  TODO 新增会员（会员注册）
     *
     * @param memberRegisterForm 会员注册信息DTO
     * @return 新增会员的ID
     * @throws AssertionError 当保存失败时抛出断言异常
     */
    @Override
    public MemberRegisterDTO registerMember(MemberRegisterForm memberRegisterForm) {

        String openId = memberRegisterForm.getOpenId();
        Long tenantId = TenantContextHolder.getTenantId();

        log.info("【Ums】注册会员入参 openId:{}, tenantId:{}", openId, tenantId);
        // 2. 再插：设置默认头像昵称 头像由前端上传
//        memberRegisterForm.setAvatarUrl("https://cdn.aioveu.com/aioveu/aioveu-server/avatar/avatar.png");
        memberRegisterForm.setNickName("");   // ← 关键：留空，前端 !nickName 才命中
        memberRegisterForm.setBalance(0L);
        memberRegisterForm.setStatus(1);            // ✅ 给默认状态，避免后面 NPE
// 手机号不在这里设，登录时若授权了手机号由 wechat-login 回写
        log.info("DTO转换为Entity");
        UmsMember umsMember = umsMemberConverter.dto2Entity(memberRegisterForm);

        try {

            // 1. 插入：MP 租户插件会在 SQL 层拼 tenant_id=5，但不会回填到对象
            boolean result = this.save(umsMember); // MP 拦截器塞了 tenant_id=5，但 member.getTenantId() 可能还是 null
            Assert.isTrue(result, "新增会员失败");
            // save() 后：id 已被 MP 回填（@TableId(type=AUTO)）
            log.info("【Ums】注册成功，新会员 id:{}", umsMember.getId());

            // 2. 手动补 tenantId：MP 只拼 SQL 不回填对象，这里补上供 JWT / DTO 使用
            if (umsMember.getTenantId() == null) {
                umsMember.setTenantId(tenantId);
            }
            // 3. 直接用对象转 DTO，不再回查（id/tenantId/status 等字段对象里都已齐全）
            return umsMemberConverter.entity2MemberInfoDTO(umsMember);
        } catch (org.springframework.dao.DuplicateKeyException e) {
            // 3. 并发兜底：另一个请求已先插成功，回查返回即可，不当错误
            log.warn("【Ums】注册时唯一键冲突(并发重复注册)，改为回查已有会员 openId:{}, tenantId:{}", openId, tenantId);
            UmsMember already = this.getOne(new LambdaQueryWrapper<UmsMember>()
                    .eq(UmsMember::getOpenId, openId)
                    .eq(UmsMember::getTenantId, tenantId)
                    .last("LIMIT 1"));

            // 查不到再只按 openId 兜底（兼容旧数据/索引未改完的过渡期）
            if (already == null) {
                already = this.getOne(new LambdaQueryWrapper<UmsMember>()
                        .eq(UmsMember::getOpenId, openId)
                        .last("LIMIT 1"));
            }

            Assert.notNull(already, "唯一键冲突但回查会员失败，数据异常");
            return umsMemberConverter.entity2MemberInfoDTO(already);
        }

    }


    /**
     * 完善会员资料（昵称/头像/手机号）
     * */
    @Override
    public boolean completeProfile(Long memberId, String nickName, String avatarUrl, String mobile
            , String phoneCode, Long tenantId
    ) {

        log.info("【Ums】完善资料前端表单 memberId:{}, nickName:{},avatarUrl:{}, mobile:{}, phoneCode:{}, tenantId:{}",
                memberId, nickName,avatarUrl, mobile,phoneCode,tenantId);

        // ✅ 关键：phoneCode 优先换真号；换不到再用手输 mobile
        String realMobile = mobile;
        if (StrUtil.isBlank(realMobile) && StrUtil.isNotBlank(phoneCode)) {
            String phoneFromCode = getPhoneByCode(phoneCode, tenantId);
            log.info("【Ums】phoneCode 优先换真号 phoneFromCode:{}", phoneFromCode);
            if (StrUtil.isNotBlank(phoneFromCode)) {
                realMobile = phoneFromCode;   // 以微信换到的为准
            }
        }


        LambdaUpdateWrapper<UmsMember> uw = new LambdaUpdateWrapper<>();
        uw.eq(UmsMember::getId, memberId);
        if (nickName != null && !nickName.isEmpty()) uw.set(UmsMember::getNickName, nickName);
        if (avatarUrl != null && !avatarUrl.isEmpty()) uw.set(UmsMember::getAvatarUrl, avatarUrl);
        if (realMobile != null && !realMobile.isEmpty())      uw.set(UmsMember::getMobile, realMobile);
        log.info("【Ums】完善后资料 memberId:{}, nickName:{}, realMobile:{}", memberId, nickName, realMobile);
        return this.update(uw);
    }


    /**
     * 微信换手机号
     * */
    @Override
    public String getPhoneByCode(String phoneCode, Long tenantId) {
        if (StrUtil.isBlank(phoneCode)) {
            log.warn("【Ums】phoneCode为空, tenantId={}", tenantId);
            return null;
        }

        // 1. 按租户取 appId/appSecret
        TenantWxAppVo wxAppConfig;
        try {
            Result<TenantWxAppVo> result = tenantFeignClient.getWxConfigByTenantId(tenantId);
            if (result == null || result.getData() == null) {
                log.error("【Ums】租户未配置小程序 appId/secret, tenantId={}", tenantId);
                return null;
            }
            wxAppConfig = result.getData();
        } catch (Exception e) {
            log.error("【Ums】查询租户微信配置异常, tenantId={}", tenantId, e);
            return null;
        }

        // 2. 调公共模块换手机号
        WxPhoneDTO phone;
        try {
            phone = wxApiService.getPhoneNumber(
                    phoneCode, wxAppConfig.getWxAppid(), wxAppConfig.getAppSecret());
        } catch (Exception e) {
            log.error("【Ums】调用wxApiService换手机号异常, tenantId={}, appid={}",
                    tenantId, wxAppConfig.getWxAppid(), e);
            return null;
        }

        if (phone == null) {
            log.error("【Ums】换手机号返回null(可能token重试仍失败), tenantId={}, appid={}",
                    tenantId, wxAppConfig.getWxAppid());
            return null;
        }


        // 3. watermark 校验：确保 code 是该租户小程序签发的（防跨租户串号/伪造）
        String wxAppid = wxAppConfig.getWxAppid();
        if (!wxAppid.equals(phone.getAppid())) {
            log.error("【Ums】appid不匹配, 拒绝使用. code签发appid={}, 租户appid={}, tenantId={}",
                    phone.getAppid(), wxAppid, tenantId);
            return null;   // 校验失败直接拒，不用这个号
        }

        // 4. 优先用纯号（不带86区号），兜底用 phoneNumber
        String mobile = StrUtil.blankToDefault(phone.getPurePhoneNumber(), phone.getPhoneNumber());
        if (StrUtil.isBlank(mobile)) {
            log.error("【Ums】换号成功但手机号为空, tenantId={}, appid={}", tenantId, wxAppid);
            return null;
        }

        log.info("【Ums】code换手机号成功, tenantId={}, mobile={}", tenantId, mobile);
        return mobile;

    }

    /**
     *   用 openId + tenant_id 查当前用户
     * @return 会员信息VO对象，包含前端展示所需字段
     */
    @Override
    public UmsMemberVO getCurrMemberInfoByOpenIdAndTenantId() {


        String openId = JwtSecurityUtils.getOpenId();  //之前是这里的问题
        // ✅ tenantId：JWT 优先，兜底取上下文（ClientIdTenantResolutionFilter/网关已设）
        Long tenantId = JwtSecurityUtils.getTenantId();
        if (tenantId == null) {
            tenantId = TenantContextHolder.getTenantId();
        }
        log.info("【Ums】openId={}, tenantId={}", openId, tenantId);

        if (openId == null) {
            throw new IllegalStateException("openId 为空，无法查询会员信息");
        }
        if (tenantId == null) {
            throw new IllegalStateException("tenantId 为空：JWT 与上下文均无租户，无法查询");
        }


        log.info("【Ums】构建查询条件：按openId 和 tenantId精确匹配，只查询必要字段openId:{},tenantId:{}",openId,tenantId);
        UmsMember umsMember = this.getOne(new LambdaQueryWrapper<UmsMember>()
                .eq(UmsMember::getOpenId, openId)
                .eq(UmsMember::getTenantId, tenantId)
                .select(UmsMember::getId,    // 会员ID
                        UmsMember::getNickName,  // 昵称
                        UmsMember::getAvatarUrl,  // 头像
                        UmsMember::getMobile,   // 手机号
                        UmsMember::getBalance  // 账户余额
                )
                .last("LIMIT 1")  // ✅ 防重复数据抛异常
        );

        if (umsMember == null) {   // ✅ 判空，别静默返回空 VO
            log.error("【Ums】未查到会员 openId={}, tenantId={}", openId, tenantId);
            throw new UsernameNotFoundException("会员不存在");
        }

        UmsMemberVO umsMemberVO = new UmsMemberVO();
        BeanUtil.copyProperties(umsMember, umsMemberVO);
        log.info("【Ums】查询到会员信息:{}", umsMemberVO);
        return umsMemberVO;
    }

    /**
     *     todo         获取当前登录会员的详细信息
     *              从安全上下文中获取当前会员ID，查询会员基本信息
     *
     * @return 会员信息VO对象，包含前端展示所需字段
     */
    @Override
    public UmsMemberVO getCurrMemberInfoByMemberId() {

        log.info("从安全工具类获取当前登录会员ID");
        Long memberId = JwtSecurityUtils.getMemberId();


        log.info("构建查询条件：按会员ID查询，只选择需要的字段");
        UmsMember umsMember = this.getOne(new LambdaQueryWrapper<UmsMember>()
                .eq(UmsMember::getId, memberId)
                .select(UmsMember::getId,    // 会员ID
                        UmsMember::getNickName,  // 昵称
                        UmsMember::getAvatarUrl,  // 头像
                        UmsMember::getMobile,   // 手机号
                        UmsMember::getBalance  // 账户余额
                )
        );


        UmsMemberVO umsMemberVO = new UmsMemberVO();
        BeanUtil.copyProperties(umsMember, umsMemberVO);
        log.info("创建VO对象并复制属性:{}", umsMemberVO);
        return umsMemberVO;
    }

    /**
     *  TODO 获取指定会员的地址列表
     *
     * @param memberId 会员ID
     * @return 会员地址DTO列表
     */
    @Override
    public List<MemberAddressDTO> listMemberAddress(Long memberId) {


        log.info("查询该会员的所有地址记录");
        List<UmsMemberAddress> entities = addressService.list(
                new LambdaQueryWrapper<UmsMemberAddress>()
                        .eq(UmsMemberAddress::getMemberId, memberId)   // 按会员ID过滤
        );

        log.info("将地址Entity列表转换为DTO列表");
        List<MemberAddressDTO> list = umsMemberAddressConverter.entity2Dto(entities);
        return list;
    }


    /**
     * 获取会员分页列表
     *
     * @param queryParams 查询参数
     * @return {@link IPage<UmsMemberVO>} 会员分页列表
     */
    @Override
    public IPage<UmsMemberVO> getUmsMemberPage(UmsMemberQuery queryParams) {
        Page<UmsMemberVO> pageVO = this.baseMapper.getUmsMemberPage(
                new Page<>(queryParams.getPageNum(), queryParams.getPageSize()),
                queryParams
        );
        return pageVO;
    }

    /**
     * 获取会员表单数据
     *
     * @param id 会员ID
     * @return 会员表单数据
     */
    @Override
    public UmsMemberForm getUmsMemberFormData(Long id) {
        UmsMember entity = this.getById(id);
        return umsMemberConverter.toForm(entity);
    }

    /**
     * 新增会员
     *
     * @param formData 会员表单对象
     * @return 是否新增成功
     */
    @Override
    public boolean saveUmsMember(UmsMemberForm formData) {
        UmsMember entity = umsMemberConverter.toEntity(formData);
        return this.save(entity);
    }

    /**
     * 更新会员
     *
     * @param id   会员ID
     * @param formData 会员表单对象
     * @return 是否修改成功
     */
    @Override
    public boolean updateUmsMember(Long id,UmsMemberForm formData) {
        UmsMember entity = umsMemberConverter.toEntity(formData);
        return this.updateById(entity);
    }

    /**
     * 删除会员
     *
     * @param ids 会员ID，多个以英文逗号(,)分割
     * @return 是否删除成功
     */
    @Override
    public boolean deleteUmsMembers(String ids) {
        Assert.isTrue(StrUtil.isNotBlank(ids), "删除的会员数据为空");
        // 逻辑删除
        List<Long> idList = Arrays.stream(ids.split(","))
                .map(Long::parseLong)
                .toList();
        return this.removeByIds(idList);
    }
}
