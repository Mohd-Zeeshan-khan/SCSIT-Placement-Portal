package controller;

import dao.StudentDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        String email =
                (String) session.getAttribute("user");

        String name =
                request.getParameter("name");

        String course =
                request.getParameter("course");

        String phone =
                request.getParameter("phone");

        String skills =
                request.getParameter("skills");

        String linkedin =
                request.getParameter("linkedin");

        String github =
                request.getParameter("github");
        
        boolean status =
        StudentDAO.updateProfile(
                email,
                name,
                course,
                phone,
                skills,
                linkedin,
                github);

    if (status) {

          response.sendRedirect(
            "student/profile.jsp");

}   else {

          response.getWriter()
            .println("Profile Update Failed");

}

    }
}