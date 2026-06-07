<%@ page session="true" %>
<%@page import="dao.StudentDAO"%>
<%@page import="dao.NoticeDAO"%>

<%
    int totalStudents = StudentDAO.getStudentCount();
    int totalNotices = NoticeDAO.getNoticeCount();
%>

<%
String admin = (String) session.getAttribute("admin");

if(admin == null){
    response.sendRedirect("adminLogin.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
</head>
<body>

<h1>Welcome Admin</h1>

<h3><%= admin %></h3>

<hr>
<h2>Admin Dashboard</h2>

<h3>Statistics</h3>

<p>Total Students: <%= totalStudents %></p>

<p>Total Notices: <%= totalNotices %></p>

<hr>

<a href="addNotice.jsp">Add Notice</a>
<br><br>

<a href="viewNotices.jsp">Manage Notices</a>
<br><br>

<a href="../LogoutServlet">Logout</a>

</body>
</html>