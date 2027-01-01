package seek.world.server.user.login.service;

public interface PasswordService {
    public void passwordUpdate(long userId,String newPassword,String otp);
    public String passwordUpdateGetOtp(long userId);
}
