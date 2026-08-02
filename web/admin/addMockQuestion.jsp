<%@ page contentType="text/html;charset=UTF-8" %>
<jsp:include page="/includes/adminHeader.jsp" />

    <title>Add Mock Question | Admin</title>

<div class="section-title fade-up">
    <h2>Add Mock Question</h2>
    <p>Add a new question to the placement mock test bank</p>
</div>

<div class="form-card fade-up" style="max-width:800px; margin:0 auto;">

    <% if (request.getParameter("success") != null) { %>
    <div class="alert-custom alert-success mb-20">
        <i class="fa-solid fa-circle-check"></i> Question added successfully.
    </div>
    <% } %>
    <% if (request.getParameter("error") != null) { %>
    <div class="alert-custom alert-danger mb-20">
        <i class="fa-solid fa-circle-exclamation"></i> Failed to add question. Please try again.
    </div>
    <% } %>

    <form action="<%=request.getContextPath()%>/AddMockQuestionServlet" method="post">

        <div class="form-group">
            <label><i class="fa-solid fa-tags"></i> Category</label>
            <select class="form-control-custom" name="category" required>
                <option value="">— Select Subject —</option>
                <option>Java</option>
                <option>DSA</option>
                <option>DBMS</option>
                <option>Operating System</option>
                <option>Computer Networks</option>
                <option>OOPS</option>
                <option>Aptitude</option>
            </select>
        </div>

        <div class="form-group">
            <label><i class="fa-solid fa-circle-question"></i> Question</label>
            <textarea class="form-control-custom" name="question" rows="3"
                      placeholder="Write the question here..." required
                      style="resize:vertical;"></textarea>
        </div>

        <!-- Options in 2x2 grid -->
        <div class="mock-options-admin-grid">
            <div class="form-group">
                <label><i class="fa-solid fa-circle" style="color:#1565c0;font-size:10px;"></i> Option A</label>
                <input class="form-control-custom" type="text" name="option1"
                       placeholder="First option" required>
            </div>
            <div class="form-group">
                <label><i class="fa-solid fa-circle" style="color:#1565c0;font-size:10px;"></i> Option B</label>
                <input class="form-control-custom" type="text" name="option2"
                       placeholder="Second option" required>
            </div>
            <div class="form-group">
                <label><i class="fa-solid fa-circle" style="color:#1565c0;font-size:10px;"></i> Option C</label>
                <input class="form-control-custom" type="text" name="option3"
                       placeholder="Third option" required>
            </div>
            <div class="form-group">
                <label><i class="fa-solid fa-circle" style="color:#1565c0;font-size:10px;"></i> Option D</label>
                <input class="form-control-custom" type="text" name="option4"
                       placeholder="Fourth option" required>
            </div>
        </div>

        <div class="form-group">
            <label><i class="fa-solid fa-circle-check" style="color:#1e7e34;"></i> Correct Answer</label>
            <input class="form-control-custom" type="text" name="correctAnswer"
                   placeholder="Type the exact correct answer text" required>
        </div>

        <div class="profile-form-actions">
            <button type="submit" class="btn-custom">
                <i class="fa-solid fa-plus"></i> Add Question
            </button>
            <a href="<%=request.getContextPath()%>/admin/adminDashboard.jsp" class="btn-cancel">
                <i class="fa-solid fa-arrow-left"></i> Back
            </a>
        </div>

    </form>
</div>
              

<jsp:include page="/includes/footer.jsp" />
