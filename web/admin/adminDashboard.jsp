<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    String admin = (String) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect(request.getContextPath() + "/admin/adminLogin.jsp");
        return;
    }
    Integer totalStudents = (Integer) request.getAttribute("totalStudents");
    Integer totalNotices  = (Integer) request.getAttribute("totalNotices");
    Integer totalResumes  = (Integer) request.getAttribute("totalResumes");
    int studentCount = (totalStudents != null) ? totalStudents : 0;
    int noticeCount  = (totalNotices  != null) ? totalNotices  : 0;
    int resumeCount  = (totalResumes  != null) ? totalResumes  : 0;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | SCSIT Placement Portal</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>

<!-- ===== TOP BAR — identical structure to student header ===== -->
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

<!-- ===== HEADER — identical structure to student header ===== -->
<header class="main-header">
    <img src="<%=request.getContextPath()%>/images/scsit_logo.png"
         class="logo-left" alt="SCSIT Logo">
    <div class="title-box">
        <h1>SCSIT Placement Portal</h1>
        <h5>School of Computer Science &amp; Information Technology</h5>
        <p>Devi Ahilya Vishwavidyalaya, Indore &mdash; Admin Console</p>
    </div>
    <img src="<%=request.getContextPath()%>/images/davvlogo.png"
         class="logo-right" alt="DAVV Logo">
</header>

<!-- ===== NAVBAR ===== -->
<nav class="navbar-main">
    <ul>
        <li><a href="<%=request.getContextPath()%>/AdminDashboardServlet">
            <i class="fa-solid fa-house"></i> Dashboard</a></li>
        <li><a href="<%=request.getContextPath()%>/admin/viewNotices.jsp">
            <i class="fa-solid fa-list-check"></i> Manage Notices</a></li>
        <li><a href="<%=request.getContextPath()%>/admin/addResource.jsp">
            <i class="fa-solid fa-book-bookmark"></i> Resources</a></li>
        <li><a href="<%=request.getContextPath()%>/admin/addMockQuestion.jsp">
            <i class="fa-solid fa-pen-to-square"></i> Mock Questions</a></li>
        <li><a href="<%=request.getContextPath()%>/login.jsp">
            <i class="fa-solid fa-graduation-cap"></i> Student View</a></li>

        <!-- Admin profile dropdown — right aligned -->
        <li class="profile-dropdown">
            <button type="button">
                <i class="fa-solid fa-user-shield"></i>
                <%= admin %>
                <i class="fa-solid fa-angle-down"></i>
            </button>
            <div class="profile-menu">
                <a href="<%=request.getContextPath()%>/AdminDashboardServlet">
                    <i class="fa-solid fa-house"></i> Dashboard
                </a>
                <hr>
                <a href="<%=request.getContextPath()%>/AdminLogoutServlet"
                   class="admin-logout-link">
                    <i class="fa-solid fa-right-from-bracket"></i> Logout
                </a>
            </div>
        </li>
    </ul>
</nav>

<div class="page-container">

    <!-- ===== WELCOME + ADMIN PROFILE GRID ===== -->
    <div class="placement-about-grid mt-30">

        <div class="portal-card welcome-card fade-up">
            <h2>👋 Welcome Back, <%= admin %></h2>
            <p class="subtitle">Admin console initialized. Manage recruitment drives, update mock questions, add preparation resources, and publish notices for students.</p>
        </div>

        <div class="portal-card fade-up admin-profile-card">
            <h4><i class="fa-solid fa-id-card-clip"></i> Admin Profile</h4>
            <div class="detail-row">
                <span class="detail-label">Username</span>
                <span class="detail-value"><%= admin %></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Role</span>
                <span class="detail-value">Administrator</span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Access</span>
                <span class="detail-value"><span class="badge-custom">Full Access</span></span>
            </div>
            <div class="detail-row">
                <span class="detail-label">Status</span>
                <span class="detail-value admin-status-active">
                    <i class="fa-solid fa-circle-check"></i> Active
                </span>
            </div>
        </div>

    </div>

    <!-- ===== STATS ===== -->
    <div class="stats-section">
        <div class="section-title">
            <h2>Portal Statistics</h2>
            <p>Live metrics across the placement platform</p>
        </div>
        <div class="stats-grid">
            <div class="stat-card fade-up">
                <i class="fa-solid fa-user-graduate"></i>
                <h2><%= studentCount %></h2>
                <h5>Total Students</h5>
            </div>
            <div class="stat-card fade-up">
                <i class="fa-solid fa-bullhorn"></i>
                <h2><%= noticeCount %></h2>
                <h5>Total Notices</h5>
            </div>
            <div class="stat-card fade-up">
                <i class="fa-solid fa-file-invoice"></i>
                <h2><%= resumeCount %></h2>
                <h5>Resume Analyses</h5>
            </div>
        </div>
    </div>

    <!-- ===== QUICK ACTIONS ===== -->
    <div class="mb-30">
        <div class="section-header-row">
            <h2>Admin Actions</h2>
        </div>
        <div class="quick-grid">
            <div class="quick-card fade-up">
                <i class="fa-solid fa-plus"></i>
                <h4>Add Notice</h4>
                <p>Create and publish new notices or recruitment drives</p>
                <a href="<%=request.getContextPath()%>/admin/addNotice.jsp">Open</a>
            </div>
            <div class="quick-card fade-up">
                <i class="fa-solid fa-list-check"></i>
                <h4>Manage Notices</h4>
                <p>Edit or delete existing notices and registration links</p>
                <a href="<%=request.getContextPath()%>/admin/viewNotices.jsp">Open</a>
            </div>
            <div class="quick-card fade-up">
                <i class="fa-solid fa-book-bookmark"></i>
                <h4>Manage Resources</h4>
                <p>Upload study material to the student Preparation Hub</p>
                <a href="<%=request.getContextPath()%>/admin/addResource.jsp">Open</a>
            </div>
            <div class="quick-card fade-up">
                <i class="fa-solid fa-pen-to-square"></i>
                <h4>Manage Mock Tests</h4>
                <p>Add or update mock test questions by subject</p>
                <a href="<%=request.getContextPath()%>/admin/addMockQuestion.jsp">Open</a>
            </div>
<!--            <div class="quick-card fade-up">
                <i class="fa-solid fa-graduation-cap"></i>
                <h4>Student View</h4>
                <p>Switch to the student portal to preview the experience</p>
                <a href="<%=request.getContextPath()%>/login.jsp">Open</a>
            </div>-->
        </div>
    </div>

</div>

<jsp:include page="/includes/footer.jsp" />

</body>
</html>
