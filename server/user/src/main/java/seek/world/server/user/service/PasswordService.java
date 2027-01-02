package seek.world.server.user.service;

public interface PasswordService {
    public void passwordUpdate(long userId,String newPassword,String otp);
    public String passwordUpdateGetOtp(long userId);
}
