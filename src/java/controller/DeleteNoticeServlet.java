package controller;

import dao.NoticeDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DeleteNoticeServlet")
public class DeleteNoticeServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int id =
            Integer.parseInt(request.getParameter("id"));

        NoticeDAO.deleteNotice(id);

        response.sendRedirect(
                "admin/viewNotices.jsp");
    }
}