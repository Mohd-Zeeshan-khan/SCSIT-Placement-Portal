package controller;

import dao.StudentDAO;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/ResetPasswordServlet")
public class ResetPasswordServlet extends HttpServlet {

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String password        = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        // ── passwords don't match ──────────────────────────────────────
        if (!password.equals(confirmPassword)) {
            // forward back to resetPassword.jsp with error attribute
            request.setAttribute("error", "Passwords do not match. Please try again.");
            try {
                request.getRequestDispatcher("/resetPassword.jsp")
                       .forward(request, response);
            } catch (ServletException e) {
                throw new IOException(e);
            }
            return;
        }

        // ── attempt DB update ──────────────────────────────────────────
        HttpSession session = request.getSession();
        String email        = (String) session.getAttribute("resetEmail");

        StudentDAO dao = new StudentDAO();
        boolean status = dao.updatePassword(email, password);

        String ctx = request.getContextPath();

        if (status) {
            session.removeAttribute("resetEmail");
            sendPage(response, ctx, true);
        } else {
            sendPage(response, ctx, false);
        }
    }

    // ── writes a complete, themed result page ──────────────────────────
    private void sendPage(HttpServletResponse response,
                          String ctx,
                          boolean success) throws IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String icon    = success ? "fa-circle-check"     : "fa-circle-exclamation";
        String color   = success ? "#1e7e34"             : "#c62828";
        String bg      = success ? "#eafaf1"             : "#fdecea";
        String heading = success ? "Password Reset Successful!" : "Password Reset Failed";
        String msg     = success
                ? "Your password has been updated successfully. You can now log in with your new password."
                : "Something went wrong while resetting your password. Please try again.";

        out.println("<!DOCTYPE html>");
        out.println("<html lang='en'>");
        out.println("<head>");
        out.println("<meta charset='UTF-8'>");
        out.println("<meta name='viewport' content='width=device-width,initial-scale=1.0'>");
        out.println("<title>" + (success ? "Password Reset Successful" : "Reset Failed") + " | SCSIT</title>");
        out.println("<link rel='stylesheet' href='" + ctx + "/css/style.css'>");
        out.println("<link rel='stylesheet' href='https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css'>");
        out.println("</head>");
        out.println("<body class='auth-body'>");
        out.println("<div class='auth-wrapper'>");

        // result card
        out.println("<div class='auth-card' style='text-align:center;padding:45px 35px;'>");
        out.println("  <div style='width:80px;height:80px;border-radius:50%;background:" + bg + ";");
        out.println("       color:" + color + ";display:flex;align-items:center;justify-content:center;");
        out.println("       font-size:36px;margin:0 auto 22px;'>");
        out.println("    <i class='fa-solid " + icon + "'></i>");
        out.println("  </div>");
        out.println("  <h2 style='color:" + color + ";font-size:22px;margin-bottom:12px;'>" + heading + "</h2>");
        out.println("  <p style='color:#666;line-height:1.7;margin-bottom:28px;font-size:15px;'>" + msg + "</p>");

        if (success) {
            out.println("  <a href='" + ctx + "/login.jsp'");
            out.println("     style='display:inline-flex;align-items:center;gap:8px;background:#0d47a1;");
            out.println("            color:white;padding:12px 28px;border-radius:8px;font-weight:600;");
            out.println("            text-decoration:none;font-size:15px;'>");
            out.println("    <i class='fa-solid fa-arrow-right-to-bracket'></i> Login Now");
            out.println("  </a>");
        } else {
            out.println("  <a href='" + ctx + "/forgotPassword.jsp'");
            out.println("     style='display:inline-flex;align-items:center;gap:8px;background:#0d47a1;");
            out.println("            color:white;padding:12px 28px;border-radius:8px;font-weight:600;");
            out.println("            text-decoration:none;font-size:15px;'>");
            out.println("    <i class='fa-solid fa-rotate-right'></i> Try Again");
            out.println("  </a>");
        }

        out.println("</div>");
        out.println("<p class='auth-footer-note'>&copy; 2026 SCSIT, Devi Ahilya Vishwavidyalaya, Indore</p>");
        out.println("</div>");
        out.println("</body></html>");
    }
}
