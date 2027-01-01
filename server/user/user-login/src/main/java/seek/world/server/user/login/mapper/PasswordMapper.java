package seek.world.server.user.login.mapper;

import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface PasswordMapper {
    String getPhone(long userId);
    boolean updatePassword(long userId,String newPasswordHash);
}
