package seek.world.config.config.mq.suggestion.enums;

public class PackageEnum {
    public static final String Full_Package = "seek.world.config.config.mq.suggestion";
    public static final String Full_Package_Prefix = Full_Package+".";

    public static String appendByFullPackage(String other) {
        return Full_Package_Prefix + other;
    }
}
