<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <title>Verify OTP | SCSIT Placement Portal</title>
</head>
<body class="auth-body">

<div class="auth-wrapper">

    <div class="auth-brand">
        <div class="auth-brand-icon">
            <i class="fa-solid fa-shield-halved"></i>
        </div>
        <h1>Verify OTP</h1>
        <p>Enter the one-time password sent to your email</p>
    </div>

    <div class="auth-card">
        <h2 class="auth-card-title">Enter OTP</h2>
        <p class="auth-card-subtitle">Check your inbox and enter the code below</p>

        <%
            String error = (String) request.getAttribute("error");
            if (error != null && !error.isEmpty()) {
        %>
        <div class="alert-custom alert-danger mb-20">
            <i class="fa-solid fa-circle-exclamation"></i> <%= error %>
        </div>
        <% } %>

        <form action="<%=request.getContextPath()%>/VerifyOtpServlet" method="post">
            <div class="form-group">
                <label><i class="fa-solid fa-key"></i> One-Time Password</label>
                <input class="form-control-custom otp-input" type="text" name="otp"
                       placeholder="Enter OTP" maxlength="6"
                       autocomplete="one-time-code" required autofocus>
            </div>

            <button type="submit" class="btn-custom auth-submit-btn">
                <i class="fa-solid fa-circle-check"></i> Verify OTP
            </button>
        </form>

        <div class="auth-divider"><span>Didn't receive the OTP?</span></div>

        <a href="<%=request.getContextPath()%>/forgotPassword.jsp" class="auth-secondary-btn">
            <i class="fa-solid fa-rotate-right"></i> Resend OTP
        </a>
    </div>

    <p class="auth-footer-note">&copy; 2026 SCSIT, Devi Ahilya Vishwavidyalaya, Indore</p>
</div>

</body>
</html>
