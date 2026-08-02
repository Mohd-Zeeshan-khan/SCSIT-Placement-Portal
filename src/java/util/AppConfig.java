package util;

import java.util.Properties;

public class AppConfig {
    private static Properties properties = new Properties();

    public static void setProperties(Properties props) {
        properties = props;
    }

    public static String getProperty(String key) {
        return properties.getProperty(key);
    }
}