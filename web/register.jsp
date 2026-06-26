<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <title>Register | SCSIT Placement Portal</title>
</head>
<body class="auth-body">

<div class="auth-wrapper auth-wrapper-wide">

    <!-- Branding -->
    <div class="auth-brand">
        <img src="<%=request.getContextPath()%>/images/scsit_logo.png" alt="SCSIT Logo" class="auth-logo">
        <h1>SCSIT Placement Portal</h1>
        <p>School of Computer Science &amp; Information Technology</p>
    </div>

    <!-- Card -->
    <div class="auth-card">
        <h2 class="auth-card-title">Create Account</h2>
        <p class="auth-card-subtitle">Join the SCSIT Placement Portal</p>

        <%
            String error = (String) request.getAttribute("error");
            if (error != null && !error.isEmpty()) {
        %>
        <div class="alert-custom alert-danger">
            <i class="fa-solid fa-circle-exclamation"></i> <%= error %>
        </div>
        <% } %>

        <form action="<%=request.getContextPath()%>/RegisterServlet" method="post">

            <div class="auth-two-col">
                <div class="form-group">
                    <label><i class="fa-solid fa-user"></i> Full Name</label>
                    <input class="form-control-custom" type="text" name="name"
                           placeholder="Your full name" required autofocus>
                </div>
                <div class="form-group">
                    <label><i class="fa-solid fa-envelope"></i> Email Address</label>
                    <input class="form-control-custom" type="email" name="email"
                           placeholder="Your email address" required>
                </div>
            </div>

            <div class="auth-two-col">
                <div class="form-group">
                    <label><i class="fa-solid fa-lock"></i> Password</label>
                    <div class="auth-password-wrapper">
                        <input class="form-control-custom" type="password" name="password"
                               id="regPassword" placeholder="Create a password" required>
                        <button type="button" class="auth-toggle-password" onclick="togglePassword('regPassword', this)">
                            <i class="fa-solid fa-eye"></i>
                        </button>
                    </div>
                </div>
                <div class="form-group">
                    <label><i class="fa-solid fa-graduation-cap"></i> Course</label>
                    <input class="form-control-custom" type="text" name="course"
                           placeholder="e.g. MCA, BCA, M.Sc.">
                </div>
            </div>

            <div class="auth-two-col">
                <div class="form-group">
                    <label><i class="fa-solid fa-phone"></i> Phone Number</label>
                    <input class="form-control-custom" type="text" name="phone"
                           placeholder="10-digit phone number">
                </div>
                <div class="form-group">
                    <label><i class="fa-solid fa-code"></i> Skills</label>
                    <input class="form-control-custom" type="text" name="skills"
                           placeholder="e.g. Java, Python, SQL">
                </div>
            </div>

            <div class="auth-two-col">
                <div class="form-group">
                    <label><i class="fa-brands fa-linkedin"></i> LinkedIn URL</label>
                    <input class="form-control-custom" type="url" name="linkedin"
                           placeholder="https://linkedin.com/in/...">
                </div>
                <div class="form-group">
                    <label><i class="fa-brands fa-github"></i> GitHub URL</label>
                    <input class="form-control-custom" type="url" name="github"
                           placeholder="https://github.com/...">
                </div>
            </div>

            <button type="submit" class="btn-custom auth-submit-btn">
                Create Account <i class="fa-solid fa-user-plus"></i>
            </button>

        </form>

        <div class="auth-divider"><span>Already have an account?</span></div>

        <a href="<%=request.getContextPath()%>/login.jsp" class="auth-secondary-btn">
            <i class="fa-solid fa-arrow-right-to-bracket"></i> Sign In Instead
        </a>
    </div>

    <p class="auth-footer-note">&copy; 2026 SCSIT, Devi Ahilya Vishwavidyalaya, Indore</p>
</div>

<script>
    function togglePassword(inputId, btn) {
        var input = document.getElementById(inputId);
        var icon = btn.querySelector('i');
        if (input.type === 'password') {
            input.type = 'text';
            icon.classList.replace('fa-eye', 'fa-eye-slash');
        } else {
            input.type = 'password';
            icon.classList.replace('fa-eye-slash', 'fa-eye');
        }
    }
</script>

</body>
</html>
