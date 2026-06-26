<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="dao.StudentDAO" %>
<%@ page import="model.Student" %>
<%
    String user = (String) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    Student student = StudentDAO.getStudentByEmail(user);

    // mode=edit shows the edit form; default (no param) shows view mode
    String mode = request.getParameter("mode");
    boolean isEdit = "edit".equals(mode);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <title>My Profile | SCSIT Placement Portal</title>
</head>
<body>

<jsp:include page="/includes/header.jsp" />

<div class="section-title fade-up">
    <h2>My Profile</h2>
    <h4>Your personal &amp; academic information</h4>
</div>

<%
    if (!isEdit) {
        // ================= VIEW MODE =================
%>

<div class="profile-card fade-up">
    <div class="profile-card-left">
        <div class="profile-avatar">
            <%
                String initials = "S";
                if (student.getName() != null && !student.getName().trim().isEmpty()) {
                    String[] parts = student.getName().trim().split("\\s+");
                    initials = String.valueOf(parts[0].charAt(0));
                    if (parts.length > 1) {
                        initials += parts[parts.length - 1].charAt(0);
                    }
                    initials = initials.toUpperCase();
                }
            %>
            <%= initials %>
        </div>

        <div class="profile-headline">
            <h2><%= student.getName() != null ? student.getName() : "Student" %></h2>
            <h4><i class="fa-solid fa-envelope"></i> <%= student.getEmail() %></h4>
        </div>
    </div>

    <a class="btn-custom profile-edit-btn"
       href="<%=request.getContextPath()%>/student/profile.jsp?mode=edit">
        <i class="fa-solid fa-pen"></i> Edit Profile
    </a>
</div>

<div class="profile-details-grid">

    <div class="form-card fade-up">
        <h3 class="text-primary mb-20"><i class="fa-solid fa-id-card"></i> Personal &amp; Academic</h3>

        <div class="detail-row">
            <span class="detail-label">Course</span>
            <span class="detail-value"><%= (student.getCourse() != null && !student.getCourse().isEmpty()) ? student.getCourse() : "—" %></span>
        </div>
        <div class="detail-row">
            <span class="detail-label">Phone</span>
            <span class="detail-value"><%= (student.getPhone() != null && !student.getPhone().isEmpty()) ? student.getPhone() : "—" %></span>
        </div>
        <div class="detail-row">
            <span class="detail-label">Skills</span>
            <span class="detail-value"><%= (student.getSkills() != null && !student.getSkills().isEmpty()) ? student.getSkills() : "—" %></span>
        </div>
    </div>

    <div class="form-card fade-up">
        <h3 class="text-primary mb-20"><i class="fa-solid fa-link"></i> Links</h3>

        <div class="detail-row">
            <span class="detail-label">LinkedIn</span>
            <span class="detail-value">
                <% if (student.getLinkedin() != null && !student.getLinkedin().isEmpty()) { %>
                    <a class="link-arrow" href="<%= student.getLinkedin() %>" target="_blank">View Profile <i class="fa-solid fa-arrow-up-right-from-square"></i></a>
                <% } else { %>
                    —
                <% } %>
            </span>
        </div>
        <div class="detail-row">
            <span class="detail-label">GitHub</span>
            <span class="detail-value">
                <% if (student.getGithub() != null && !student.getGithub().isEmpty()) { %>
                    <a class="link-arrow" href="<%= student.getGithub() %>" target="_blank">View Profile <i class="fa-solid fa-arrow-up-right-from-square"></i></a>
                <% } else { %>
                    —
                <% } %>
            </span>
        </div>
    </div>

</div>

<!-- ================= RESUME ================= -->
<div class="form-card fade-up mt-30">
    <h3 class="text-primary mb-20"><i class="fa-solid fa-file-lines"></i> Resume</h3>

    <a class="link-arrow mb-20" style="display:inline-flex;" href="<%=request.getContextPath()%>/resume_download.jsp" target="_blank">
        View Current Resume <i class="fa-solid fa-arrow-up-right-from-square"></i>
    </a>

    <form action="<%=request.getContextPath()%>/UploadResumeServlet" method="post" enctype="multipart/form-data" class="mt-20">
        <div class="form-group">
            <label>Upload New Resume (PDF)</label>
            <input class="form-control-custom" type="file" name="resume" accept=".pdf" required>
        </div>
        <button type="submit" class="btn-custom"><i class="fa-solid fa-upload"></i> Upload Resume</button>
    </form>
</div>

<%
    } else {
        // ================= EDIT MODE =================
%>

<div class="form-card fade-up">
    <h3 class="text-primary mb-30"><i class="fa-solid fa-pen"></i> Edit Profile</h3>

    <form action="<%=request.getContextPath()%>/UpdateProfileServlet" method="post">

        <div class="form-group">
            <label>Full Name</label>
            <input class="form-control-custom" type="text" name="name"
                   value="<%= student.getName() != null ? student.getName() : "" %>" required>
        </div>

        <div class="form-group">
            <label>Course</label>
            <input class="form-control-custom" type="text" name="course"
                   value="<%= student.getCourse() != null ? student.getCourse() : "" %>">
        </div>

        <div class="form-group">
            <label>Phone</label>
            <input class="form-control-custom" type="text" name="phone"
                   value="<%= student.getPhone() != null ? student.getPhone() : "" %>">
        </div>

        <div class="form-group">
            <label>Skills</label>
            <input class="form-control-custom" type="text" name="skills"
                   placeholder="e.g. Java, React, SQL"
                   value="<%= student.getSkills() != null ? student.getSkills() : "" %>">
        </div>

        <div class="form-group">
            <label>LinkedIn URL</label>
            <input class="form-control-custom" type="url" name="linkedin"
                   placeholder="https://linkedin.com/in/yourname"
                   value="<%= student.getLinkedin() != null ? student.getLinkedin() : "" %>">
        </div>

        <div class="form-group">
            <label>GitHub URL</label>
            <input class="form-control-custom" type="url" name="github"
                   placeholder="https://github.com/yourname"
                   value="<%= student.getGithub() != null ? student.getGithub() : "" %>">
        </div>

        <div class="profile-form-actions">
            <button type="submit" class="btn-custom"><i class="fa-solid fa-check"></i> Save Changes</button>
            <a class="btn-cancel" href="<%=request.getContextPath()%>/student/profile.jsp">Cancel</a>
        </div>

    </form>
</div>

<% } %>

<jsp:include page="/includes/footer.jsp" />

</body>
</html>
