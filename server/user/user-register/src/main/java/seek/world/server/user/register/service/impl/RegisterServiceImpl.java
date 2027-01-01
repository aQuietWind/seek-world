package seek.world.server.user.register.service.impl;

import org.springframework.amqp.rabbit.core.RabbitTemplate;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import seek.starter.starter.db.redis.starter.core.OtpTemplate;
import seek.starter.starter.db.redis.starter.core.RedisIdTemplate;
import seek.starter.starter.mq.rabbitmq.starter.core.MQTemplate;
import seek.starter.starter.support.config.object.common.common.object.exception.BizException;
import seek.starter.starter.support.config.object.common.common.object.exception.ErrorCodeEnum;
import seek.world.config.config.mq.user.configuration.MQPropertiesConfig;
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
    private final MQPropertiesConfig mqPropertiesConfig;
    private final MQTemplate mqTemplate;
    @Autowired
    public RegisterServiceImpl(RegisterMapper registerMapper, PasswordEncoder passwordEncoder, OtpTemplate otpTemplate
            , PropertiesConfig propertiesConfig, RedisIdTemplate redisIdTemplate, MQPropertiesConfig mqPropertiesConfig
            , MQTemplate mqTemplate) {
        this.registerMapper = registerMapper;
        this.passwordEncoder = passwordEncoder;
        this.otpTemplate = otpTemplate;
        this.propertiesConfig = propertiesConfig;
        this.redisIdTemplate = redisIdTemplate;
        this.mqPropertiesConfig = mqPropertiesConfig;
        this.mqTemplate = mqTemplate;
    }

    //获取注册验证码
    @Override
    public String otp(String phoneNumber) {
        return otpTemplate.generateOtpAndRecordWithDefault(propertiesConfig.getRedisKey().getRegisterOtp(),phoneNumber);
    }

    //注册
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void register(String phoneNumber, String otp, String password) {
        otpTemplate.checkOtp(propertiesConfig.getRedisKey().getRegisterOtp(),phoneNumber,otp);
        //密码的hash盐
        String passwordHash = passwordEncoder.encode(password);
        long userId=redisIdTemplate.IdGenerateByIncrease(propertiesConfig.getRedisKey().getUserId());
        //注册
        if (!registerMapper.register(userId, phoneNumber,passwordHash)){
            throw new BizException(ErrorCodeEnum.DATA_SURVIVE,"该手机号已被注册使用");
        }
        mqTemplate.send(userId,mqPropertiesConfig.getDestinations().getRegister());
    }
}
