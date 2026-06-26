<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <title>Reset Password | SCSIT Placement Portal</title>
</head>
<body class="auth-body">

<div class="auth-wrapper">

    <div class="auth-brand">
        <div class="auth-brand-icon">
            <i class="fa-solid fa-lock"></i>
        </div>
        <h1>Reset Password</h1>
        <p>Create a new secure password for your account</p>
    </div>

    <div class="auth-card">
        <h2 class="auth-card-title">New Password</h2>
        <p class="auth-card-subtitle">Must be at least 8 characters</p>

        <%
            String error = (String) request.getAttribute("error");
            if (error != null && !error.isEmpty()) {
        %>
        <div class="alert-custom alert-danger mb-20">
            <i class="fa-solid fa-circle-exclamation"></i> <%= error %>
        </div>
        <% } %>

        <form action="<%=request.getContextPath()%>/ResetPasswordServlet" method="post"
              onsubmit="return checkPasswordMatch()">

            <div class="form-group">
                <label><i class="fa-solid fa-lock"></i> New Password</label>
                <div class="auth-password-wrapper">
                    <input class="form-control-custom" type="password" name="password"
                           id="newPassword" placeholder="Enter new password"
                           minlength="8" required autofocus>
                    <button type="button" class="auth-toggle-password"
                            onclick="togglePassword('newPassword', this)">
                        <i class="fa-solid fa-eye"></i>
                    </button>
                </div>
            </div>

            <div class="form-group">
                <label><i class="fa-solid fa-lock-open"></i> Confirm Password</label>
                <div class="auth-password-wrapper">
                    <input class="form-control-custom" type="password" name="confirmPassword"
                           id="confirmPassword" placeholder="Re-enter new password"
                           minlength="8" required>
                    <button type="button" class="auth-toggle-password"
                            onclick="togglePassword('confirmPassword', this)">
                        <i class="fa-solid fa-eye"></i>
                    </button>
                </div>
                <p id="passwordMismatch" class="auth-field-error" style="display:none;">
                    <i class="fa-solid fa-triangle-exclamation"></i> Passwords do not match.
                </p>
            </div>

            <button type="submit" class="btn-custom auth-submit-btn">
                <i class="fa-solid fa-floppy-disk"></i> Reset Password
            </button>
        </form>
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

    function checkPasswordMatch() {
        var p1 = document.getElementById('newPassword').value;
        var p2 = document.getElementById('confirmPassword').value;
        var msg = document.getElementById('passwordMismatch');
        if (p1 !== p2) {
            msg.style.display = 'flex';
            return false;
        }
        msg.style.display = 'none';
        return true;
    }

    // Live check as user types confirm password
    document.getElementById('confirmPassword').addEventListener('input', function () {
        var p1 = document.getElementById('newPassword').value;
        var msg = document.getElementById('passwordMismatch');
        msg.style.display = (this.value.length > 0 && this.value !== p1) ? 'flex' : 'none';
    });
</script>

</body>
</html>
