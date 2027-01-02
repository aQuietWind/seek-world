import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.ContextConfiguration;
import seek.starter.starter.support.config.object.common.common.object.dto.Result;
import seek.starter.starter.support.config.object.common.common.object.exception.ErrorCodeEnum;
import seek.starter.starter.web.web.test.starter.core.TestWebTemplate;
import seek.world.enums.enums.module.param.ModuleEnums;
import seek.world.server.user.register.Application;
import seek.world.server.user.register.enums.RequestPathEnums;
import seek.world.server.user.register.enums.ServerEnums;

import java.util.Map;
import java.util.Random;

public class TestApplication {

    private final TestWebTemplate testWebTemplate=new TestWebTemplate(ModuleEnums.GATEWAY_PORT, ServerEnums.SERVER_NAME);

    @Test
    public void register() {
        String path=RequestPathEnums.REGISTER+RequestPathEnums.REGISTER_OTP;
        String path1=RequestPathEnums.REGISTER+RequestPathEnums.REGISTER_REGISTER;
        Random random=new Random();
        StringBuilder PhoneBuilder=new StringBuilder();
        for (int i = 0; i < 11; i++) {
            PhoneBuilder.append(random.nextInt(10));
        }
        String Phone=PhoneBuilder.toString();
        String Password="123456789";

        testWebTemplate.get(path, Map.of("phone","32132131232231323"), ErrorCodeEnum.PARAM_ERROR);
//        testWebTemplate.get(path, Map.of("phone","12345678929"),null);

        testWebTemplate.post(path1, Map.of("phone", Phone.toString(),"otp","123456","password",Password),ErrorCodeEnum.OTP_NOT_SURVIVE);
        String otp1= (String) testWebTemplate.get(path, Map.of("phone", Phone.toString()),null).getData();
        testWebTemplate.post(path1, Map.of("phone", Phone.toString(),"otp",otp1,"password",Password),null);

        testWebTemplate.post(path1, Map.of("phone", Phone.toString(),"otp","123456","password",Password),ErrorCodeEnum.OTP_NOT_SURVIVE);
        String otp2= (String) testWebTemplate.get(path, Map.of("phone", Phone.toString()),null).getData();
        testWebTemplate.post(path1, Map.of("phone", Phone.toString(),"otp",otp2,"password",Password),ErrorCodeEnum.DATA_SURVIVE);
    }




















}
