package seek.world.server.user.login.service;

public interface LoginService {
    public void loginByPhone(String phone,String otp);
    public String loginByPhoneGetOtp(String phone);
    public void loginByPassword(String phone,String password);
    public void refresh();
}
