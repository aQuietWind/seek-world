package seek.world.server.user.login.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import seek.starter.starter.db.redis.aop.help.starter.core.CooldownMark;
import seek.starter.starter.support.config.object.common.common.object.dto.Result;
import seek.starter.starter.support.config.object.web.context.RequestContextStore;
import seek.starter.starter.web.argument.check.web.starter.enums.ArgumentEnum;
import seek.world.server.user.login.enums.CooldownDestinationEnum;
import seek.world.server.user.login.enums.RequestPathEnum;
import seek.world.server.user.login.service.PasswordService;

@RestController
@RequestMapping(RequestPathEnum.PASSWORD)
public class PasswordController {
    private final PasswordService passwordService;
    @Autowired
    public PasswordController(PasswordService passwordService) {
        this.passwordService = passwordService;
    }

    @PutMapping
    @CooldownMark(propertiesDestination = CooldownDestinationEnum.PASSWORD_UPDATE)
    public Result<Void> update(
            @RequestParam(ArgumentEnum.CheckEnum.Password) String password,
            @RequestParam(ArgumentEnum.CheckEnum.Otp) String otp) {
        passwordService.passwordUpdate(RequestContextStore.get().getTokenIdByLong(), password,otp);
        return Result.success();
    }

    @GetMapping
    public Result<String> getOtp() {
        return Result.success(passwordService.passwordUpdateGetOtp(RequestContextStore.get().getTokenIdByLong()));
    }
}
