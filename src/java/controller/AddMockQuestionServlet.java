package controller;

import dao.MockQuestionDAO;
import model.MockQuestion;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddMockQuestionServlet")
public class AddMockQuestionServlet extends HttpServlet {

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        MockQuestion q =
                new MockQuestion();

        q.setCategory(
                request.getParameter("category"));

        q.setQuestion(
                request.getParameter("question"));

        q.setOption1(
                request.getParameter("option1"));

        q.setOption2(
                request.getParameter("option2"));

        q.setOption3(
                request.getParameter("option3"));

        q.setOption4(
                request.getParameter("option4"));

        q.setCorrectAnswer(
                request.getParameter("correctAnswer"));

        boolean status =
                MockQuestionDAO.addQuestion(q);

        if(status){

            response.sendRedirect(
                    "admin/addMockQuestion.jsp?success=1");

        }else{

            response.sendRedirect(
                    "admin/addMockQuestion.jsp?error=1");
        }
    }
}