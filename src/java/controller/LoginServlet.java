package controller;

import dao.LoginDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/LoginServlet")

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        boolean status = LoginDAO.checkLogin(email, password);

        if(status) {

            HttpSession session = request.getSession();

            session.setAttribute("user", email);

            response.sendRedirect("student/dashboard.jsp");

        } else {

            response.getWriter().println("Invalid Email or Password");

        }
    }
}