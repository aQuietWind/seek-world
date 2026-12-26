package seek.world.server.user.register.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import seek.starter.starter.db.redis.aop.help.starter.core.CooldownMark;
import seek.starter.starter.support.argument.check.aop.starter.core.AbleCheckPointCut;
import seek.starter.starter.support.config.object.common.common.object.dto.Result;
import seek.starter.starter.web.argument.check.web.starter.enums.ArgumentEnum;
import seek.world.server.user.register.enums.CooldownDestinationEnum;
import seek.world.server.user.register.enums.RequestPathEnum;
import seek.world.server.user.register.service.RegisterService;

@RestController
@RequestMapping(RequestPathEnum.REGISTER)
@AbleCheckPointCut
public class RegisterController {

    private final RegisterService registerService;
    @Autowired
    public RegisterController(RegisterService registerService) {
        this.registerService = registerService;
    }

    @PostMapping(RequestPathEnum.REGISTER_REGISTER)
    @CooldownMark(propertiesDestination = CooldownDestinationEnum.REGISTER_REGISTER)
    public Result<Void> register(
            @RequestParam(value= ArgumentEnum.CheckEnum.Phone) String phoneNumber
            ,@RequestParam(value = ArgumentEnum.CheckEnum.Opt) String opt
            ,@RequestParam(value = ArgumentEnum.CheckEnum.Password) String password) {
        registerService.register(phoneNumber, opt, password);
        return Result.success();
    }

    @PostMapping(RequestPathEnum.REGISTER_OPT)
    public Result<String> opt(@RequestParam(value= ArgumentEnum.CheckEnum.Phone) String phoneNumber) {
        return Result.success(registerService.opt(phoneNumber));
    }
}
