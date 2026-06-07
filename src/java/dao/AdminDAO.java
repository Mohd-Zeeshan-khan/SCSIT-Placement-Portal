package dao;

import db.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class AdminDAO {

    public static boolean validateAdmin(String username, String password) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String query =
                "SELECT * FROM admin WHERE username=? AND password=?";

            PreparedStatement ps =
                con.prepareStatement(query);

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                status = true;
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}