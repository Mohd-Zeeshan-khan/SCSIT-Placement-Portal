<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page session="true"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Notice" %>
<%@ page import="dao.NoticeDAO" %>

<%
    String user = (String) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return; // Stops the rest of the page from executing
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard | SCSIT Placement Portal</title>
    
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head> 
<body>

<jsp:include page="/includes/header.jsp" />

<%
    // Notices — same pattern as your existing JSPs
    List<Notice> notices = NoticeDAO.getAllNotices();

    String studentName = (String) session.getAttribute("studentName");
    if (studentName == null) studentName = "Student";
%>

<!-- ================= WELCOME CARD ================= -->
<div class="portal-card welcome-card fade-up">
    <h2>👋 Welcome, <%= studentName %></h2>
    <p class="subtitle">SCSIT Placement Portal — Latest Placement Updates</p>
</div>
    
<!-- ================= LATEST NOTICES ================= -->
<div class="mb-30">
    <div class="section-header-row">
        <h2>Latest Notices</h2>
        <a class="link-arrow" href="<%=request.getContextPath()%>/student/notices.jsp">
            View All <i class="fa-solid fa-arrow-right"></i>
        </a>
    </div>

    <div class="notice-list">
        <%
            if (notices == null || notices.isEmpty()) {
        %>
        <div class="empty-state">
            <i class="fa-solid fa-bullhorn"></i>
            <p>No notices available right now.</p>
        </div>
        <%
            } else {
                int count = 0;
                for (Notice notice : notices) {
                    if (count >= 4) break; // dashboard shows latest 4 only
        %>
        <div class="notice-card fade-up">
            <div class="notice-head">
                <h5><%= notice.getTitle() %></h5>
                <% if (notice.getGoogleFormLink() != null && !notice.getGoogleFormLink().trim().isEmpty()) { %>
                <a class="notice-apply" href="<%= notice.getGoogleFormLink() %>" target="_blank">Apply Here</a>
                <% } %>
            </div>
            <p><%= notice.getDescription() %></p>
        </div>
        <%
                    count++;
                }
            }
        %>
    </div>
</div>

<!-- ================= QUICK ACTIONS ================= -->
<div class="quick-grid">
    
    <div class="quick-card fade-up">
        <i class="fa-solid fa-file-lines"></i>
        <h4>Resume Analysis</h4>
        <p>Get an instant AI-powered review of your resume</p>
        <!-- ADDED ID TO THIS BUTTON -->
        <a href="<%=request.getContextPath()%>/ResumeAnalysisServlet" id="dashboardResumeBtn">Open</a>
    </div>

    <div class="quick-card fade-up">
        <i class="fa-solid fa-book-open"></i>
        <h4>Preparation Hub</h4>
        <p>Aptitude, technical, HR &amp; interview resources</p>
        <a href="<%=request.getContextPath()%>/PreparationHubServlet">Open</a>
    </div>

    <div class="quick-card fade-up">
        <i class="fa-solid fa-pen"></i>
        <h4>Mock Test</h4>
        <p>Practice with subject-wise timed mock tests</p>
        <a href="<%=request.getContextPath()%>/student/selectMockTest.jsp">Open</a>
    </div>

    <div class="quick-card fade-up">
        <i class="fa-solid fa-briefcase"></i>
        <h4>Search Jobs</h4>
        <p>Browse current openings and internships</p>
        <a href="<%=request.getContextPath()%>/student/jobs.jsp">Open</a>
    </div>

    <div class="quick-card fade-up">
        <i class="fa-solid fa-bullhorn"></i>
        <h4>Notice Board</h4>
        <p>Stay updated with the latest announcements</p>
        <a href="<%=request.getContextPath()%>/student/notices.jsp">Open</a>
    </div>

    <div class="quick-card fade-up">
        <i class="fa-solid fa-id-card"></i>
        <h4>Profile</h4>
        <p>View and update your personal &amp; academic info</p>
        <a href="<%=request.getContextPath()%>/student/profile.jsp">Open</a>
    </div>

</div>

<!-- ================= PLACEMENT STATISTICS ================= -->
<div class="stats-section">
    <div class="section-title">
        <h2>Placement Statistics</h2>
        <p>A quick look at SCSIT's placement track record</p>
    </div>

    <div class="stats-grid">
        <div class="stat-card fade-up">
            <i class="fa-solid fa-building"></i>
            <h2>120+</h2>
            <h5>Companies Visited</h5>
        </div>
        <div class="stat-card fade-up">
            <i class="fa-solid fa-user-graduate"></i>
            <h2>850+</h2>
            <h5>Students Placed</h5>
        </div>
        <div class="stat-card fade-up">
            <i class="fa-solid fa-trophy"></i>
            <h2>10 LPA</h2>
            <h5>Highest Package</h5>
        </div>
        <div class="stat-card fade-up">
            <i class="fa-solid fa-chart-line"></i>
            <h2>4.8 LPA</h2>
            <h5>Average Package</h5>
        </div>
    </div>
</div>

<jsp:include page="/includes/footer.jsp" />

<!-- ================= ADDED TRIGGER SCRIPT ================= -->
<script>
    document.addEventListener('DOMContentLoaded', function() {
        var dashResumeLink = document.getElementById('dashboardResumeBtn');
        if (dashResumeLink) {
            dashResumeLink.addEventListener('click', function() {
                var overlay = document.getElementById('pageLoadingOverlay');
                if (overlay) {
                    overlay.classList.add('active');
                }
            });
        }
    });
</script>

</body>
</html>