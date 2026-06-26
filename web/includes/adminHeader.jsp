<%@ page session="true" %>
<%
    String admin = (String) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect(request.getContextPath() + "/admin/adminLogin.jsp");
        return;
    }
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>

<!-- TOP BAR -->
<div class="top-bar">
    <div class="top-item">
        <i class="fa-solid fa-clock"></i>
        Monday - Saturday | 10:00 AM - 5:00 PM
    </div>
    <div class="top-item">
        <i class="fa-solid fa-envelope"></i>
        head.scs@dauniv.in
    </div>
    <div class="top-item">
        <i class="fa-solid fa-location-dot"></i>
        Takshashila Campus, Indore
    </div>
</div>

<!-- HEADER -->
<header class="main-header">
    <img src="<%= ctx %>/images/scsit_logo.png" class="logo-left" alt="SCSIT Logo">
    <div class="title-box">
        <h1>SCSIT Placement Portal</h1>
        <h5>School of Computer Science &amp; Information Technology</h5>
        <p>Devi Ahilya Vishwavidyalaya, Indore &mdash; Admin Console</p>
    </div>
    <img src="<%= ctx %>/images/davvlogo.png" class="logo-right" alt="DAVV Logo">
</header>

<!-- NAVBAR -->
<nav class="navbar-main">
    <ul>
        <li><a href="<%= ctx %>/AdminDashboardServlet">
            <i class="fa-solid fa-house"></i> Dashboard</a></li>
        <li><a href="<%= ctx %>/admin/viewNotices.jsp">
            <i class="fa-solid fa-list-check"></i> Manage Notices</a></li>
        <li><a href="<%= ctx %>/admin/addResource.jsp">
            <i class="fa-solid fa-book-bookmark"></i> Resources</a></li>
        <li><a href="<%= ctx %>/admin/addMockQuestion.jsp">
            <i class="fa-solid fa-pen-to-square"></i> Mock Questions</a></li>
        <li><a href="<%= ctx %>/login.jsp">
            <i class="fa-solid fa-graduation-cap"></i> Student View</a></li>
        <li class="profile-dropdown">
            <button type="button">
                <i class="fa-solid fa-user-shield"></i>
                <%= admin %>
                <i class="fa-solid fa-angle-down"></i>
            </button>
            <div class="profile-menu">
                <a href="<%= ctx %>/AdminDashboardServlet">
                    <i class="fa-solid fa-house"></i> Dashboard
                </a>
                <hr>
                <a href="<%= ctx %>/AdminLogoutServlet" class="admin-logout-link">
                    <i class="fa-solid fa-right-from-bracket"></i> Logout
                </a>
            </div>
        </li>
    </ul>
</nav>
<div class="page-container">
