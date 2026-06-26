package controller;

import dao.StudentDAO;
import util.EmailUtil;

import java.io.IOException;
import java.util.Random;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ForgotPasswordServlet")
public class ForgotPasswordServlet
        extends HttpServlet {

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)

            throws ServletException,
                   IOException {

        String email =
                request.getParameter(
                        "email");

        StudentDAO dao =
                new StudentDAO();

        if (!dao.emailExists(email)) {

            response.getWriter().println(
                    "Email not found");

            return;
        }

        String otp =
                String.valueOf(
                        100000 +
                        new Random()
                                .nextInt(900000));

        dao.saveOTP(email, otp , 5);

        boolean sent =
                EmailUtil.sendOTP(
                        email,
                        otp);

        if (sent) {

            HttpSession session =
                    request.getSession();

            session.setAttribute(
                    "resetEmail",
                    email);

            response.sendRedirect(
                    "verifyOtp.jsp");

        } else {

            response.getWriter().println(
                    "OTP Send Failed");
        }
    }
}