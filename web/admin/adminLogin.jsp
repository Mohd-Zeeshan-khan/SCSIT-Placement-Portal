<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <title>Admin Login | SCSIT Placement Portal</title>
</head>
<body class="auth-body admin-auth-body">

<div class="auth-wrapper">

    <!-- Branding -->
    <div class="auth-brand">
        <div class="admin-shield-icon">
            <i class="fa-solid fa-shield-halved"></i>
        </div>
        <h1>Admin Portal</h1>
        <p>SCSIT Placement Portal — Restricted Access</p>
    </div>

    <!-- Card -->
    <div class="auth-card">
        <h2 class="auth-card-title">Admin Sign In</h2>
        <p class="auth-card-subtitle">Enter your administrator credentials</p>

        <%
            String error = (String) request.getAttribute("error");
            if (error != null && !error.isEmpty()) {
        %>
        <div class="alert-custom alert-danger">
            <i class="fa-solid fa-circle-exclamation"></i> <%= error %>
        </div>
        <% } %>

        <form action="<%=request.getContextPath()%>/AdminLoginServlet" method="post">

            <div class="form-group">
                <label><i class="fa-solid fa-user-shield"></i> Username</label>
                <input class="form-control-custom" type="text" name="username"
                       placeholder="Enter admin username" required autofocus>
            </div>

            <div class="form-group">
                <label><i class="fa-solid fa-lock"></i> Password</label>
                <div class="auth-password-wrapper">
                    <input class="form-control-custom" type="password" name="password"
                           id="adminPassword" placeholder="Enter admin password" required>
                    <button type="button" class="auth-toggle-password" onclick="togglePassword('adminPassword', this)">
                        <i class="fa-solid fa-eye"></i>
                    </button>
                </div>
            </div>

            <button type="submit" class="btn-custom auth-submit-btn admin-submit-btn">
                <i class="fa-solid fa-shield-halved"></i> Sign In as Admin
            </button>

        </form>

        <div class="auth-divider"><span>Not an admin?</span></div>

        <a href="<%=request.getContextPath()%>/login.jsp" class="auth-secondary-btn">
            <i class="fa-solid fa-user"></i> Student Login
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
