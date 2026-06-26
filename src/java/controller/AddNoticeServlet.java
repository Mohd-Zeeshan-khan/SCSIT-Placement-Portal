package controller;

import dao.NoticeDAO;
import model.Notice;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddNoticeServlet")
public class AddNoticeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String title         = request.getParameter("title");
        String description   = request.getParameter("description");
        String googleFormLink = request.getParameter("googleFormLink");

        Notice notice = new Notice();
        notice.setTitle(title);
        notice.setDescription(description);
        notice.setGoogleFormLink(googleFormLink);

        boolean status = NoticeDAO.addNotice(notice);

        if (status) {
            request.setAttribute("success", "Notice published successfully.");
        } else {
            request.setAttribute("error", "Failed to publish notice. Please try again.");
        }

        request.getRequestDispatcher("/admin/addNotice.jsp")
               .forward(request, response);
    }
}
