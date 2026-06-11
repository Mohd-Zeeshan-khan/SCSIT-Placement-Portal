<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Job" %>


<%
List<Job> jobs =
    (List<Job>) request.getAttribute("jobs");
%>



<!DOCTYPE html>
<html>
<head>
    <title>Job Search</title>
</head>
<body>

<h2>Search Jobs</h2>

<form action="<%=request.getContextPath()%>/JobSearchServlet" method="get">

    Job Title:
   <input type="text"
       name="keyword"
       value="<%= request.getParameter("keyword") != null ? request.getParameter("keyword") : "" %>">

    <input type="submit"
           value="Search">

</form>

<br>

<a href="dashboard.jsp">Dashboard</a>
<hr>

<%
if(jobs != null && !jobs.isEmpty()) {
    for(Job job : jobs) {
%>

<div style="border:1px solid #ccc; padding:10px; margin:10px;">

    <h3><%= job.getTitle() %></h3>

    <p><b>Company:</b> <%= job.getCompany() %></p>

    <p><b>Location:</b> <%= job.getLocation() %></p>

    <p><b>Employment Type:</b> <%= job.getEmploymentType() %></p>

    <p><b>Job Level:</b> <%= job.getJobLevel() %></p>

    <p><b>Education:</b> <%= job.getEducation() %></p>

    <p><b>Skills:</b> <%= job.getSkills() %></p>

    <p><b>Posted:</b> <%= job.getPostedDate() %></p>

    <a href="<%= job.getApplyLink() %>" target="_blank">
        Apply Now
    </a>

</div>

<%
    }
}
%>

</body>
</html>