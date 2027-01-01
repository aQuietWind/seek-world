package seek.world.server.user.login.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import seek.starter.starter.db.redis.starter.core.OtpTemplate;
import seek.starter.starter.support.config.object.common.common.object.exception.BizException;
import seek.starter.starter.support.config.object.common.common.object.exception.ErrorCodeEnum;
import seek.world.server.user.login.caffeine.PasswordCaffeine;
import seek.world.server.user.login.caffeine.PhoneCaffeine;
import seek.world.server.user.login.config.PropertiesConfig;
import seek.world.server.user.login.mapper.PasswordMapper;
import seek.world.server.user.login.service.PasswordService;

@Service
public class PasswordServiceImpl implements PasswordService {

    private final PasswordCaffeine passwordCaffeine;
    private final OtpTemplate otpTemplate;
    private final PasswordEncoder passwordEncoder;
    private final PropertiesConfig.RedisKey redisKey;
    private final PasswordMapper passwordMapper;
    private final PhoneCaffeine phoneCaffeine;
    @Autowired
    public PasswordServiceImpl(PasswordCaffeine passwordCaffeine,OtpTemplate otpTemplate,PasswordEncoder passwordEncoder
            ,PropertiesConfig propertiesConfig,PasswordMapper passwordMapper,PhoneCaffeine phoneCaffeine){
        this.passwordCaffeine = passwordCaffeine;
        this.otpTemplate = otpTemplate;
        this.passwordEncoder = passwordEncoder;
        this.redisKey = propertiesConfig.getRedisKey();
        this.passwordMapper = passwordMapper;
        this.phoneCaffeine = phoneCaffeine;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void passwordUpdate(long userId, String newPassword, String otp) {
        otpTemplate.checkOtp(redisKey.getUpdatePasswordOtp(),phoneCaffeine.getAndAutoLoadAllCaffeine(userId,passwordMapper::getPhone),otp);
        String phone=passwordMapper.updatePassword(userId,passwordEncoder.encode(newPassword));
        if (phone==null){
            throw new BizException(ErrorCodeEnum.DATA_NOT_FOUND);
        }
        //删除旧密码的缓存
        passwordCaffeine.deleteRedisCaffeine(phone);
    }

    @Override
    public String passwordUpdateGetOtp(long userId) {
        return otpTemplate.generateOtpAndRecordWithDefault(redisKey.getUpdatePasswordOtp(),phoneCaffeine.getAndAutoLoadAllCaffeine(userId,passwordMapper::getPhone));
    }
}
