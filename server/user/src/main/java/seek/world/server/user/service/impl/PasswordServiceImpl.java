package seek.world.server.user.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import seek.starter.starter.db.redis.aop.help.starter.core.CooldownMark;
import seek.starter.starter.db.redis.aop.help.starter.core.IdMark;
import seek.starter.starter.db.redis.starter.core.OtpTemplate;
import seek.starter.starter.support.config.object.common.common.object.exception.BizException;
import seek.starter.starter.support.config.object.common.common.object.exception.ErrorCodeEnum;
import seek.world.server.user.caffeine.PasswordCaffeine;
import seek.world.server.user.caffeine.PhoneCaffeine;
import seek.world.server.user.config.PropertiesConfig;
import seek.world.server.user.enums.CooldownDestinationEnums;
import seek.world.server.user.mapper.CredentialsMapper;
import seek.world.server.user.service.PasswordService;

@Service
public class PasswordServiceImpl implements PasswordService {

    private final PasswordCaffeine passwordCaffeine;
    private final OtpTemplate otpTemplate;
    private final PasswordEncoder passwordEncoder;
    private final PropertiesConfig.RedisKey redisKey;
    private final CredentialsMapper credentialsMapper;
    private final PhoneCaffeine phoneCaffeine;
    @Autowired
    public PasswordServiceImpl(PasswordCaffeine passwordCaffeine, OtpTemplate otpTemplate, PasswordEncoder passwordEncoder
            , PropertiesConfig propertiesConfig, CredentialsMapper credentialsMapper, PhoneCaffeine phoneCaffeine){
        this.passwordCaffeine = passwordCaffeine;
        this.otpTemplate = otpTemplate;
        this.passwordEncoder = passwordEncoder;
        this.redisKey = propertiesConfig.getRedisKey();
        this.credentialsMapper = credentialsMapper;
        this.phoneCaffeine = phoneCaffeine;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    @CooldownMark(propertiesDestination = CooldownDestinationEnums.PASSWORD_UPDATE)
    public void passwordUpdate(@IdMark long userId, String newPassword, String otp) {
        otpTemplate.checkOtp(redisKey.getUpdatePasswordOtp(),phoneCaffeine.getAndAutoLoadAllCaffeine(userId, credentialsMapper::getPhone),otp);
        String phone= credentialsMapper.updatePassword(userId,passwordEncoder.encode(newPassword));
        if (phone==null){
            throw new BizException(ErrorCodeEnum.DATA_NOT_FOUND);
        }
        //删除旧密码的缓存
        passwordCaffeine.deleteRedisCaffeine(phone);
    }

    @Override
    public String passwordUpdateGetOtp(long userId) {
        return otpTemplate.generateOtpAndRecordWithDefault(redisKey.getUpdatePasswordOtp(),phoneCaffeine.getAndAutoLoadAllCaffeine(userId, credentialsMapper::getPhone));
    }
}
