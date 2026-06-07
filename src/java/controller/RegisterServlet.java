package controller;

import dao.StudentDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Student;

@WebServlet("/RegisterServlet")

public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

       String name = request.getParameter("name");
       String email = request.getParameter("email");
       String password = request.getParameter("password");
       String course = request.getParameter("course");

       String phone = request.getParameter("phone");
       String skills = request.getParameter("skills");
       String linkedin = request.getParameter("linkedin");
       String github = request.getParameter("github");

        Student s = new Student();

        s.setName(name);
        s.setEmail(email);
        s.setPassword(password);
        s.setCourse(course);

        s.setPhone(phone);
        s.setSkills(skills);
        s.setLinkedin(linkedin);
        s.setGithub(github);

        boolean status = StudentDAO.registerStudent(s);

        if(status) {

            response.sendRedirect("login.jsp");

        } else {

            response.getWriter().println("Registration Failed");

        }
    }
}