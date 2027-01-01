package seek.world.config.config.mq.suggestion.configuration;


import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.boot.context.properties.ConfigurationProperties;
import seek.starter.starter.support.config.object.mq.rabbitmq.BindingData;
import seek.starter.starter.support.config.object.mq.rabbitmq.DestinationData;
import seek.starter.starter.support.config.object.mq.rabbitmq.ExchangeData;

@ConfigurationProperties
@Data
@NoArgsConstructor
@AllArgsConstructor
public class MQPropertiesConfig {
    private ExchangeData exchange;
    private Destinations destinations;
    private BindingData[] bindings;

    @Data
    @AllArgsConstructor
    @NoArgsConstructor
    public static class Destinations {
        private DestinationData update;
        private DestinationData esSync;
        private DestinationData register;
        private DestinationData delete;
        private DestinationData imageDelete;
    }

}
