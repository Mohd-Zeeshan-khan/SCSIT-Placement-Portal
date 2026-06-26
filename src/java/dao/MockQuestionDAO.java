package dao;

import db.DBConnection;
import model.MockQuestion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class MockQuestionDAO {

    // Add Question
    public static boolean addQuestion(MockQuestion q) {

        boolean status = false;

        try {

            Connection con =
                    DBConnection.getConnection();

            String sql =
                    "INSERT INTO mock_questions(category,question,option1,option2,option3,option4,correct_answer) VALUES(?,?,?,?,?,?,?)";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, q.getCategory());
            ps.setString(2, q.getQuestion());
            ps.setString(3, q.getOption1());
            ps.setString(4, q.getOption2());
            ps.setString(5, q.getOption3());
            ps.setString(6, q.getOption4());
            ps.setString(7, q.getCorrectAnswer());

            int row =
                    ps.executeUpdate();

            if(row > 0){

                status = true;
            }

        }
        catch(Exception e){

            e.printStackTrace();
        }

        return status;
    }

    // Get Questions By Category
    public static List<MockQuestion> getQuestionsByCategory(String category){

        List<MockQuestion> list =
                new ArrayList<>();

        try{

            Connection con =
                    DBConnection.getConnection();

            String sql =
            "SELECT * FROM mock_questions WHERE category=? ORDER BY RAND() LIMIT 10";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, category);

            ResultSet rs =
                    ps.executeQuery();

            while(rs.next()){

                MockQuestion q =
                        new MockQuestion();

                q.setId(
                        rs.getInt("id"));

                q.setCategory(
                        rs.getString("category"));

                q.setQuestion(
                        rs.getString("question"));

                q.setOption1(
                        rs.getString("option1"));

                q.setOption2(
                        rs.getString("option2"));

                q.setOption3(
                        rs.getString("option3"));

                q.setOption4(
                        rs.getString("option4"));

                q.setCorrectAnswer(
                        rs.getString("correct_answer"));

                list.add(q);
            }

        }
        catch(Exception e){

            e.printStackTrace();
        }

        return list;
    }

    // Get Question By ID
    public static MockQuestion getQuestionById(int id){

        MockQuestion q =
                new MockQuestion();

        try{

            Connection con =
                    DBConnection.getConnection();

            String sql =
                    "SELECT * FROM mock_questions WHERE id=?";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setInt(1, id);

            ResultSet rs =
                    ps.executeQuery();

            if(rs.next()){

                q.setId(
                        rs.getInt("id"));

                q.setCategory(
                        rs.getString("category"));

                q.setQuestion(
                        rs.getString("question"));

                q.setOption1(
                        rs.getString("option1"));

                q.setOption2(
                        rs.getString("option2"));

                q.setOption3(
                        rs.getString("option3"));

                q.setOption4(
                        rs.getString("option4"));

                q.setCorrectAnswer(
                        rs.getString("correct_answer"));
            }

        }
        catch(Exception e){

            e.printStackTrace();
        }

        return q;
    }

}