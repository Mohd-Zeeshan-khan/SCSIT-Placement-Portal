package controller;

import dao.ResourceDAO;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddResourceServlet")
public class AddResourceServlet extends HttpServlet {

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String title =
                request.getParameter("title");

        String category =
                request.getParameter("category");

        String link =
                request.getParameter("link");

        boolean status =
                ResourceDAO.addResource(
                        title,
                        category,
                        link);

        if(status) {

            response.sendRedirect(
                    "admin/addResource.jsp?success=1");

        } else {

            response.sendRedirect(
                    "admin/addResource.jsp?error=1");
        }
    }
}