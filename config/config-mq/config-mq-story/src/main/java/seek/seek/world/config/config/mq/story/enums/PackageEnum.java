package seek.seek.world.config.config.mq.story.enums;

public class PackageEnum {
    public static final String Full_Package = "seek.world.config.config.mq.story";
    public static final String Full_Package_Prefix = Full_Package+".";

    public static String appendByFullPackage(String other) {
        return Full_Package_Prefix + other;
    }
}
