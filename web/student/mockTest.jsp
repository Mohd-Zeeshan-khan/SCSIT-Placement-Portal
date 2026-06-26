<%@ page import="java.util.List" %>
<%@ page import="model.MockQuestion" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    List<MockQuestion> questions = (List<MockQuestion>) request.getAttribute("questions");
    String category = (String) request.getAttribute("category");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <title><%= category %> Mock Test | SCSIT Placement Portal</title>
</head>
<body>

<jsp:include page="/includes/header.jsp" />

<div class="section-title fade-up">
    <h2><%= category %> Mock Test</h2>
    <p><%= (questions != null ? questions.size() : 0) %> questions &middot; answer all to submit</p>
</div>

<form action="SubmitMockTestServlet" method="post" id="mockTestForm">

    <%
        int i = 1;
        if (questions != null) {
            for (MockQuestion q : questions) {
    %>
    <div class="mock-question-card fade-up">
        <div class="mock-question-head">
            <span class="mock-question-number">Q<%= i %></span>
            <h5><%= q.getQuestion() %></h5>
        </div>

        <input type="hidden" name="questionId" value="<%= q.getId() %>">

        <div class="mock-options">
            <label class="mock-option">
                <input type="radio" name="answer<%= q.getId() %>" value="<%= q.getOption1() %>" required>
                <span class="mock-option-text"><%= q.getOption1() %></span>
            </label>
            <label class="mock-option">
                <input type="radio" name="answer<%= q.getId() %>" value="<%= q.getOption2() %>">
                <span class="mock-option-text"><%= q.getOption2() %></span>
            </label>
            <label class="mock-option">
                <input type="radio" name="answer<%= q.getId() %>" value="<%= q.getOption3() %>">
                <span class="mock-option-text"><%= q.getOption3() %></span>
            </label>
            <label class="mock-option">
                <input type="radio" name="answer<%= q.getId() %>" value="<%= q.getOption4() %>">
                <span class="mock-option-text"><%= q.getOption4() %></span>
            </label>
        </div>
    </div>
    <%
                i++;
            }
        }
    %>

    <div class="mock-submit-bar fade-up">
        <button type="submit" class="btn-custom mock-submit-btn">
            <i class="fa-solid fa-paper-plane"></i> Submit Test
        </button>
    </div>

</form>

<jsp:include page="/includes/footer.jsp" />

</body>
</html>
