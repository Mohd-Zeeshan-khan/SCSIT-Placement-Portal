<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Job" %>
<%!
    // Treats null, empty, and the API's literal "N/A" placeholder
    // all as "no value" so cards don't show useless N/A text.
    private boolean hasValue(String s) {
        if (s == null) return false;
        String trimmed = s.trim();
        if (trimmed.isEmpty()) return false;
        if (trimmed.equalsIgnoreCase("N/A")) return false;
        if (trimmed.equalsIgnoreCase("NA")) return false;
        return true;
    }
%>
<%
    List<Job> jobs = (List<Job>) request.getAttribute("jobs");
    String keyword = request.getParameter("keyword") != null ? request.getParameter("keyword") : "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <title>Search Jobs | SCSIT Placement Portal</title>
</head>
<body>

<jsp:include page="/includes/header.jsp" />

<div class="section-title fade-up">
    <h2>Search Jobs</h2>
    <p>Browse current openings and internships</p>
</div>

<!-- ================= SEARCH BAR ================= -->
<div class="form-card fade-up mb-30">
    <form action="<%=request.getContextPath()%>/JobSearchServlet" method="get" class="job-search-form" id="jobSearchForm">
        <div class="form-group job-search-input">
            <label>Job Title or Keyword</label>
            <input class="form-control-custom" type="text" name="keyword"
                   placeholder="e.g. Software Engineer, Java Developer"
                   value="<%= keyword %>">
        </div>
        <button type="submit" class="btn-custom job-search-btn" id="jobSearchBtn">
            <i class="fa-solid fa-magnifying-glass"></i> Search
        </button>
    </form>
</div>

<!-- ================= JOB RESULTS ================= -->
<%
    if (jobs != null && !jobs.isEmpty()) {
%>
<div class="job-grid">
    <%
        for (Job job : jobs) {
            String company = hasValue(job.getCompany()) ? job.getCompany() : "Company Not Specified";
            String initial = hasValue(job.getCompany()) ? String.valueOf(job.getCompany().trim().charAt(0)).toUpperCase() : "?";
    %>
    <div class="job-card fade-up">
        <div class="job-card-top">
            <div class="job-company-avatar"><%= initial %></div>
            <div class="job-card-headline">
                <h4><%= hasValue(job.getTitle()) ? job.getTitle() : "Untitled Role" %></h4>
                <h6>
                    <%= company %><%
                        if (hasValue(job.getLocation())) {
                    %> &middot; <%= job.getLocation() %><%
                        }
                    %>
                </h6>
            </div>
        </div>

        <%
            boolean hasEmploymentType = hasValue(job.getEmploymentType());
            boolean hasJobLevel = hasValue(job.getJobLevel());
            if (hasEmploymentType || hasJobLevel) {
        %>
        <div class="job-tags">
            <% if (hasEmploymentType) { %>
                <span class="badge-custom"><%= job.getEmploymentType() %></span>
            <% } %>
            <% if (hasJobLevel) { %>
                <span class="badge-custom badge-alt"><%= job.getJobLevel() %></span>
            <% } %>
        </div>
        <% } %>

        <% if (hasValue(job.getSkills())) { %>
        <p class="job-meta-line"><i class="fa-solid fa-code"></i> <%= job.getSkills() %></p>
        <% } %>

        <% if (hasValue(job.getEducation())) { %>
        <p class="job-meta-line"><i class="fa-solid fa-graduation-cap"></i> <%= job.getEducation() %></p>
        <% } %>

        <% if (hasValue(job.getPostedDate())) { %>
        <p class="job-meta-line job-posted"><i class="fa-regular fa-clock"></i> Posted <%= job.getPostedDate() %></p>
        <% } %>

        <% if (hasValue(job.getApplyLink())) { %>
        <a class="btn-custom job-apply-btn" href="<%= job.getApplyLink() %>" target="_blank" rel="noopener">
            Apply Now <i class="fa-solid fa-arrow-up-right-from-square"></i>
        </a>
        <% } else { %>
        <button class="btn-custom job-apply-btn" disabled style="opacity:.5;cursor:not-allowed;">
            Link Unavailable
        </button>
        <% } %>
    </div>
    <%
        }
    %>
</div>
<%
    } else {
%>
<div class="empty-state fade-up">
    <i class="fa-solid fa-briefcase"></i>
    <p>
        <% if (!keyword.isEmpty()) { %>
            No jobs found for "<%= keyword %>". Try a different keyword.
        <% } else { %>
            No jobs available right now. Check back soon.
        <% } %>
    </p>
</div>
<%
    }
%>

<jsp:include page="/includes/footer.jsp" />

<!-- ================= LOADING OVERLAY ================= -->
<div id="jobLoadingOverlay" class="job-loading-overlay">
    <div class="job-loading-box">
        <div class="job-spinner"></div>
        <p>Searching jobs<span class="job-loading-dots"></span></p>
    </div>
</div>

<script>
    document.getElementById('jobSearchForm').addEventListener('submit', function () {
        var keywordInput = this.querySelector('input[name="keyword"]');
        if (keywordInput && keywordInput.value.trim() === '') {
            return; // don't show overlay for an empty search if you want to block it client-side; otherwise remove this check
        }
        document.getElementById('jobLoadingOverlay').classList.add('active');
        document.getElementById('jobSearchBtn').disabled = true;
    });
</script>

</body>
</html>
