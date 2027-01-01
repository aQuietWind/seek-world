package seek.world.server.user.login.controller;

import jakarta.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import seek.starter.starter.db.redis.aop.help.starter.core.CooldownMark;
import seek.starter.starter.support.argument.check.aop.starter.core.AbleCheckPointCut;
import seek.starter.starter.support.config.object.common.common.object.dto.Result;
import seek.starter.starter.support.config.object.common.common.object.exception.BizException;
import seek.starter.starter.support.config.object.web.context.RequestContext;
import seek.starter.starter.support.config.object.web.context.RequestContextStore;
import seek.starter.starter.web.argument.check.web.starter.enums.ArgumentEnum;
import seek.world.enums.enums.module.param.RoleEnums;
import seek.world.server.user.login.enums.CooldownDestinationEnum;
import seek.world.server.user.login.enums.RequestPathEnum;
import seek.world.server.user.login.service.LoginService;

@RestController
@RequestMapping(RequestPathEnum.LOGIN)
@AbleCheckPointCut
public class LoginController {

    private final LoginService loginService;
    @Autowired
    public LoginController(LoginService loginService) {
        this.loginService = loginService;
    }

    @GetMapping(RequestPathEnum.LOGIN_PHONE)
    @CooldownMark(propertiesDestination = CooldownDestinationEnum.LOGIN_PHONE)
    public Result<Void> loginByPhone(
            @RequestParam(ArgumentEnum.CheckEnum.Phone) String phone
            , @RequestParam(ArgumentEnum.CheckEnum.Otp) String otp, HttpServletResponse response) {
        loginService.loginByPhone(phone,otp,response);
        return Result.success();
    }

    @GetMapping(RequestPathEnum.LOGIN_PHONE_OTP)
    public Result<String> loginByPhoneGetOtp(
            @RequestParam(ArgumentEnum.CheckEnum.Phone) String phone) {
        return Result.success(loginService.loginByPhoneGetOtp(phone));
    }


    @GetMapping(RequestPathEnum.LOGIN_PASSWORD)
    @CooldownMark(propertiesDestination = CooldownDestinationEnum.LOGIN_PASSWORD)
    public Result<Void> loginByPassword(
            @RequestParam(ArgumentEnum.CheckEnum.Phone) String phone
            , @RequestParam(ArgumentEnum.CheckEnum.Password) String password, HttpServletResponse response) {
        loginService.loginByPassword(phone,password,response);
        return Result.success();
    }

    @GetMapping(RequestPathEnum.LOGIN_REFRESH)
    @CooldownMark(propertiesDestination = CooldownDestinationEnum.LOGIN_REFRESH)
    public Result<Void> refresh(HttpServletResponse response) {
        RequestContext context = RequestContextStore.get();
        context.checkRole(RoleEnums.USER);
        loginService.refresh(context.getTokenIdByLong(),response);
        return Result.success();
    }
}
