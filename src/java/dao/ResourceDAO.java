package dao;

import db.DBConnection;
import model.Resource;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class ResourceDAO {

    public static boolean addResource(
            String title,
            String category,
            String link) {

        boolean status = false;

        try {

            Connection con =
                    DBConnection.getConnection();

            String query =
                    "INSERT INTO resources(title,category,resource_link) VALUES(?,?,?)";

            PreparedStatement ps =
                    con.prepareStatement(query);

            ps.setString(1, title);
            ps.setString(2, category);
            ps.setString(3, link);

            int row = ps.executeUpdate();

            if(row > 0){
                status = true;
            }

        } catch(Exception e){
            e.printStackTrace();
        }

        return status;
    }

    public static List<Resource> getAllResources() {

        List<Resource> list =
                new ArrayList<>();

        try {

            Connection con =
                    DBConnection.getConnection();

            String query =
                    "SELECT * FROM resources ORDER BY category";

            PreparedStatement ps =
                    con.prepareStatement(query);

            ResultSet rs =
                    ps.executeQuery();

            while(rs.next()) {

                Resource r =
                        new Resource();

                r.setId(
                        rs.getInt("id"));

                r.setTitle(
                        rs.getString("title"));

                r.setCategory(
                        rs.getString("category"));

                r.setResourceLink(
                        rs.getString("resource_link"));

                list.add(r);
            }

        } catch(Exception e){
            e.printStackTrace();
        }

        return list;
    }

    public static boolean deleteResource(
            int id) {

        boolean status = false;

        try {

            Connection con =
                    DBConnection.getConnection();

            String query =
                    "DELETE FROM resources WHERE id=?";

            PreparedStatement ps =
                    con.prepareStatement(query);

            ps.setInt(1, id);

            int row =
                    ps.executeUpdate();

            if(row > 0){
                status = true;
            }

        } catch(Exception e){
            e.printStackTrace();
        }

        return status;
    }

}