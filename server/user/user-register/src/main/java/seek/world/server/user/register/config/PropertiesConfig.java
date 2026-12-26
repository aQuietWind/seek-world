package seek.world.server.user.register.config;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.boot.context.properties.ConfigurationProperties;
import seek.starter.starter.support.config.object.db.redis.RedisKeyData;
import seek.world.server.user.register.enums.ModuleEnum;

@AllArgsConstructor
@NoArgsConstructor
@Data
@ConfigurationProperties(ModuleEnum.CONFIG_NAME)
public class PropertiesConfig {
    private RedisKey redisKey;

    @AllArgsConstructor
    @NoArgsConstructor
    @Data
    public static class RedisKey {
        private RedisKeyData registerOpt;
        private RedisKeyData userId;
    }
}
