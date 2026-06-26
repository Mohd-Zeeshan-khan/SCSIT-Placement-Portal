<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="dao.NoticeDAO" %>
<%@ page import="model.Notice" %>
<%@ page import="java.util.List" %>
<%
    String user = (String) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    List<Notice> notices = NoticeDAO.getAllNotices();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <title>Notice Board | SCSIT Placement Portal</title>
</head>
<body>

<jsp:include page="/includes/header.jsp" />

<div class="section-title fade-up">
    <h2>Placement Notices</h2>
    <h4>Stay updated with the latest announcements</h4>
</div>

<%
    if (notices != null && !notices.isEmpty()) {
%>
<div class="notice-list">
    <%
        for (Notice notice : notices) {
            boolean hasLink = notice.getGoogleFormLink() != null && !notice.getGoogleFormLink().trim().isEmpty();
    %>
    <div class="notice-card fade-up">
        <div class="notice-head">
            <h5><i class="fa-solid fa-bullhorn"></i> <%= notice.getTitle() %></h5>
            <% if (hasLink) { %>
            <a class="notice-apply" href="<%= notice.getGoogleFormLink() %>" target="_blank" rel="noopener">
                Apply Here <i class="fa-solid fa-arrow-up-right-from-square"></i>
            </a>
            <% } %>
        </div>
        <p><%= notice.getDescription() %></p>
    </div>
    <%
        }
    %>
</div>
<%
    } else {
%>
<div class="empty-state fade-up">
    <i class="fa-solid fa-bullhorn"></i>
    <p>No notices available right now.</p>
</div>
<%
    }
%>

<jsp:include page="/includes/footer.jsp" />

</body>
</html>
