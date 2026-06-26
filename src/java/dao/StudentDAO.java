package dao;

import java.sql.ResultSet;
import db.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import model.Student;

public class StudentDAO {

    public static boolean registerStudent(Student s) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

           String query = "INSERT INTO students(name,email,password,course,phone,skills,linkedin,github) VALUES(?,?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, s.getName());
            ps.setString(2, s.getEmail());
            ps.setString(3, s.getPassword());
            ps.setString(4, s.getCourse());
            ps.setString(5, s.getPhone());
            ps.setString(6, s.getSkills());
            ps.setString(7, s.getLinkedin());
            ps.setString(8, s.getGithub());

            int row = ps.executeUpdate();

            if(row > 0) {
                status = true;
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return status;
    }
    public static Student getStudentByEmail(String email) {

    Student s = null;

    try {

        Connection con = DBConnection.getConnection();

        String query = "SELECT * FROM students WHERE email=?";

        PreparedStatement ps = con.prepareStatement(query);

        ps.setString(1, email);

        ResultSet rs = ps.executeQuery();

        if(rs.next()) {

            s = new Student();

            s.setName(rs.getString("name"));
            s.setEmail(rs.getString("email"));
            s.setCourse(rs.getString("course"));
            s.setPhone(rs.getString("phone"));
            s.setSkills(rs.getString("skills"));
            s.setLinkedin(rs.getString("linkedin"));
            s.setGithub(rs.getString("github"));
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return s;
}
    public static int getStudentCount() {

    int count = 0;

    try {

        Connection con = DBConnection.getConnection();

        String query = "SELECT COUNT(*) FROM students";

        PreparedStatement ps = con.prepareStatement(query);

        ResultSet rs = ps.executeQuery();

        if(rs.next()) {
            count = rs.getInt(1);
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return count;
}
   public static boolean updateResume(String email, String resume) {

    try {

        Connection con = DBConnection.getConnection();

        String query = "UPDATE students SET resume=? WHERE email=?";

        PreparedStatement ps = con.prepareStatement(query);

        ps.setString(1, resume);
        ps.setString(2, email);

        int row = ps.executeUpdate();

        return row > 0;

    } catch (Exception e) {

        e.printStackTrace();
        return false;
    }
}
   public static String getResumeByEmail(String email) {

    String resume = null;

    try {

        Connection con = DBConnection.getConnection();

        String query =
                "SELECT resume FROM students WHERE email=?";

        PreparedStatement ps =
                con.prepareStatement(query);

        ps.setString(1, email);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {

            resume = rs.getString("resume");

        }

    } catch (Exception e) {

        e.printStackTrace();

    }

    return resume;
}
   public static boolean updateProfile(
        String email,
        String name,
        String course,
        String phone,
        String skills,
        String linkedin,
        String github) {

    try {

        Connection con = DBConnection.getConnection();

        String query =
                "UPDATE students SET "
                + "name=?, "
                + "course=?, "
                + "phone=?, "
                + "skills=?, "
                + "linkedin=?, "
                + "github=? "
                + "WHERE email=?";

        PreparedStatement ps =
                con.prepareStatement(query);

        ps.setString(1, name);
        ps.setString(2, course);
        ps.setString(3, phone);
        ps.setString(4, skills);
        ps.setString(5, linkedin);
        ps.setString(6, github);
        ps.setString(7, email);

        int row = ps.executeUpdate();

        return row > 0;

    } catch (Exception e) {

        e.printStackTrace();
        return false;
    }
}
   public boolean emailExists(String email) {

    boolean exists = false;

    try {

        Connection con = DBConnection.getConnection();

        String sql =
                "SELECT * FROM students WHERE email=?";

        PreparedStatement ps =
                con.prepareStatement(sql);

        ps.setString(1, email);

        ResultSet rs = ps.executeQuery();

        exists = rs.next();

    } catch (Exception e) {
        e.printStackTrace();
    }

    return exists;
}
   
  public boolean saveOTP(String email,
                       String otp,
                       int minutes) {

    boolean status = false;

    try {

        Connection con =
                DBConnection.getConnection();

        String sql =
            "UPDATE students "
          + "SET otp=?, "
          + "otp_expiry = DATE_ADD(NOW(), "
          + "INTERVAL ? MINUTE) "
          + "WHERE email=?";

        PreparedStatement ps =
                con.prepareStatement(sql);

        ps.setString(1, otp);
        ps.setInt(2, minutes);
        ps.setString(3, email);

        status =
                ps.executeUpdate() > 0;

    } catch (Exception e) {
        e.printStackTrace();
    }

    return status;
}
   
  public boolean verifyOTP(String email,
                         String otp) {

    boolean valid = false;

    try {

        Connection con =
                DBConnection.getConnection();

        String sql =
            "SELECT * FROM students "
          + "WHERE email=? "
          + "AND otp=? "
          + "AND otp_expiry > NOW()";

        PreparedStatement ps =
                con.prepareStatement(sql);

        ps.setString(1, email);
        ps.setString(2, otp);

        ResultSet rs =
                ps.executeQuery();

        valid = rs.next();

    } catch (Exception e) {
        e.printStackTrace();
    }

    return valid;
}
  
  public void clearOTP(String email) {

    try {

        Connection con =
                DBConnection.getConnection();

        String sql =
            "UPDATE students "
          + "SET otp=NULL, "
          + "otp_expiry=NULL "
          + "WHERE email=?";

        PreparedStatement ps =
                con.prepareStatement(sql);

        ps.setString(1, email);

        ps.executeUpdate();

    } catch (Exception e) {
        e.printStackTrace();
    }
}
  
  public boolean updatePassword(String email,
                              String password) {

    boolean status = false;

    try {

        Connection con =
                DBConnection.getConnection();

        String sql =
            "UPDATE students "
          + "SET password=? "
          + "WHERE email=?";

        PreparedStatement ps =
                con.prepareStatement(sql);

        ps.setString(1, password);
        ps.setString(2, email);

        status = ps.executeUpdate() > 0;

    } catch (Exception e) {
        e.printStackTrace();
    }

    return status;
}
  public static boolean saveResumeAnalysis(
        String email,
        String score,
        String analysis) {

    try {

        Connection con =
                DBConnection.getConnection();

        String query =
                "INSERT INTO resume_analysis(email, ats_score, analysis) VALUES(?,?,?)";

        PreparedStatement ps =
                con.prepareStatement(query);

        ps.setString(1, email);
        ps.setString(2, score);
        ps.setString(3, analysis);

        int i = ps.executeUpdate();

        return i > 0;

    } catch(Exception e) {

        e.printStackTrace();
    }

    return false;
}
  public static String getAnalysisByEmail(String email){

    String analysis = "";

    try{

        Connection con =
                DBConnection.getConnection();

        String query =
                "SELECT analysis "
                + "FROM resume_analysis "
                + "WHERE email=? "
                + "ORDER BY id DESC "
                + "LIMIT 1";

        PreparedStatement ps =
                con.prepareStatement(query);

        ps.setString(1,email);

        ResultSet rs =
                ps.executeQuery();

        if(rs.next()){

            analysis =
                    rs.getString("analysis");
        }

    }catch(Exception e){

        e.printStackTrace();
    }

    return analysis;
}
  public static int getTotalStudents(){

    int count = 0;

    try{

        Connection con =
                DBConnection.getConnection();

        String query =
                "SELECT COUNT(*) FROM students";

        PreparedStatement ps =
                con.prepareStatement(query);

        ResultSet rs =
                ps.executeQuery();

        if(rs.next()){

            count = rs.getInt(1);
        }

    }catch(Exception e){

        e.printStackTrace();
    }

    return count;
}
  public static int getTotalResumes(){

    int count = 0;

    try{

        Connection con =
                DBConnection.getConnection();

        String query =
                "SELECT COUNT(*) FROM students "
                + "WHERE resume IS NOT NULL";

        PreparedStatement ps =
                con.prepareStatement(query);

        ResultSet rs =
                ps.executeQuery();

        if(rs.next()){

            count = rs.getInt(1);
        }

    }catch(Exception e){

        e.printStackTrace();
    }

    return count;
}
  public static int getTotalAnalyses(){

    int count = 0;

    try{

        Connection con =
                DBConnection.getConnection();

        String query =
                "SELECT COUNT(*) "
                + "FROM resume_analysis";

        PreparedStatement ps =
                con.prepareStatement(query);

        ResultSet rs =
                ps.executeQuery();

        if(rs.next()){

            count = rs.getInt(1);
        }

    }catch(Exception e){

        e.printStackTrace();
    }

    return count;
}
}