<%@ page import="java.util.*" %>
<%@ page import="model.Resource" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%!
    // Maps a category name to a Font Awesome icon by keyword match.
    // Falls back to a generic book icon for unrecognized categories,
    // so new categories added in the DB never break the UI.
    private String iconForCategory(String category) {
        if (category == null) return "fa-book";
        String c = category.toLowerCase();
        if (c.contains("aptitude") || c.contains("quant") || c.contains("math")) return "fa-calculator";
        if (c.contains("technical") || c.contains("coding") || c.contains("dsa") || c.contains("programming")) return "fa-code";
        if (c.contains("interview")) return "fa-comments";
        if (c.contains("hr") || c.contains("soft skill") || c.contains("communication")) return "fa-handshake";
        if (c.contains("resume") || c.contains("cv")) return "fa-file-lines";
        if (c.contains("resource") || c.contains("general")) return "fa-folder-open";
        return "fa-book";
    }
%>
<%
    List<Resource> resources = (List<Resource>) request.getAttribute("resources");
    Map<String, List<Resource>> grouped = new LinkedHashMap<>();
    if (resources != null) {
        for (Resource r : resources) {
            if (!grouped.containsKey(r.getCategory())) {
                grouped.put(r.getCategory(), new ArrayList<Resource>());
            }
            grouped.get(r.getCategory()).add(r);
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <title>Preparation Hub | SCSIT Placement Portal</title>
</head>
<body>

<jsp:include page="/includes/header.jsp" />

<div class="section-title fade-up">
    <h2>Placement Preparation Hub</h2>
    <h4>Curated resources to help you ace your placements</h4>
</div>

<%
    if (!grouped.isEmpty()) {
%>
<div class="prep-grid">
    <%
        for (String category : grouped.keySet()) {
            String icon = iconForCategory(category);
    %>
    <div class="prep-category-card fade-up">
        <div class="prep-category-header">
            <div class="prep-category-icon"><i class="fa-solid <%= icon %>"></i></div>
            <h4><%= category %></h4>
        </div>

        <ul class="prep-resource-list">
            <%
                for (Resource r : grouped.get(category)) {
            %>
            <li>
                <span><i class="fa-solid fa-circle-dot"></i> <%= r.getTitle() %></span>
                <a href="<%= r.getResourceLink() %>" target="_blank" rel="noopener" class="prep-open-btn">
                    Open <i class="fa-solid fa-arrow-up-right-from-square"></i>
                </a>
            </li>
            <%
                }
            %>
        </ul>
    </div>
    <%
        }
    %>
</div>
<%
    } else {
%>
<div class="empty-state fade-up">
    <i class="fa-solid fa-book-open"></i>
    <p>No preparation resources available right now.</p>
</div>
<%
    }
%>

<jsp:include page="/includes/footer.jsp" />

</body>
</html>
