package dao;

import com.mysql.jdbc.ResultSet;
import db.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.ArrayList;
import java.util.List;
import model.Notice;

public class NoticeDAO {

    public static boolean addNotice(Notice notice) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();
            String query =
                 "INSERT INTO notices(title, description, google_form_link) VALUES(?, ?, ?)";

            PreparedStatement ps =
                con.prepareStatement(query);

           ps.setString(1, notice.getTitle());
           ps.setString(2, notice.getDescription());
           ps.setString(3, notice.getGoogleFormLink());

            int row = ps.executeUpdate();

            if(row > 0){
                status = true;
            }

        } catch(Exception e){
            e.printStackTrace();
        }

        return status;
    }
    public static List<Notice> getAllNotices() {

    List<Notice> list = new ArrayList<>();

    try {

        Connection con = DBConnection.getConnection();

        String query =
            "SELECT * FROM notices ORDER BY id DESC";

        PreparedStatement ps =
            con.prepareStatement(query);

        ResultSet rs = (ResultSet) ps.executeQuery();

        while(rs.next()) {

            Notice notice = new Notice();

            notice.setId(rs.getInt("id"));
            notice.setTitle(rs.getString("title"));
            notice.setDescription(
                rs.getString("description"));
            notice.setGoogleFormLink(
                rs.getString("google_form_link"));

            list.add(notice);
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return list;
}
    public static boolean deleteNotice(int id) {

    boolean status = false;

    try {

        Connection con = DBConnection.getConnection();

        String query = "DELETE FROM notices WHERE id=?";

        PreparedStatement ps =
                con.prepareStatement(query);

        ps.setInt(1, id);

        int row = ps.executeUpdate();

        if(row > 0){
            status = true;
        }

    } catch(Exception e){
        e.printStackTrace();
    }

    return status;
}
    public static int getNoticeCount() {

    int count = 0;

    try {

        Connection con = DBConnection.getConnection();

        String query = "SELECT COUNT(*) FROM notices";

        PreparedStatement ps = con.prepareStatement(query);

        ResultSet rs = (ResultSet) ps.executeQuery();

        if(rs.next()) {
            count = rs.getInt(1);
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return count;
}
}