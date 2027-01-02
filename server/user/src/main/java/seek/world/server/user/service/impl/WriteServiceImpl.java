package seek.world.server.user.service.impl;

import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import seek.starter.starter.db.redis.aop.help.starter.core.CooldownMark;
import seek.starter.starter.db.redis.aop.help.starter.core.IdMark;
import seek.world.entity.entity.user.UserEntity;
import seek.world.server.user.enums.CooldownDestinationEnums;
import seek.world.server.user.service.WriteService;

@Service
public class WriteServiceImpl implements WriteService {

    @Override
    @CooldownMark(propertiesDestination = CooldownDestinationEnums.WRITE_UPDATE)
    public void update(@IdMark long userId, UserEntity user) {

    }

    @Override
    @CooldownMark(propertiesDestination = CooldownDestinationEnums.WRITE_UPDATE_IMAGE)
    public void updateImage(@IdMark long userId, MultipartFile image) {

    }

    @Override
    @CooldownMark(propertiesDestination = CooldownDestinationEnums.WRITE_UPDATE_DELETE)
    public void delete(@IdMark long userId, String otp) {

    }

    @Override
    public String deleteOtp(long userId) {
        return "";
    }
}
