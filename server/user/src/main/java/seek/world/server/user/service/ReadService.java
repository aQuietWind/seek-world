package seek.world.server.user.service;

import seek.world.entity.entity.user.UserEntity;

import java.util.List;

public interface ReadService {
    public List<UserEntity> simple(List<Long> userIds);
    public UserEntity detail(Long userId);
    public UserEntity self(Long userId);
}
