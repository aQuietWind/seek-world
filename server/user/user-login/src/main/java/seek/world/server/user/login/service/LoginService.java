package seek.world.server.user.login.service;

import jakarta.servlet.http.HttpServletResponse;

public interface LoginService {
    public void loginByPhone(String phone, String otp, HttpServletResponse response);
    public String loginByPhoneGetOtp(String phone);
    public void loginByPassword(String phone,String password, HttpServletResponse response);
    public void refresh(long userId,HttpServletResponse response);
}
