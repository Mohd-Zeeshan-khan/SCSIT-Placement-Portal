<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="dao.NoticeDAO" %>
<%@ page import="model.Notice" %>
<%@ page import="java.util.List" %>

<%
String user = (String) session.getAttribute("user");

if(user == null){
    response.sendRedirect("../login.jsp");
    return;
}
%>
<%
List<Notice> notices = NoticeDAO.getAllNotices();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Notices</title>
</head>

<body>

<h2>Placement Notices</h2>

<hr>

<%
for(Notice notice : notices){
%>

<h3><%= notice.getTitle() %></h3>

<p><%= notice.getDescription() %></p>

<hr>

<%
if(notice.getGoogleFormLink() != null
   && !notice.getGoogleFormLink().trim().isEmpty()){
%>

<br>

<a href="<%= notice.getGoogleFormLink() %>"
   target="_blank">

   Apply Here

</a>

<%
}
%>

<%
}
%>


<a href="dashboard.jsp">Dashboard</a>
<a href="profile.jsp">Profile</a>
<a href="../LogoutServlet">Logout</a>

</body>
</html>