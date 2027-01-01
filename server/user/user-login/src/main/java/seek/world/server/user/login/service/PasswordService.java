package seek.world.server.user.login.service;

public interface PasswordService {
    public String passwordUpdate(String newPassword,String otp);
    public String passwordUpdateGetOtp();
}
