package seek.world.server.user.enums;

import lombok.AllArgsConstructor;

@AllArgsConstructor
public class RequestPathEnums {
    public static final String REGISTER="/register";
    public static final String REGISTER_OTP ="/otp";
    public static final String REGISTER_REGISTER="/register";

    public static final String LOGIN="/login";
    public static final String LOGIN_PHONE ="/phone";
    public static final String LOGIN_PHONE_OTP ="/phone/otp";
    public static final String LOGIN_PASSWORD ="/otp";
    public static final String LOGIN_REFRESH ="/refresh";

    public static final String PASSWORD="/password";
    public static final String PASSWORD_UPDATE="/update";
    public static final String PASSWORD_UPDATE_OTP="/update/otp";
}
