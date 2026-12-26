package seek.world.server.user.login.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("132")
public class RegisterController {

    @GetMapping
    public String index() {
        return "Hello World";
    }
}
