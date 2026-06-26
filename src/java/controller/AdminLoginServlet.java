package controller;

import dao.AdminDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        boolean status = AdminDAO.validateAdmin(username, password);

        if (status) {
            HttpSession session = request.getSession();
            session.setAttribute("admin", username);
            // Redirect to AdminDashboardServlet so counts are always fetched fresh
            response.sendRedirect(
                request.getContextPath() + "/AdminDashboardServlet");
        } else {
            request.setAttribute("error", "Invalid username or password.");
            request.getRequestDispatcher("/admin/adminLogin.jsp")
                   .forward(request, response);
        }
    }
}