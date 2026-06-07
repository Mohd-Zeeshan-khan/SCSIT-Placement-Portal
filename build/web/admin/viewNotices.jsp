<%@ page import="dao.NoticeDAO" %>
<%@ page import="model.Notice" %>
<%@ page import="java.util.List" %>

<%
String admin = (String) session.getAttribute("admin");

if(admin == null){
    response.sendRedirect("adminLogin.jsp");
    return;
}

List<Notice> notices = NoticeDAO.getAllNotices();
%>

<!DOCTYPE html>
<html>
<head>
    <title>View Notices</title>
</head>
<body>

<h2>Manage Notices</h2>

<table border="1">

<tr>
    <th>ID</th>
    <th>Title</th>
    <th>Description</th>
    <th>Action</th>
</tr>

<%
for(Notice notice : notices){
%>

<tr>

    <td><%= notice.getId() %></td>

    <td><%= notice.getTitle() %></td>

    <td><%= notice.getDescription() %></td>

    <td>
        <a href="../DeleteNoticeServlet?id=<%= notice.getId() %>">
            Delete
        </a>
    </td>

</tr>

<%
}
%>

</table>

<br>

<a href="adminDashboard.jsp">Back to Dashboard</a>

</body>
</html>