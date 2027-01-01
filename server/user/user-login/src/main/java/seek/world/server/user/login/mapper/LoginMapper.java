package seek.world.server.user.login.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import seek.world.enums.enums.mapper.param.MapperParamEnums;

@Mapper
public interface LoginMapper {
    Long loginByPhone(@Param(MapperParamEnums.PHONE_NUMBER) String phone);
    String getPassword(@Param(MapperParamEnums.PHONE_NUMBER) String phone);
}
