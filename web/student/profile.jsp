<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="dao.StudentDAO" %>
<%@ page import="model.Student" %>

<%
String user = (String) session.getAttribute("user");

if(user == null){
    response.sendRedirect("../login.jsp");
    return;
}
%>
<%
Student student = StudentDAO.getStudentByEmail(user);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Profile</title>
</head>
<body>

<h2>Student Profile</h2>

<hr>
<p><b>Name:</b> <%= student.getName() %></p>

<p><b>Email:</b> <%= student.getEmail() %></p>

<p><b>Course:</b> <%= student.getCourse() %></p>

<p><b>Phone:</b> <%= student.getPhone() %></p>

<p><b>Skills:</b> <%= student.getSkills() %></p>

<p><b>LinkedIn:</b> <%= student.getLinkedin() %></p>

<p><b>GitHub:</b> <%= student.getGithub() %></p>
<h3>Upload Resume</h3>

<form action="../UploadResumeServlet"
      method="post"
      enctype="multipart/form-data">

    <input type="file" name="resume">

    <br><br>

    <input type="submit" value="Upload Resume">

</form>

<br>
<h3>Your Resume</h3>

<a href="../resume_download.jsp" target="_blank">
    View Resume
</a>

<br><br>

<a href="dashboard.jsp">Dashboard</a>
<a href="../LogoutServlet">Logout</a>


</body>
</html>