package seek.world.server.user.register.mapper;


import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface RegisterMapper {
    boolean register(long userId,String phoneNumber,String passwordHash);
}
