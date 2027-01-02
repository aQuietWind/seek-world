package seek.world.server.user.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import seek.starter.starter.db.redis.aop.help.starter.core.CooldownMark;
import seek.starter.starter.support.argument.check.aop.starter.core.AbleCheckPointCut;
import seek.starter.starter.support.argument.check.aop.starter.core.CheckMark;
import seek.starter.starter.support.config.object.common.common.object.dto.Result;
import seek.starter.starter.support.config.object.web.context.RequestContextStore;
import seek.starter.starter.web.argument.check.web.starter.enums.ArgumentEnum;
import seek.world.entity.entity.user.UserEntity;
import seek.world.server.user.enums.CooldownDestinationEnums;
import seek.world.server.user.enums.RequestPathEnums;
import seek.world.server.user.service.WriteService;

import java.util.List;

@RestController
@RequestMapping(RequestPathEnums.WRITE)
@AbleCheckPointCut
public class WriteController {

    private final WriteService writeService;
    @Autowired
    public WriteController(WriteService writeService) {
        this.writeService = writeService;
    }

    @PutMapping(RequestPathEnums.WRITE_UPDATE)
    public Result<Void> update(@RequestBody UserEntity user) {
        writeService.update(RequestContextStore.get().getTokenIdByLong(),user);
        return Result.success();
    }

    @PutMapping(RequestPathEnums.WRITE_UPDATE_IMAGE)
    public Result<Void> updateImage(@RequestBody@CheckMark(ArgumentEnum.CheckEnum.Image) MultipartFile image) {
        writeService.updateImage(RequestContextStore.get().getTokenIdByLong(),image);
        return Result.success();
    }

    @GetMapping(RequestPathEnums.WRITE_DELETE_OTP)
    public Result<String> deleteOtp() {
        return Result.success(writeService.deleteOtp(RequestContextStore.get().getTokenIdByLong()));
    }

    @DeleteMapping(RequestPathEnums.WRITE_DELETE)
    public Result<Void> delete(@RequestParam(ArgumentEnum.CheckEnum.Otp)String otp) {
        writeService.delete(RequestContextStore.get().getTokenIdByLong(),otp);
        return Result.success();
    }





}
