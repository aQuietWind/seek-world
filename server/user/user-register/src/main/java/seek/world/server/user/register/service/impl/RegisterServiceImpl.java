package seek.world.server.user.register.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import seek.starter.starter.db.redis.starter.core.OPTTemplate;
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
    private final OPTTemplate optTemplate;
    private final PropertiesConfig propertiesConfig;
    private final RedisIdTemplate redisIdTemplate;
    @Autowired
    public RegisterServiceImpl(RegisterMapper registerMapper, PasswordEncoder passwordEncoder, OPTTemplate optTemplate
            , PropertiesConfig propertiesConfig, RedisIdTemplate redisIdTemplate) {
        this.registerMapper = registerMapper;
        this.passwordEncoder = passwordEncoder;
        this.optTemplate = optTemplate;
        this.propertiesConfig = propertiesConfig;
        this.redisIdTemplate = redisIdTemplate;
    }

    //获取登陆验证码
    @Override
    public String opt(String phoneNumber) {
        return optTemplate.generateOPTAndRecordWithDefault(propertiesConfig.getRedisKey().getRegisterOpt(),phoneNumber);
    }

    //登陆
    @Override
    public void register(String phoneNumber, String opt, String password) {
        optTemplate.checkOPT(propertiesConfig.getRedisKey().getRegisterOpt(),phoneNumber,opt);
        //密码的hash盐
        String passwordHash = passwordEncoder.encode(password);
        //注册
        if (!registerMapper.register(redisIdTemplate.IdGenerateByIncrease(propertiesConfig.getRedisKey().getUserId()), phoneNumber,passwordHash)){
            throw new BizException(ErrorCodeEnum.DATA_SURVIVE,"该手机号已被注册使用");
        }
    }
}
