package seek.world.server.user.login.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import seek.starter.starter.db.redis.starter.core.OtpTemplate;
import seek.starter.starter.web.jwt.starter.core.TokenTemplate;
import seek.world.server.user.login.caffeine.PasswordCaffeine;
import seek.world.server.user.login.caffeine.PhoneCaffeine;
import seek.world.server.user.login.config.PropertiesConfig;
import seek.world.server.user.login.mapper.LoginMapper;
import seek.world.server.user.login.service.LoginService;

@Service
public class LoginServiceImpl implements LoginService {

    private final PhoneCaffeine phoneCaffeine;
    private final PasswordCaffeine passwordCaffeine;
    private final OtpTemplate otpTemplate;
    private final PasswordEncoder passwordEncoder;
    private final LoginMapper loginMapper;
    private final PropertiesConfig.RedisKey redisKey;
    private final TokenTemplate tokenTemplate;
    @Autowired
    public LoginServiceImpl(PhoneCaffeine phoneCaffeine,PasswordCaffeine passwordCaffeine
            ,OtpTemplate otpTemplate,PasswordEncoder passwordEncoder,LoginMapper loginMapper,PropertiesConfig propertiesConfig
            ,TokenTemplate tokenTemplate){
        this.phoneCaffeine = phoneCaffeine;
        this.passwordCaffeine = passwordCaffeine;
        this.otpTemplate = otpTemplate;
        this.passwordEncoder = passwordEncoder;
        this.loginMapper = loginMapper;
        this.redisKey = propertiesConfig.getRedisKey();
        this.tokenTemplate = tokenTemplate;
    }

    @Override
    public void loginByPhone(String phone, String otp) {
        otpTemplate.checkOtp(redisKey.getLoginOtp(),phone,otp);
        tokenTemplate
    }

    @Override
    public String loginByPhoneGetOtp(String phone) {
        return otpTemplate.generateOtpAndRecordWithDefault(redisKey.getLoginOtp(), phone);
    }

    @Override
    public void loginByPassword(String phone, String password) {

    }

    @Override
    public void refresh() {

    }
}
