package seek.world.server.user.service.impl;

import org.springframework.stereotype.Service;
import seek.starter.starter.db.redis.aop.help.starter.core.CooldownMark;
import seek.starter.starter.db.redis.aop.help.starter.core.IdMark;
import seek.world.entity.entity.user.UserEntity;
import seek.world.server.user.enums.CooldownDestinationEnums;
import seek.world.server.user.service.ReadService;

import java.util.List;

@Service
public class ReadServiceImpl implements ReadService {

    @Override
    @CooldownMark(propertiesDestination = CooldownDestinationEnums.READ_SIMPLE)
    public List<UserEntity> simple(@IdMark long selfId, List<Long> userIds) {
        return List.of();
    }

    @Override
    @CooldownMark(propertiesDestination = CooldownDestinationEnums.READ_DETAIL)
    public UserEntity detail(@IdMark long selfId, Long userId) {
        return null;
    }

    @Override
    @CooldownMark(propertiesDestination = CooldownDestinationEnums.READ_SELF)
    public UserEntity self(@IdMark long selfId) {
        return null;
    }
}
