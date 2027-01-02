package seek.world.server.user.caffeine;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import seek.starter.starter.common.caffeine.starter.core.JvmCaffeineParent;
import seek.starter.starter.db.redis.starter.core.RedisTemplate;
import seek.world.entity.entity.user.UserEntity;
import seek.world.server.user.config.PropertiesConfig;

@Component
public class UserCaffeine extends JvmCaffeineParent<Long, UserEntity> {
    @Autowired
    public UserCaffeine(RedisTemplate redisTemplate, PropertiesConfig propertiesConfig) {
        super(redisTemplate, UserEntity.class, propertiesConfig.getUserCaffeine());
    }
}
