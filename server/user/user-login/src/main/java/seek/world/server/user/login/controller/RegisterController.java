package seek.world.server.user.login.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import seek.starter.starter.db.redis.aop.help.starter.core.CooldownMark;

@RestController
@RequestMapping("132")
public class RegisterController {

    @GetMapping
    @CooldownMark
    public String index() {
        return "Hello World";
    }
}
