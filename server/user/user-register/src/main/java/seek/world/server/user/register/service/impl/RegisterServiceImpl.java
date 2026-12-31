package seek.world.server.user.register.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import seek.starter.starter.db.redis.starter.core.OtpTemplate;
import seek.starter.starter.db.redis.starter.core.RedisIdTemplate;
import seek.starter.starter.support.config.object.common.common.object.exception.BizException;
import seek.starter.starter.support.config.object.common.common.object.exception.ErrorCodeEnum;
import seek.world.server.user.register.config.PropertiesConfig;
import seek.world.server.user.register.mapper.RegisterMapper;
import seek.world.server.user.register.service.RegisterService;

@Service
public class RegisterServiceImpl implements RegisterService {

    private final RegisterMapper registerMapper;
    private final PasswordEncoder passwordEncoder;
    private final OtpTemplate otpTemplate;
    private final PropertiesConfig propertiesConfig;
    private final RedisIdTemplate redisIdTemplate;
    @Autowired
    public RegisterServiceImpl(RegisterMapper registerMapper, PasswordEncoder passwordEncoder, OtpTemplate otpTemplate
            , PropertiesConfig propertiesConfig, RedisIdTemplate redisIdTemplate) {
        this.registerMapper = registerMapper;
        this.passwordEncoder = passwordEncoder;
        this.otpTemplate = otpTemplate;
        this.propertiesConfig = propertiesConfig;
        this.redisIdTemplate = redisIdTemplate;
    }

    //获取注册验证码
    @Override
    public String otp(String phoneNumber) {
        return otpTemplate.generateOtpAndRecordWithDefault(propertiesConfig.getRedisKey().getRegisterOtp(),phoneNumber);
    }

    //注册
    @Override
    public void register(String phoneNumber, String otp, String password) {
        otpTemplate.checkOtp(propertiesConfig.getRedisKey().getRegisterOtp(),phoneNumber,otp);
        //密码的hash盐
        String passwordHash = passwordEncoder.encode(password);
        //注册
        if (!registerMapper.register(redisIdTemplate.IdGenerateByIncrease(propertiesConfig.getRedisKey().getUserId()), phoneNumber,passwordHash)){
            throw new BizException(ErrorCodeEnum.DATA_SURVIVE,"该手机号已被注册使用");
        }
    }
}
