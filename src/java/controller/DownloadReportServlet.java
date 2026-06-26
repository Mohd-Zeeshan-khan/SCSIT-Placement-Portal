package controller;

import com.lowagie.text.Document;
import com.lowagie.text.Paragraph;
import com.lowagie.text.Font;
import com.lowagie.text.FontFactory;
import com.lowagie.text.pdf.PdfWriter;

import dao.StudentDAO;

import java.io.OutputStream;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DownloadReportServlet")
public class DownloadReportServlet extends HttpServlet {

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response) {

        try {

            HttpSession session =
                    request.getSession();

            String email =
                    (String) session.getAttribute("user");

            if(email == null){

                response.sendRedirect("login.jsp");
                return;
            }

            String analysis =
                    StudentDAO.getAnalysisByEmail(email);

            response.setContentType(
                    "application/pdf");

            response.setHeader(
                    "Content-Disposition",
                    "attachment; filename=Resume_Report.pdf");

            OutputStream out =
                    response.getOutputStream();

            Document document =
                    new Document();

            PdfWriter.getInstance(
                    document,
                    out);

            document.open();

            Font titleFont =
                    FontFactory.getFont(
                            FontFactory.HELVETICA_BOLD,
                            18);

            Font normalFont =
                    FontFactory.getFont(
                            FontFactory.HELVETICA,
                            12);

            document.add(
                    new Paragraph(
                            "AI Resume Analysis Report",
                            titleFont));

            document.add(
                    new Paragraph(" "));

            document.add(
                    new Paragraph(
                            "Student Email: "
                                    + email,
                            normalFont));

            document.add(
                    new Paragraph(" "));

            document.add(
                    new Paragraph(
                            analysis,
                            normalFont));

            document.close();

        }

        catch(Exception e){

            e.printStackTrace();
        }
    }
}