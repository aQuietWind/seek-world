package seek.world.server.user.register.mapper;


import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import seek.world.enums.enums.mapper.param.MapperParamEnums;

@Mapper
public interface RegisterMapper {
    boolean register(@Param(MapperParamEnums.USER_ID)long userId
            ,@Param(MapperParamEnums.PHONE_NUMBER) String phoneNumber
            ,@Param(MapperParamEnums.PASSWORD_HASH) String passwordHash);
}
