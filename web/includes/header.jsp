<%@page session="true"%>
<!-- ================= TOP BAR ================= -->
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

<!-- ================= HEADER (compact single row) ================= -->
<header class="main-header">
    <img src="<%=request.getContextPath()%>/images/scsit_logo.png"
         class="logo-left"
         alt="SCSIT Logo">

    <div class="title-box">
        <h1>SCSIT Placement Portal</h1>
        <h5>School of Computer Science &amp; Information Technology</h5>
        <p>Devi Ahilya Vishwavidyalaya, Indore</p>
    </div>

    <img src="<%=request.getContextPath()%>/images/davvlogo.png"
         class="logo-right"
         alt="DAVV Logo">
</header>

<!-- ================= NAVBAR ================= -->
<nav class="navbar-main">
    <ul>
        <li>
            <a href="<%=request.getContextPath()%>/student/dashboard.jsp">
                Home
            </a>
        </li>
        <li>
            <a href="<%=request.getContextPath()%>/student/about.jsp">
                About
            </a>
        </li>
        <li>
            <a href="<%=request.getContextPath()%>/student/placementStatistics.jsp">
                Placement Statistics
            </a>
        </li>
        <li class="student-menu">
            <a href="#">
                Student Corner
                <i class="fa-solid fa-angle-down"></i>
            </a>
            <ul class="dropdown-menu">
                <li>
                    <a href="<%=request.getContextPath()%>/student/profile.jsp">
                        <i class="fa-solid fa-id-card"></i> Profile
                    </a>
                </li>
                <li>
                    <a href="<%=request.getContextPath()%>/student/notices.jsp">
                        <i class="fa-solid fa-bullhorn"></i> Notice Board
                    </a>
                </li>
                <li>
                    <a href="<%=request.getContextPath()%>/student/jobs.jsp">
                        <i class="fa-solid fa-briefcase"></i> Search Jobs
                    </a>
                </li>
                <li>
                    <!-- ADDED ID HERE -->
                    <a href="<%=request.getContextPath()%>/ResumeAnalysisServlet" id="resumeNavLink">
                        <i class="fa-solid fa-file-lines"></i> Resume Analysis
                    </a>
                </li>
                <li>
                    <a href="<%=request.getContextPath()%>/PreparationHubServlet">
                        <i class="fa-solid fa-book-open"></i> Preparation Hub
                    </a>
                </li>
                <li>
                    <a href="<%=request.getContextPath()%>/student/selectMockTest.jsp">
                        <i class="fa-solid fa-pen"></i> Mock Test
                    </a>
                </li>
            </ul>
        </li>
        <li>
            <a href="<%=request.getContextPath()%>/student/faqs.jsp">
                FAQs
            </a>
        </li>

        <!-- Profile dropdown now lives inside the navbar, pushed right -->
        <li class="profile-dropdown">
            <button>
                <i class="fa-solid fa-user"></i>
                <%= session.getAttribute("studentName")==null ?
                                "Student" :
                     session.getAttribute("studentName") %>
                <i class="fa-solid fa-angle-down"></i>
            </button>
            <div class="profile-menu">
                <a href="<%=request.getContextPath()%>/student/profile.jsp">
                    <i class="fa-solid fa-id-card"></i> Profile
                </a>
                <a href="<%=request.getContextPath()%>/student/dashboard.jsp">
                    <i class="fa-solid fa-house"></i> Dashboard
                </a>
                <hr>
                <a href="<%=request.getContextPath()%>/LogoutServlet" class="profile-logout-link">
                    <i class="fa-solid fa-right-from-bracket"></i> Logout
                </a>
            </div>
        </li>
    </ul>
</nav>

<!-- ================= GLOBAL PAGE LOADING OVERLAY ================= -->
<div id="pageLoadingOverlay" class="job-loading-overlay">
    <div class="job-loading-box">
        <div class="job-spinner"></div>
        <p>Analyzing resume... Please wait<span class="job-loading-dots"></span></p>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        var resumeLink = document.getElementById('resumeNavLink');
        if (resumeLink) {
            resumeLink.addEventListener('click', function() {
                var overlay = document.getElementById('pageLoadingOverlay');
                if (overlay) {
                    overlay.classList.add('active');
                }
            });
        }
    });
</script>

<div class="page-container">