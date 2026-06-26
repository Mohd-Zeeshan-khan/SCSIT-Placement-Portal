<%@ page contentType="text/html;charset=UTF-8" %>
<jsp:include page="/includes/adminHeader.jsp" />

    <title>Add Resource | Admin</title>

<div class="section-title fade-up">
    <h2>Add Resource</h2>
    <p>Upload a study resource to the student Preparation Hub</p>
</div>

<div class="form-card fade-up" style="max-width:720px; margin:0 auto;">

    <% if (request.getParameter("success") != null) { %>
    <div class="alert-custom alert-success mb-20">
        <i class="fa-solid fa-circle-check"></i> Resource added successfully.
    </div>
    <% } %>
    <% if (request.getParameter("error") != null) { %>
    <div class="alert-custom alert-danger mb-20">
        <i class="fa-solid fa-circle-exclamation"></i> Failed to add resource. Please try again.
    </div>
    <% } %>

    <form action="<%=request.getContextPath()%>/AddResourceServlet" method="post">

        <div class="form-group">
            <label><i class="fa-solid fa-heading"></i> Resource Title</label>
            <input class="form-control-custom" type="text" name="title"
                   placeholder="e.g. Java Collections Deep Dive" required>
        </div>

        <div class="form-group">
            <label><i class="fa-solid fa-tags"></i> Category</label>
            <select class="form-control-custom" name="category" required>
                <option value="">— Select Category —</option>
                <option>Java</option>
                <option>MERN</option>
                <option>Frontend</option>
                <option>Backend</option>
                <option>Python</option>
                <option>AI/ML</option>
                <option>Data Analyst</option>
                <option>DSA</option>
                <option>Aptitude</option>
                <option>Company PYQ</option>
                <option>Core Subjects</option>
                <option>Interview Preparation</option>
                <option>Communication Skills</option>
            </select>
        </div>

        <div class="form-group">
            <label><i class="fa-solid fa-link"></i> Resource Link</label>
            <input class="form-control-custom" type="url" name="link"
                   placeholder="https://..." required>
        </div>

        <div class="profile-form-actions">
            <button type="submit" class="btn-custom">
                <i class="fa-solid fa-plus"></i> Add Resource
            </button>
            <a href="<%=request.getContextPath()%>/admin/adminDashboard.jsp" class="btn-cancel">
                <i class="fa-solid fa-arrow-left"></i> Back
            </a>
        </div>

    </form>
</div>

<jsp:include page="/includes/footer.jsp" />
