package controller;

import dao.StudentDAO;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/VerifyOtpServlet")
public class VerifyOtpServlet
        extends HttpServlet {

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)

            throws ServletException,
                   IOException {

        String otp =
                request.getParameter("otp");

        HttpSession session =
                request.getSession();

        String email =
                (String) session.getAttribute(
                        "resetEmail");

        StudentDAO dao =
                new StudentDAO();

        boolean valid =
                dao.verifyOTP(email, otp);

        if (valid) {

    dao.clearOTP(email);

    response.sendRedirect(
            "resetPassword.jsp");

     } else {

            response.getWriter().println(
                    "Invalid OTP");
        }
    }
}