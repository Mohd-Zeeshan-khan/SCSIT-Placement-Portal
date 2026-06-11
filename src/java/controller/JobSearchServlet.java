package controller;

import model.Job;
import service.JobService;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/JobSearchServlet")
public class JobSearchServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String keyword =
                request.getParameter("keyword");

        try {

            JobService jobService =
                    new JobService();

            List<Job> jobs =
                    jobService.getJobs(keyword);
            System.out.println(
        "Jobs Found = " + jobs.size());

            request.setAttribute(
                    "jobs",
                    jobs);

            request.getRequestDispatcher(
                    "student/jobs.jsp")
                    .forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            response.getWriter()
                    .println("Error Fetching Jobs");
        }
    }
}