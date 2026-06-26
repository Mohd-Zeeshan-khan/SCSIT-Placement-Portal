<%@ page import="java.util.List" %>
<%@ page import="model.MockQuestion" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
    Integer score = (Integer) request.getAttribute("score");
    Integer total = (Integer) request.getAttribute("total");
    List<MockQuestion> wrongQuestions = (List<MockQuestion>) request.getAttribute("wrongQuestions");

    double percentage = (total != null && total > 0) ? (score * 100.0) / total : 0;
    String resultClass;
    String resultIcon;
    String resultMessage;

    if (percentage >= 80) {
        resultClass = "mock-result-excellent";
        resultIcon = "fa-trophy";
        resultMessage = "Excellent Performance!";
    } else if (percentage >= 60) {
        resultClass = "mock-result-good";
        resultIcon = "fa-thumbs-up";
        resultMessage = "Good Job! Keep Practicing.";
    } else {
        resultClass = "mock-result-needs-work";
        resultIcon = "fa-circle-exclamation";
        resultMessage = "Practice More. You Can Improve!";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <title>Mock Test Result | SCSIT Placement Portal</title>
</head>
<body>

<jsp:include page="/includes/header.jsp" />

<div class="section-title fade-up">
    <h2>Mock Test Result</h2>
    <h5>Here's how you performed</h5>
</div>

<!-- ================= SCORE CARD ================= -->
<div class="mock-score-card fade-up">
    <div class="mock-score-circle">
        <h2><%= score %><span>/<%= total %></span></h2>
        <p>Score</p>
    </div>

    <div class="mock-result-banner <%= resultClass %>">
        <i class="fa-solid <%= resultIcon %>"></i>
        <span><%= resultMessage %></span>
    </div>
</div>

<!-- ================= INCORRECT QUESTIONS ================= -->
<div class="mt-40">
    <div class="section-header-row">
        <h2>Incorrect Questions</h2>
    </div>

    <%
        if (wrongQuestions == null || wrongQuestions.size() == 0) {
    %>
    <div class="alert-custom alert-success fade-up">
        <i class="fa-solid fa-circle-check"></i> Perfect Score! No Incorrect Answers.
    </div>
    <%
        } else {
            for (MockQuestion q : wrongQuestions) {
    %>
    <div class="mock-wrong-card fade-up">
        <p class="mock-wrong-label">Question</p>
        <h5><%= q.getQuestion() %></h5>
        <p class="mock-wrong-label mt-20">Correct Answer</p>
        <p class="mock-correct-answer"><i class="fa-solid fa-circle-check"></i> <%= q.getCorrectAnswer() %></p>
    </div>
    <%
            }
        }
    %>
</div>

<div class="mock-result-actions fade-up">
    <a href="<%=request.getContextPath()%>/student/selectMockTest.jsp" class="btn-custom">
        <i class="fa-solid fa-rotate-right"></i> Take Another Test
    </a>
</div>

<jsp:include page="/includes/footer.jsp" />

</body>
</html>
