package controller;

import dao.ResourceDAO;
import model.Resource;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/PreparationHubServlet")
public class PreparationHubServlet extends HttpServlet {

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<Resource> resources =
                ResourceDAO.getAllResources();

        request.setAttribute(
                "resources",
                resources);

        request.getRequestDispatcher(
                "student/preparationHub.jsp")
                .forward(request,response);
    }
}