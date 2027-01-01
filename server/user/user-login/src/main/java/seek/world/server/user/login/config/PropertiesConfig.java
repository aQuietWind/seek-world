package seek.world.server.user.login.config;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;
import seek.starter.starter.support.config.object.db.redis.RedisKeyData;
import seek.world.server.user.login.enums.ServerEnum;

@AllArgsConstructor
@NoArgsConstructor
@Data
@ConfigurationProperties(ServerEnum.CONFIG_NAME)
@Configuration
public class PropertiesConfig {
    private RedisKey redisKey;

    @AllArgsConstructor
    @NoArgsConstructor
    @Data
    public static class RedisKey {
        private RedisKeyData registerOtp;
        private RedisKeyData userId;
    }
}
