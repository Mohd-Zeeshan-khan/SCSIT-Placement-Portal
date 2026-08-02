package listener;

import util.AppConfig;
import java.io.InputStream;
import java.util.Properties;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

@WebListener
public class AppConfigListener implements ServletContextListener {
    
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        Properties props = new Properties();
        // Read from WEB-INF folder
        try (InputStream input = sce.getServletContext().getResourceAsStream("/WEB-INF/config.properties")) {
            if (input != null) {
                props.load(input);
                AppConfig.setProperties(props);
                System.out.println("SCSIT Portal: config.properties loaded successfully.");
            } else {
                System.out.println("SCSIT Portal Error: Unable to find config.properties in WEB-INF.");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // Required method for interface, leave empty
    }
}