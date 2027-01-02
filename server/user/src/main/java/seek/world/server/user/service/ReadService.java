package seek.world.server.user.service;

import seek.world.entity.entity.user.UserEntity;

import java.util.List;

public interface ReadService {
    public List<UserEntity> simple(long selfId,List<Long> userIds);
    public UserEntity detail(long selfId,Long userId);
    public UserEntity self(long selfId);
}
