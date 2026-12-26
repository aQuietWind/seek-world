package seek.world.server.user.register.mapper;


import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import seek.world.server.user.register.enums.MapperParamEnum;

@Mapper
public interface RegisterMapper {
    boolean register(@Param(MapperParamEnum.USER_ID)long userId
            ,@Param(MapperParamEnum.PHONE_NUMBER) String phoneNumber
            ,@Param(MapperParamEnum.PASSWORD_HASH) String passwordHash);
}
