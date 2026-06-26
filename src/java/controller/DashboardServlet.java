package controller;

import dao.DashboardDAO;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DashboardServlet")
public class DashboardServlet extends HttpServlet {

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        DashboardDAO dao =
                new DashboardDAO();

        int totalStudents =
                dao.getTotalStudents();

        int totalNotices =
                dao.getTotalNotices();

        int totalResumes =
                dao.getTotalResumes();

        request.setAttribute(
                "totalStudents",
                totalStudents);

        request.setAttribute(
                "totalNotices",
                totalNotices);

        request.setAttribute(
                "totalResumes",
                totalResumes);

        request.getRequestDispatcher(
        "/student/dashboard.jsp")
        .forward(request, response);
        System.out.println("Students = " + totalStudents);
System.out.println("Notices = " + totalNotices);
System.out.println("Resumes = " + totalResumes);
    }
}