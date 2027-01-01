package seek.world.server.user.login.enums;

public class CooldownDestinationEnum {
    private static final String LOGIN_BASIS_DESTINATION = ServerEnum.CONFIG_NAME+".cooldown.login.";
    public static final String LOGIN_PHONE = LOGIN_BASIS_DESTINATION +"phone";
    public static final String LOGIN_PASSWORD = LOGIN_BASIS_DESTINATION +"password";
    public static final String LOGIN_REFRESH = LOGIN_BASIS_DESTINATION +"refresh";

    private static final String PASSWORD_BASIS_DESTINATION = ServerEnum.CONFIG_NAME+".cooldown.password.";
    public static final String PASSWORD_UPDATE = PASSWORD_BASIS_DESTINATION +"update";
}
