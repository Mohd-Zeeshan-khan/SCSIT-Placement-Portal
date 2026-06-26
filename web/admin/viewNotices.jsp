<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="dao.NoticeDAO" %>
<%@ page import="model.Notice" %>
<%@ page import="java.util.List" %>
<jsp:include page="/includes/adminHeader.jsp" />

    <title>Manage Notices | Admin</title>

<%
    List<Notice> notices = NoticeDAO.getAllNotices();
%>

<div class="section-title fade-up">
    <h2>Manage Notices</h2>
    <p>View and delete existing placement notices</p>
</div>

<div class="section-header-row mb-20 fade-up">
    <span style="color:#666;"><%= notices != null ? notices.size() : 0 %> notice(s) published</span>
    <a href="<%=request.getContextPath()%>/admin/addNotice.jsp" class="btn-custom" style="display:inline-flex;align-items:center;gap:8px;">
        <i class="fa-solid fa-plus"></i> Add New Notice
    </a>
</div>

<%
    if (notices != null && !notices.isEmpty()) {
%>
<div class="form-card fade-up" style="padding:0;overflow:hidden;">
    <table class="table-custom">
        <thead>
            <tr>
                <th style="width:50px;">#</th>
                <th>Title</th>
                <th>Description</th>
                <th style="width:130px;">Apply Link</th>
                <th style="width:100px;text-align:center;">Action</th>
            </tr>
        </thead>
        <tbody>
            <%
                int i = 1;
                for (Notice notice : notices) {
                    boolean hasLink = notice.getGoogleFormLink() != null
                            && !notice.getGoogleFormLink().trim().isEmpty();
            %>
            <tr>
                <td><%= i++ %></td>
                <td><strong><%= notice.getTitle() %></strong></td>
                <td style="color:#666;font-size:14px;max-width:380px;">
                    <%= notice.getDescription().length() > 120
                        ? notice.getDescription().substring(0, 120) + "..."
                        : notice.getDescription() %>
                </td>
                <td>
                    <% if (hasLink) { %>
                    <a href="<%= notice.getGoogleFormLink() %>" target="_blank" class="link-arrow" style="font-size:13px;">
                        Form <i class="fa-solid fa-arrow-up-right-from-square"></i>
                    </a>
                    <% } else { %>
                    <span style="color:#bbb;font-size:13px;">—</span>
                    <% } %>
                </td>
                <td style="text-align:center;">
                    <a href="<%=request.getContextPath()%>/DeleteNoticeServlet?id=<%= notice.getId() %>"
                       class="admin-delete-btn"
                       onclick="return confirm('Delete this notice?')">
                        <i class="fa-solid fa-trash"></i> Delete
                    </a>
                </td>
            </tr>
            <%
                }
            %>
        </tbody>
    </table>
</div>
<%
    } else {
%>
<div class="empty-state fade-up">
    <i class="fa-solid fa-bullhorn"></i>
    <p>No notices published yet.</p>
</div>
<%
    }
%>

<jsp:include page="/includes/footer.jsp" />
