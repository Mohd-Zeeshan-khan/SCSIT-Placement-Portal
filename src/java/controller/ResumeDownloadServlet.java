package controller;

import dao.StudentDAO;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/ResumeDownloadServlet")
public class ResumeDownloadServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        String email =
                (String) session.getAttribute("user");

        String fileName =
                StudentDAO.getResumeByEmail(email);

        String filePath =
                "C:\\resume_uploads\\" + fileName;

        File file = new File(filePath);

        if (!file.exists()) {

            response.getWriter()
                    .println("Resume Not Found");

            return;
        }

        response.setContentType("application/pdf");

        FileInputStream fis =
                new FileInputStream(file);

        OutputStream os =
                response.getOutputStream();

        byte[] buffer = new byte[4096];

        int bytesRead;

        while ((bytesRead = fis.read(buffer)) != -1) {

            os.write(buffer, 0, bytesRead);

        }

        fis.close();
        os.close();
    }
}