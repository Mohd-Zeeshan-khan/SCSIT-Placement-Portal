<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="dao.StudentDAO" %>
<%
    String email = (String) session.getAttribute("user");
    if (email == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    String resume = StudentDAO.getResumeByEmail(email);
    boolean hasResume = resume != null && !resume.trim().isEmpty();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <title>My Resume | SCSIT Placement Portal</title>
</head>
<body>

<jsp:include page="/includes/header.jsp" />

<div class="section-title fade-up">
    <h2>My Resume</h2>
    <p>View or download your uploaded resume</p>
</div>

<div class="resume-download-card fade-up">
    <% if (hasResume) { %>
    <div class="resume-download-icon">
        <i class="fa-solid fa-file-pdf"></i>
    </div>
    <h3>Resume Ready</h3>
    <p>Your resume has been uploaded and is ready to view.</p>

    <div class="resume-download-actions">
        <a href="<%=request.getContextPath()%>/ResumeDownloadServlet"
           target="_blank" class="btn-custom">
            <i class="fa-solid fa-eye"></i> Open Resume
        </a>
        <a href="<%=request.getContextPath()%>/student/profile.jsp" class="btn-cancel">
            <i class="fa-solid fa-arrow-left"></i> Back to Profile
        </a>
    </div>

    <% } else { %>
    <div class="resume-download-icon empty">
        <i class="fa-solid fa-file-circle-exclamation"></i>
    </div>
    <h3>No Resume Uploaded</h3>
    <p>You haven't uploaded a resume yet. Go to your profile to upload one.</p>

    <div class="resume-download-actions">
        <a href="<%=request.getContextPath()%>/student/profile.jsp" class="btn-custom">
            <i class="fa-solid fa-upload"></i> Upload Resume
        </a>
    </div>
    <% } %>
</div>

<jsp:include page="/includes/footer.jsp" />

</body>
</html>
