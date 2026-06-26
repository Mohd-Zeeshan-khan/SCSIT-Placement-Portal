package controller;

import dao.MockQuestionDAO;
import model.MockQuestion;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/SubmitMockTestServlet")
public class SubmitMockTestServlet extends HttpServlet {

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int score = 0;

        List<MockQuestion> wrongQuestions =
                new ArrayList<>();

        String[] ids =
                request.getParameterValues("questionId");

        if(ids != null){

            for(String id : ids){

                int questionId =
                        Integer.parseInt(id);

                MockQuestion question =
                        MockQuestionDAO.getQuestionById(questionId);

                String studentAnswer =
                        request.getParameter(
                                "answer" + questionId);

                if(studentAnswer != null &&
                        studentAnswer.equals(
                                question.getCorrectAnswer())){

                    score++;

                }else{

                    wrongQuestions.add(question);
                }
            }
        }

        request.setAttribute(
                "score",
                score);

        request.setAttribute(
                "total",
                ids.length);

        request.setAttribute(
                "wrongQuestions",
                wrongQuestions);

        request.getRequestDispatcher(
                "student/mockResult.jsp")
                .forward(request,response);
    }
}