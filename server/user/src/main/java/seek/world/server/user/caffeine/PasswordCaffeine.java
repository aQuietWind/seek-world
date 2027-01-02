package seek.world.server.user.caffeine;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import seek.starter.starter.common.caffeine.starter.core.JvmCaffeineParent;
import seek.starter.starter.db.redis.starter.core.RedisTemplate;
import seek.world.server.user.config.PropertiesConfig;

@Component
public class PasswordCaffeine extends JvmCaffeineParent<String,String> {
    @Autowired
    public PasswordCaffeine(RedisTemplate redisTemplate, PropertiesConfig propertiesConfig) {
        super(redisTemplate, String.class, propertiesConfig.getPasswordCaffeine());
    }
}
