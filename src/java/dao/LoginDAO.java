package dao;

import db.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class LoginDAO {

    public static boolean checkLogin(String email, String password) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String query = "SELECT * FROM students WHERE email=? AND password=?";

            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, email);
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
    public static String getStudentName(String email) {
    String name = null;

    try {
        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(
            "SELECT name FROM students WHERE email=?"
        );

        ps.setString(1, email);

        ResultSet rs = ps.executeQuery();

        if(rs.next()){
            name = rs.getString("name");
        }

        con.close();

    } catch(Exception e){
        e.printStackTrace();
    }

    return name;
}
}