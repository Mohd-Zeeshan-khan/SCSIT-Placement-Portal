<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <title>Forgot Password | SCSIT Placement Portal</title>
</head>
<body class="auth-body">

<div class="auth-wrapper">

    <div class="auth-brand">
        <div class="auth-brand-icon">
            <i class="fa-solid fa-lock-open"></i>
        </div>
        <h1>Forgot Password?</h1>
        <p>Enter your registered email to receive an OTP</p>
    </div>

    <div class="auth-card">
        <h2 class="auth-card-title">Reset Password</h2>
        <p class="auth-card-subtitle">We'll send a one-time password to your email</p>

        <%
            String error = (String) request.getAttribute("error");
            String success = (String) request.getAttribute("success");
            if (error != null && !error.isEmpty()) {
        %>
        <div class="alert-custom alert-danger mb-20">
            <i class="fa-solid fa-circle-exclamation"></i> <%= error %>
        </div>
        <% } %>
        <% if (success != null && !success.isEmpty()) { %>
        <div class="alert-custom alert-success mb-20">
            <i class="fa-solid fa-circle-check"></i> <%= success %>
        </div>
        <% } %>

        <form action="<%=request.getContextPath()%>/ForgotPasswordServlet" method="post">
            <div class="form-group">
                <label><i class="fa-solid fa-envelope"></i> Registered Email</label>
                <input class="form-control-custom" type="email" name="email"
                       placeholder="Enter your registered email" required autofocus>
            </div>

            <button type="submit" class="btn-custom auth-submit-btn">
                <i class="fa-solid fa-paper-plane"></i> Send OTP
            </button>
        </form>

        <div class="auth-divider"><span>Remember your password?</span></div>

        <a href="<%=request.getContextPath()%>/login.jsp" class="auth-secondary-btn">
            <i class="fa-solid fa-arrow-left"></i> Back to Login
        </a>
    </div>

    <p class="auth-footer-note">&copy; 2026 SCSIT, Devi Ahilya Vishwavidyalaya, Indore</p>
</div>

</body>
</html>
