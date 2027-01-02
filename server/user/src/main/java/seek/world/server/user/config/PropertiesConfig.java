package seek.world.server.user.config;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;
import seek.starter.starter.support.config.object.common.caffeine.RedisJvmCaffeineData;
import seek.starter.starter.support.config.object.db.redis.RedisKeyData;
import seek.world.server.user.enums.ServerEnums;

@AllArgsConstructor
@NoArgsConstructor
@Data
@ConfigurationProperties(ServerEnums.CONFIG_NAME)
@Configuration
public class PropertiesConfig {
    private RedisKey redisKey;
    private RedisJvmCaffeineData phoneCaffeine;
    private RedisJvmCaffeineData passwordCaffeine;
    private RedisJvmCaffeineData userCaffeine;
    private String imageDir;

    @AllArgsConstructor
    @NoArgsConstructor
    @Data
    public static class RedisKey {
        private RedisKeyData registerOtp;
        private RedisKeyData userId;
        private RedisKeyData loginOtp;
        private RedisKeyData updatePasswordOtp;
    }
}
