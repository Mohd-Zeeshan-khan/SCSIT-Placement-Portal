package controller;

import dao.MockQuestionDAO;
import model.MockQuestion;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/StartMockTestServlet")
public class StartMockTestServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String category =
                request.getParameter("category");

        List<MockQuestion> questions =
                MockQuestionDAO.getQuestionsByCategory(category);

        request.setAttribute(
                "questions",
                questions);

        request.setAttribute(
                "category",
                category);

        request.getRequestDispatcher(
                "student/mockTest.jsp")
                .forward(request, response);

    }

}