package seek.world.server.user.service.impl;

import jakarta.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import seek.starter.starter.db.redis.aop.help.starter.core.CooldownMark;
import seek.starter.starter.db.redis.aop.help.starter.core.IdMark;
import seek.starter.starter.db.redis.starter.core.OtpTemplate;
import seek.starter.starter.support.config.object.common.common.object.exception.BizException;
import seek.starter.starter.support.config.object.common.common.object.exception.ErrorCodeEnum;
import seek.starter.starter.web.jwt.starter.core.TokenTemplate;
import seek.world.enums.enums.module.param.RoleEnums;
import seek.world.server.user.caffeine.PasswordCaffeine;
import seek.world.server.user.config.PropertiesConfig;
import seek.world.server.user.enums.CooldownDestinationEnums;
import seek.world.server.user.mapper.CredentialsMapper;
import seek.world.server.user.service.LoginService;

@Service
public class LoginServiceImpl implements LoginService {

    private final PasswordCaffeine passwordCaffeine;
    private final OtpTemplate otpTemplate;
    private final PasswordEncoder passwordEncoder;
    private final CredentialsMapper credentialsMapper;
    private final PropertiesConfig.RedisKey redisKey;
    private final TokenTemplate tokenTemplate;
    @Autowired
    public LoginServiceImpl(PasswordCaffeine passwordCaffeine
            , OtpTemplate otpTemplate, PasswordEncoder passwordEncoder, CredentialsMapper credentialsMapper, PropertiesConfig propertiesConfig
            , TokenTemplate tokenTemplate){
        this.passwordCaffeine = passwordCaffeine;
        this.otpTemplate = otpTemplate;
        this.passwordEncoder = passwordEncoder;
        this.credentialsMapper = credentialsMapper;
        this.redisKey = propertiesConfig.getRedisKey();
        this.tokenTemplate = tokenTemplate;
    }


    @Override
    @Transactional(rollbackFor = Exception.class)
    public void loginByPhone(String phone, String otp, HttpServletResponse response) {
        otpTemplate.checkOtp(redisKey.getLoginOtp(),phone,otp);
        Long userId= credentialsMapper.loginByPhone(phone);
        if(userId==null)throw new BizException(ErrorCodeEnum.PARAM_ERROR);
        tokenTemplate.getAndRecordToken(userId,response,RoleEnums.USER);
    }

    @Override
    public String loginByPhoneGetOtp(String phone) {
        return otpTemplate.generateOtpAndRecordWithDefault(redisKey.getLoginOtp(), phone);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    @CooldownMark(propertiesDestination = CooldownDestinationEnums.LOGIN_PASSWORD)
    public void loginByPassword(@IdMark String ip,String phone, String password, HttpServletResponse response) {
        String hash=passwordCaffeine.getAndAutoLoadOnlyRedis(phone, credentialsMapper::getPassword);
        if(hash==null)throw new BizException(ErrorCodeEnum.PARAM_ERROR);
        if (!passwordEncoder.matches(password,hash)){
            throw new BizException(ErrorCodeEnum.PARAM_ERROR,"手机号或者密码错误");
        }
        tokenTemplate.getAndRecordToken(credentialsMapper.loginByPhone(phone),response,RoleEnums.USER);
    }

    @Override
    @CooldownMark(propertiesDestination = CooldownDestinationEnums.LOGIN_REFRESH)
    public void refresh(@IdMark long userId, HttpServletResponse response) {
        tokenTemplate.getAndRecordToken(userId,response,RoleEnums.USER);
    }
}
