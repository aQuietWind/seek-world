package seek.world.server.user.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import seek.starter.starter.support.argument.check.aop.starter.core.AbleCheckPointCut;
import seek.starter.starter.support.config.object.common.common.object.dto.Result;
import seek.starter.starter.support.config.object.web.context.RequestContextStore;
import seek.starter.starter.web.argument.check.web.starter.enums.ArgumentEnum;
import seek.world.server.user.enums.RequestPathEnums;
import seek.world.server.user.service.SeekService;

import java.util.List;

@RestController
@RequestMapping(RequestPathEnums.SEEK)
@AbleCheckPointCut
public class SeekController {

    private final SeekService seekService;
    @Autowired
    public SeekController(SeekService seekService) {
        this.seekService = seekService;
    }

    @PutMapping(RequestPathEnums.SEEK_NAME)
    public Result<List<Long>> update(@RequestParam(ArgumentEnum.CheckEnum.Name) String name) {
        return Result.success(seekService.seekName(RequestContextStore.get().getTokenIdByLong(), name));
    }


}
