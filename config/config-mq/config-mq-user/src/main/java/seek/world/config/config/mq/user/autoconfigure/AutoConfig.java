package seek.world.config.config.mq.user.autoconfigure;

import org.springframework.beans.factory.support.BeanDefinitionRegistryPostProcessor;
import org.springframework.boot.autoconfigure.AutoConfiguration;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.boot.context.properties.bind.Binder;
import org.springframework.context.annotation.Bean;
import org.springframework.core.env.Environment;
import seek.starter.starter.mq.rabbitmq.starter.util.BindingRegisterBeanUtil;
import seek.world.config.config.mq.user.configuration.MQPropertiesConfig;
import seek.world.config.config.mq.user.enums.PackageEnum;
import seek.world.enums.enums.module.param.MQConfigEnums;
import seek.world.enums.enums.module.param.ModuleEnums;
import seek.world.enums.enums.module.param.ServerEnums;

import java.util.Arrays;
import java.util.List;

@AutoConfiguration(PackageEnum.Full_Package_Prefix+ModuleEnums.IMPORT_FILE_NAME)
@EnableConfigurationProperties(MQPropertiesConfig.class)
public class AutoConfig {

    //创建延迟交换机组
    @Bean(PackageEnum.Full_Package_Prefix+ MQConfigEnums.BINDING_BEAN_PROCESSOR)
    public BeanDefinitionRegistryPostProcessor exchangeBeanDefinitionRegistryPostProcessor(Environment environment) {
        return registry -> {
            // Binder 直接绑定，复用 MQPropertiesConfig,不需要依赖它提前成为 Bean
            Binder binder = Binder.get(environment);
            MQPropertiesConfig prop = binder.bind(
                    ServerEnums.MQ_BINDING_CONFIG_BASIC_DESTINATION_PREFIX + ServerEnums.USER,
                    MQPropertiesConfig.class
            ).get();

            System.err.println(prop.getExchange());
            System.err.println(Arrays.toString(prop.getBindings()));

            BindingRegisterBeanUtil.quickRegistrar(
                    PackageEnum.appendByFullPackage("binding"),
                    List.of(prop.getExchange()),
                    List.of(prop.getBindings())
            ).postProcessBeanDefinitionRegistry(registry);
        };
    }
}
