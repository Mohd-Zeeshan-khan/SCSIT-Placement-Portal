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
    public static int getTotalStudents() {
    int count = 0;

    try {
        Connection con = DBConnection.getConnection();

        String query =
                "SELECT COUNT(*) FROM students";

        PreparedStatement ps =
                con.prepareStatement(query);

        ResultSet rs =
                ps.executeQuery();

        if(rs.next()) {
            count = rs.getInt(1);
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return count;
}
    public static int getTotalResumeAnalysis() {

    int count = 0;

    try {

        Connection con =
                DBConnection.getConnection();

        String query =
                "SELECT COUNT(*) FROM resume_analysis";

        PreparedStatement ps =
                con.prepareStatement(query);

        ResultSet rs =
                ps.executeQuery();

        if(rs.next()) {

            count = rs.getInt(1);

        }

    } catch(Exception e) {

        e.printStackTrace();

    }

    return count;
}
    public static int getTotalNotices() {

    int count = 0;

    try {

        Connection con =
                DBConnection.getConnection();

        String query =
                "SELECT COUNT(*) FROM notices";

        PreparedStatement ps =
                con.prepareStatement(query);

        ResultSet rs =
                ps.executeQuery();

        if(rs.next()) {

            count = rs.getInt(1);

        }

    } catch(Exception e) {

        e.printStackTrace();

    }

    return count;
}

    public static double getAverageATSScore() {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }
}