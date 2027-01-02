package seek.world.server.user.enums;

public class CooldownDestinationEnums {
    private static final String REGISTER_BASIS_DESTINATION = ServerEnums.CONFIG_NAME+".cooldown.register.";
    public static final String REGISTER_REGISTER = REGISTER_BASIS_DESTINATION +"register";


    private static final String LOGIN_BASIS_DESTINATION = ServerEnums.CONFIG_NAME+".cooldown.login.";
    public static final String LOGIN_PHONE = LOGIN_BASIS_DESTINATION +"phone";
    public static final String LOGIN_PASSWORD = LOGIN_BASIS_DESTINATION +"password";
    public static final String LOGIN_REFRESH = LOGIN_BASIS_DESTINATION +"refresh";

    private static final String PASSWORD_BASIS_DESTINATION = ServerEnums.CONFIG_NAME+".cooldown.password.";
    public static final String PASSWORD_UPDATE = PASSWORD_BASIS_DESTINATION +"update";
}
