package seek.world.server.user.service;

import java.util.List;

public interface SeekService {
    public List<Long> seekName(long userId,String name);
}
