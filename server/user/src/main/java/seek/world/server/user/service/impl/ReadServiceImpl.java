package seek.world.server.user.service.impl;

import org.springframework.stereotype.Service;
import seek.world.entity.entity.user.UserEntity;
import seek.world.server.user.service.ReadService;

import java.util.List;

@Service
public class ReadServiceImpl implements ReadService {
    @Override
    public List<UserEntity> simple(List<Long> userIds) {
        return List.of();
    }

    @Override
    public UserEntity detail(Long userId) {
        return List.of();
    }

    @Override
    public UserEntity self(Long userId) {
        return List.of();
    }
}
