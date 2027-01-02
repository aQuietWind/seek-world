package seek.world.server.user.service;

import org.springframework.web.multipart.MultipartFile;
import seek.world.entity.entity.user.UserEntity;

public interface WriteService {
    public void update(long userId,UserEntity user);
    public void updateImage(long userId,MultipartFile image);
    public void delete(long userId,String otp);
    public String deleteOtp(long userId);
}
