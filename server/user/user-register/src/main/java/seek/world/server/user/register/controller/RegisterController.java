package seek.world.server.user.register.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import seek.starter.starter.db.redis.aop.help.starter.core.CooldownMark;
import seek.starter.starter.support.argument.check.aop.starter.core.AbleCheckPointCut;
import seek.starter.starter.support.config.object.common.common.object.dto.Result;
import seek.starter.starter.web.argument.check.web.starter.enums.ArgumentEnum;
import seek.world.server.user.register.enums.CooldownDestinationEnums;
import seek.world.server.user.register.enums.RequestPathEnums;
import seek.world.server.user.register.service.RegisterService;

@RestController
@RequestMapping(RequestPathEnums.REGISTER)
@AbleCheckPointCut
public class RegisterController {

    private final RegisterService registerService;
    @Autowired
    public RegisterController(RegisterService registerService) {
        this.registerService = registerService;
    }

    @PostMapping(RequestPathEnums.REGISTER_REGISTER)
    //实际性能上并不需要冷却处理
//    @CooldownMark(propertiesDestination = CooldownDestinationEnums.REGISTER_REGISTER)
    public Result<Void> register(
            @RequestParam(value= ArgumentEnum.CheckEnum.Phone) String phoneNumber
            ,@RequestParam(value = ArgumentEnum.CheckEnum.Otp) String otp
            ,@RequestParam(value = ArgumentEnum.CheckEnum.Password) String password) {
        registerService.register(phoneNumber, otp, password);
        return Result.success();
    }

    @GetMapping(RequestPathEnums.REGISTER_OTP)
    public Result<String> otp(@RequestParam(value= ArgumentEnum.CheckEnum.Phone) String phoneNumber) {
        return Result.success(registerService.otp(phoneNumber));
    }
}
