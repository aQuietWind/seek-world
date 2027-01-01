package seek.world.server.user.login.service.impl;

import jakarta.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import seek.starter.starter.db.redis.starter.core.OtpTemplate;
import seek.starter.starter.support.config.object.common.common.object.exception.BizException;
import seek.starter.starter.support.config.object.common.common.object.exception.ErrorCodeEnum;
import seek.starter.starter.web.jwt.starter.core.TokenTemplate;
import seek.world.enums.enums.module.param.RoleEnums;
import seek.world.server.user.login.caffeine.PasswordCaffeine;
import seek.world.server.user.login.config.PropertiesConfig;
import seek.world.server.user.login.mapper.LoginMapper;
import seek.world.server.user.login.service.LoginService;

@Service
public class LoginServiceImpl implements LoginService {

    private final PasswordCaffeine passwordCaffeine;
    private final OtpTemplate otpTemplate;
    private final PasswordEncoder passwordEncoder;
    private final LoginMapper loginMapper;
    private final PropertiesConfig.RedisKey redisKey;
    private final TokenTemplate tokenTemplate;
    @Autowired
    public LoginServiceImpl(PasswordCaffeine passwordCaffeine
            ,OtpTemplate otpTemplate,PasswordEncoder passwordEncoder,LoginMapper loginMapper,PropertiesConfig propertiesConfig
            ,TokenTemplate tokenTemplate){
        this.passwordCaffeine = passwordCaffeine;
        this.otpTemplate = otpTemplate;
        this.passwordEncoder = passwordEncoder;
        this.loginMapper = loginMapper;
        this.redisKey = propertiesConfig.getRedisKey();
        this.tokenTemplate = tokenTemplate;
    }


    @Override
    @Transactional(rollbackFor = Exception.class)
    public void loginByPhone(String phone, String otp, HttpServletResponse response) {
        otpTemplate.checkOtp(redisKey.getLoginOtp(),phone,otp);
        Long userId=loginMapper.loginByPhone(phone);
        if(userId==null)throw new BizException(ErrorCodeEnum.PARAM_ERROR);
        tokenTemplate.getAndRecordToken(userId,response,RoleEnums.USER);
    }

    @Override
    public String loginByPhoneGetOtp(String phone) {
        return otpTemplate.generateOtpAndRecordWithDefault(redisKey.getLoginOtp(), phone);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void loginByPassword(String phone, String password, HttpServletResponse response) {
        String hash=passwordCaffeine.getAndAutoLoadOnlyRedis(phone,loginMapper::getPassword);
        if(hash==null)throw new BizException(ErrorCodeEnum.PARAM_ERROR);
        if (!passwordEncoder.matches(password,hash)){
            throw new BizException(ErrorCodeEnum.PARAM_ERROR,"手机号或者密码错误");
        }
        tokenTemplate.getAndRecordToken(loginMapper.loginByPhone(phone),response,RoleEnums.USER);
    }

    @Override
    public void refresh(long userId,HttpServletResponse response) {
        tokenTemplate.getAndRecordToken(userId,response,RoleEnums.USER);
    }
}
