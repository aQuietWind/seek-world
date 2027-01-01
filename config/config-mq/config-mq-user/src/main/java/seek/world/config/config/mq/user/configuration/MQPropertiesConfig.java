package seek.world.config.config.mq.user.configuration;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.boot.context.properties.ConfigurationProperties;
import seek.world.enums.enums.module.param.ServerEnums;

@ConfigurationProperties(ServerEnums.MQ_BINDING_CONFIG_BASIC_DESTINATION_PREFIX +ServerEnums.USER)
@Data
@NoArgsConstructor
@AllArgsConstructor
public class MQPropertiesConfig {

}
