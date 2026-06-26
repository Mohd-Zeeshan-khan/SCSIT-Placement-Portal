package controller;

import dao.StudentDAO;
import service.ResumePdfService;
import service.GeminiService;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ResumeAnalysisServlet")
public class ResumeAnalysisServlet extends HttpServlet {

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            HttpSession session =
                    request.getSession();

            String email =
        (String) session.getAttribute("user");

            if(email == null){

                response.sendRedirect(
                        "login.jsp");

                return;
            }

            String resumeFileName =
        StudentDAO.getResumeByEmail(email);
            
            if(resumeFileName == null
                    || resumeFileName.isEmpty()){

                request.setAttribute(
                        "analysis",
                        "No resume uploaded.");

                request.getRequestDispatcher(
                        "student/resumeAnalysis.jsp")
                        .forward(request,response);

                return;
            }

            String pdfPath =
                    "C:/resume_uploads/"
                    + resumeFileName;

            ResumePdfService pdfService =
                    new ResumePdfService();

            String resumeText =
                    pdfService.extractText(pdfPath);

            GeminiService gemini =
                    new GeminiService();

            String analysis =
                    gemini.analyzeResume(
                            resumeText);
            if(!analysis.contains("\"error\"")){

            StudentDAO.saveResumeAnalysis(
            email,
            "N/A",
            analysis
    );
}
           

            request.setAttribute(
                    "analysis",
                    analysis);

            request.getRequestDispatcher(
                    "student/resumeAnalysis.jsp")
                    .forward(request,response);
            

        }

        catch(Exception e){

            e.printStackTrace();

            request.setAttribute(
                    "analysis",
                    "Error: "
                    + e.getMessage());

            request.getRequestDispatcher(
                    "student/resumeAnalysis.jsp")
                    .forward(request,response);
        }
    }
}