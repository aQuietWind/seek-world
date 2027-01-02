package seek.world.server.user.controller;

import jakarta.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import seek.starter.starter.db.redis.aop.help.starter.core.CooldownMark;
import seek.starter.starter.support.argument.check.aop.starter.core.AbleCheckPointCut;
import seek.starter.starter.support.argument.check.aop.starter.core.CheckMark;
import seek.starter.starter.support.config.object.common.common.object.dto.Result;
import seek.starter.starter.support.config.object.web.context.RequestContextStore;
import seek.starter.starter.web.argument.check.web.starter.enums.ArgumentEnum;
import seek.world.entity.entity.user.UserEntity;
import seek.world.server.user.enums.CooldownDestinationEnums;
import seek.world.server.user.enums.RequestPathEnums;
import seek.world.server.user.service.ReadService;

import java.util.List;

@RestController
@RequestMapping(RequestPathEnums.READ)
@AbleCheckPointCut
public class ReadController {


    private final ReadService readService;
    @Autowired
    public ReadController(ReadService readService) {
        this.readService = readService;
    }

    @GetMapping(RequestPathEnums.READ_SIMPLE)
    @CooldownMark(propertiesDestination = CooldownDestinationEnums.READ_SIMPLE)
    public Result<List<UserEntity>> simple(@RequestBody List<Long> userIds) {
        return Result.success(readService.simple(userIds));
    }

    @GetMapping(RequestPathEnums.READ_DETAIL)
    @CooldownMark(propertiesDestination = CooldownDestinationEnums.READ_DETAIL)
    public Result<UserEntity> detail(@RequestParam@CheckMark(ArgumentEnum.CheckEnum.CommonId) Long userId) {
        return Result.success(readService.detail(userId));
    }
    @GetMapping(RequestPathEnums.READ_SELF)
    @CooldownMark(propertiesDestination = CooldownDestinationEnums.READ_SELF)
    public Result<UserEntity> self() {
        return Result.success(readService.self(RequestContextStore.get().getTokenIdByLong()));
    }




}
