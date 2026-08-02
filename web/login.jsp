<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <title>Login | SCSIT Placement Portal</title>
</head>
<body class="auth-body">

<div class="auth-wrapper">

    <!-- Branding -->
    <div class="auth-brand">
        <img src="<%=request.getContextPath()%>/images/scsit_logo.png" alt="SCSIT Logo" class="auth-logo">
        <h1>SCSIT Placement Portal</h1>
        <p>School of Computer Science &amp; Information Technology</p>
    </div>

    <!-- Card -->
    <div class="auth-card">
        <h2 class="auth-card-title">Welcome Back</h2>
        <p class="auth-card-subtitle">Sign in to your account</p>

        <%
            String error = (String) request.getAttribute("error");
            if (error != null && !error.isEmpty()) {
        %>
        <div class="alert-custom alert-danger">
            <i class="fa-solid fa-circle-exclamation"></i> <%= error %>
        </div>
        <% } %>

        <form action="<%=request.getContextPath()%>/LoginServlet" method="post">

            <div class="form-group">
                <label><i class="fa-solid fa-envelope"></i> Email Address</label>
                <input class="form-control-custom" type="email" name="email"
                       placeholder="Enter your email" required autofocus>
            </div>

            <div class="form-group">
                <label><i class="fa-solid fa-lock"></i> Password</label>
                <div class="auth-password-wrapper">
                    <input class="form-control-custom" type="password" name="password"
       id="loginPassword" placeholder="Enter your password" required autocomplete="current-password">
                    <button type="button" class="auth-toggle-password" onclick="togglePassword('loginPassword', this)">
                        <i class="fa-solid fa-eye"></i>
                    </button>
                </div>
            </div>

            <div class="auth-forgot">
                <a href="<%=request.getContextPath()%>/forgotPassword.jsp">Forgot password?</a>
            </div>

            <button type="submit" class="btn-custom auth-submit-btn">
                Sign In <i class="fa-solid fa-arrow-right-to-bracket"></i>
            </button>

        </form>

        <div class="auth-divider"><span>New to the portal?</span></div>

        <a href="<%=request.getContextPath()%>/register.jsp" class="auth-secondary-btn">
            <i class="fa-solid fa-user-plus"></i> Create New Account
        </a>
    </div>

    <p class="auth-footer-note">&copy; 2026 SCSIT, Devi Ahilya Vishwavidyalaya, Indore</p>
    <a href="<%=request.getContextPath()%>/admin/adminLogin.jsp" class="admin-login-link">
        <i class="fa-solid fa-shield-halved"></i> Admin Login
    </a>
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
