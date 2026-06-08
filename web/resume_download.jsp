<%@page import="dao.StudentDAO"%>

<%
    String email =
            (String) session.getAttribute("user");

    String resume =
            StudentDAO.getResumeByEmail(email);
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Resume</title>
</head>
<body>

<h2>My Resume</h2>

<%
    if(resume != null && !resume.isEmpty()){
%>

<a href="ResumeDownloadServlet"
   target="_blank">
    Open Resume
</a>

<%
    } else {
%>

<p>No resume uploaded.</p>

<%
    }
%>

<br><br>

<a href="student/profile.jsp">
    Back to Profile
</a>

</body>
</html>