package controller;

import dao.StudentDAO;
import java.io.File;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

@MultipartConfig
@WebServlet("/UploadResumeServlet")
public class UploadResumeServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        String email = (String) session.getAttribute("user");

        Part filePart = request.getPart("resume");

        String fileName = filePart.getSubmittedFileName();

        if (fileName == null || fileName.trim().isEmpty()) {
            response.getWriter().println("Please select a file.");
            return;
        }

        String uploadPath = "C:\\resume_uploads";

        File uploadDir = new File(uploadPath);

        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        filePart.write(uploadPath + File.separator + fileName);

        boolean status = StudentDAO.updateResume(email, fileName);

        if (status) {
            response.sendRedirect("student/profile.jsp");
        } else {
            response.getWriter().println("Upload Failed");
        }
    }
}