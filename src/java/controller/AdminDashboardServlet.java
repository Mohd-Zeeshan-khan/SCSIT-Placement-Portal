package controller;

import dao.AdminDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AdminDashboardServlet")
public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect(
                request.getContextPath() + "/admin/adminLogin.jsp");
            return;
        }

        try {
            int totalStudents = AdminDAO.getTotalStudents();
            int totalResumes  = AdminDAO.getTotalResumeAnalysis();
            int totalNotices  = AdminDAO.getTotalNotices();

            request.setAttribute("totalStudents", totalStudents);
            request.setAttribute("totalResumes",  totalResumes);
            request.setAttribute("totalNotices",  totalNotices);

            request.getRequestDispatcher("/admin/adminDashboard.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}