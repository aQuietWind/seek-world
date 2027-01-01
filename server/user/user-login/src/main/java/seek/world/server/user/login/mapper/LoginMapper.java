package seek.world.server.user.login.mapper;

import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface LoginMapper {
    Long loginByPhone(String phone);
    Long loginByPassword(String phone, String password);
}
