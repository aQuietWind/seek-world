package seek.world.server.user.service.impl;

import org.springframework.stereotype.Service;
import seek.starter.starter.db.redis.aop.help.starter.core.CooldownMark;
import seek.starter.starter.db.redis.aop.help.starter.core.IdMark;
import seek.world.server.user.enums.CooldownDestinationEnums;
import seek.world.server.user.service.SeekService;

import java.util.List;

@Service
public class SeekServiceImpl implements SeekService {


    @Override
    @CooldownMark(propertiesDestination = CooldownDestinationEnums.SEEK_NAME)
    public List<Long> seekName(@IdMark long userId, String name) {
        return List.of();
    }
}
