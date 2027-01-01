package seek.world.server.user.login.caffeine;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import seek.starter.starter.common.caffeine.starter.core.JvmCaffeineParent;
import seek.starter.starter.db.redis.starter.core.RedisTemplate;
import seek.world.server.user.login.config.PropertiesConfig;

@Component
public class PasswordCaffeine extends JvmCaffeineParent<String,String> {
    @Autowired
    public PasswordCaffeine(RedisTemplate redisTemplate, Class<String> resultClass, PropertiesConfig propertiesConfig) {
        super(redisTemplate, resultClass, propertiesConfig.getPasswordCaffeine());
    }
}
