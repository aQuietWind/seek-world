package seek.world.server.user.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import seek.world.enums.enums.mapper.param.MapperParamEnums;

@Mapper
public interface CredentialsMapper {
    Long loginByPhone(@Param(MapperParamEnums.PHONE_NUMBER) String phone);
    String getPassword(@Param(MapperParamEnums.PHONE_NUMBER) String phone);
    String getPhone(@Param(MapperParamEnums.USER_ID) long userId);
    String updatePassword(@Param(MapperParamEnums.USER_ID) long userId,@Param(MapperParamEnums.PASSWORD_HASH) String newPasswordHash);
    boolean register(@Param(MapperParamEnums.USER_ID)long userId
            ,@Param(MapperParamEnums.PHONE_NUMBER) String phoneNumber
            ,@Param(MapperParamEnums.PASSWORD_HASH) String passwordHash);
}
