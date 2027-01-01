package seek.world.server.user.login.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import seek.starter.starter.db.redis.aop.help.starter.core.CooldownMark;
import seek.world.server.user.login.enums.RequestPathEnum;

@RestController
@RequestMapping(RequestPathEnum.LOGIN)
public class LoginController {

    @GetMapping
    @CooldownMark
    public String index() {
        return "Hello World";
    }
}
