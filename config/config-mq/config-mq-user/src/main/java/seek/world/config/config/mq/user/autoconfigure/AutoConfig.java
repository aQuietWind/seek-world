package seek.world.config.config.mq.user.autoconfigure;

import org.springframework.beans.factory.support.BeanDefinitionRegistryPostProcessor;
import org.springframework.boot.autoconfigure.AutoConfiguration;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.context.annotation.Bean;
import seek.starter.starter.mq.rabbitmq.starter.util.BindingRegisterBeanUtil;
import seek.world.config.config.mq.user.configuration.MQPropertiesConfig;
import seek.world.config.config.mq.user.enums.PackageEnum;
import seek.world.enums.enums.module.param.MQConfigEnums;
import seek.world.enums.enums.module.param.ModuleEnums;

import java.util.List;

@AutoConfiguration(PackageEnum.Full_Package_Prefix+ModuleEnums.IMPORT_FILE_NAME)
@EnableConfigurationProperties(MQPropertiesConfig.class)
public class AutoConfig {

    //创建延迟交换机组
    @Bean(PackageEnum.Full_Package_Prefix+ MQConfigEnums.BINDING_BEAN_PROCESSOR)
    public BeanDefinitionRegistryPostProcessor exchangeBeanDefinitionRegistryPostProcessor(MQPropertiesConfig mqPropertiesConfig) {
        return BindingRegisterBeanUtil.quickRegistrar(
                PackageEnum.appendByFullPackage("binding")
                , List.of(.().())
                , List.of(
                ));
    }
}
