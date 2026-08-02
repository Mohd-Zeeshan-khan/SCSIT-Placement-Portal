package db;

import util.AppConfig;
import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {

        Connection con = null;

        try {

            Class.forName("com.mysql.jdbc.Driver");

            // Fetching credentials dynamically from config.properties
            String url = AppConfig.getProperty("db.url");
            String user = AppConfig.getProperty("db.username");
            String password = AppConfig.getProperty("db.password");

            con = DriverManager.getConnection(url, user, password);

            System.out.println("Database Connected");

        } catch(Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}