package seek.world.server.user.login.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import seek.world.enums.enums.mapper.param.MapperParamEnums;

@Mapper
public interface PasswordMapper {
    String getPhone(@Param(MapperParamEnums.USER_ID) long userId);
    String updatePassword(@Param(MapperParamEnums.USER_ID) long userId,@Param(MapperParamEnums.PASSWORD_HASH) String newPasswordHash);
}
