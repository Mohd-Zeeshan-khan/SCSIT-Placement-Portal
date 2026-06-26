<%@ page contentType="text/html;charset=UTF-8" %>
<jsp:include page="/includes/adminHeader.jsp" />

    <title>Add Notice | Admin</title>

<div class="section-title fade-up">
    <h2>Add Notice</h2>
    <p>Publish a new notice or recruitment drive for students</p>
</div>

<div class="form-card fade-up" style="max-width:720px; margin:0 auto;">

    <% String success = (String) request.getAttribute("success");
       String error   = (String) request.getAttribute("error");
       if (success != null && !success.isEmpty()) { %>
    <div class="alert-custom alert-success mb-20">
        <i class="fa-solid fa-circle-check"></i> <%= success %>
    </div>
    <% } %>
    <% if (error != null && !error.isEmpty()) { %>
    <div class="alert-custom alert-danger mb-20">
        <i class="fa-solid fa-circle-exclamation"></i> <%= error %>
    </div>
    <% } %>

    <form action="<%=request.getContextPath()%>/AddNoticeServlet" method="post">

        <div class="form-group">
            <label><i class="fa-solid fa-heading"></i> Notice Title</label>
            <input class="form-control-custom" type="text" name="title"
                   placeholder="e.g. TCS Campus Drive 2026" required>
        </div>

        <div class="form-group">
            <label><i class="fa-solid fa-align-left"></i> Description</label>
            <textarea class="form-control-custom" name="description" rows="5"
                      placeholder="Write the full notice details here..." required
                      style="resize:vertical;"></textarea>
        </div>

        <div class="form-group">
            <label><i class="fa-brands fa-google"></i> Google Form Link <span style="color:#888;font-weight:400;">(optional)</span></label>
            <input class="form-control-custom" type="url" name="googleFormLink"
                   placeholder="https://forms.google.com/...">
        </div>

        <div class="profile-form-actions">
            <button type="submit" class="btn-custom">
                <i class="fa-solid fa-paper-plane"></i> Publish Notice
            </button>
            <a href="<%=request.getContextPath()%>/admin/adminDashboard.jsp" class="btn-cancel">
                <i class="fa-solid fa-arrow-left"></i> Back
            </a>
        </div>

    </form>
</div>

<jsp:include page="/includes/footer.jsp" />
