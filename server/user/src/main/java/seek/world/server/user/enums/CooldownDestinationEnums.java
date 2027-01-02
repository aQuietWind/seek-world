package seek.world.server.user.enums;

public class CooldownDestinationEnums {
    private static final String REGISTER_BASIS_DESTINATION = ServerEnums.CONFIG_NAME+".cooldown.register.";

    private static final String LOGIN_BASIS_DESTINATION = ServerEnums.CONFIG_NAME+".cooldown.login.";
    public static final String LOGIN_PHONE = LOGIN_BASIS_DESTINATION +"phone";
    public static final String LOGIN_PASSWORD = LOGIN_BASIS_DESTINATION +"password";
    public static final String LOGIN_REFRESH = LOGIN_BASIS_DESTINATION +"refresh";

    private static final String PASSWORD_BASIS_DESTINATION = ServerEnums.CONFIG_NAME+".cooldown.password.";
    public static final String PASSWORD_UPDATE = PASSWORD_BASIS_DESTINATION +"update";

    private static final String READ_BASIS_DESTINATION = ServerEnums.CONFIG_NAME+".cooldown.password.";
    public static final String READ_SIMPLE = READ_BASIS_DESTINATION +"simple";
    public static final String READ_DETAIL = READ_BASIS_DESTINATION +"detail";
    public static final String READ_SELF = READ_BASIS_DESTINATION +"self";

    private static final String WRITE_BASIS_DESTINATION = ServerEnums.CONFIG_NAME+".cooldown.password.";
    public static final String WRITE_UPDATE = WRITE_BASIS_DESTINATION +"update";
    public static final String WRITE_UPDATE_IMAGE = WRITE_BASIS_DESTINATION +"image";
    public static final String WRITE_UPDATE_DELETE = WRITE_BASIS_DESTINATION +"delete";

    private static final String SEEK_BASIS_DESTINATION = ServerEnums.CONFIG_NAME+".cooldown.seek.";
    public static final String SEEK_NAME = SEEK_BASIS_DESTINATION +"name";
}
