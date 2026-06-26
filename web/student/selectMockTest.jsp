<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <title>Mock Test | SCSIT Placement Portal</title>
</head>
<body>

<jsp:include page="/includes/header.jsp" />

<div class="section-title fade-up">
    <h2>Placement Mock Test</h2>
    <p>Choose a subject to begin practicing</p>
</div>

<div class="mock-subject-grid">

    <form action="<%=request.getContextPath()%>/StartMockTestServlet" method="post" class="mock-subject-form">
        <input type="hidden" name="category" value="Java">
        <button type="submit" class="mock-subject-card fade-up">
            <div class="mock-subject-icon"><i class="fa-brands fa-java"></i></div>
            <h4>Java</h4>
            <p>Core &amp; OOP concepts</p>
        </button>
    </form>

    <form action="<%=request.getContextPath()%>/StartMockTestServlet" method="post" class="mock-subject-form">
        <input type="hidden" name="category" value="DSA">
        <button type="submit" class="mock-subject-card fade-up">
            <div class="mock-subject-icon"><i class="fa-solid fa-diagram-project"></i></div>
            <h4>DSA</h4>
            <p>Data Structures &amp; Algorithms</p>
        </button>
    </form>

    <form action="<%=request.getContextPath()%>/StartMockTestServlet" method="post" class="mock-subject-form">
        <input type="hidden" name="category" value="DBMS">
        <button type="submit" class="mock-subject-card fade-up">
            <div class="mock-subject-icon"><i class="fa-solid fa-database"></i></div>
            <h4>DBMS</h4>
            <p>Database Management Systems</p>
        </button>
    </form>

    <form action="<%=request.getContextPath()%>/StartMockTestServlet" method="post" class="mock-subject-form">
        <input type="hidden" name="category" value="Operating System">
        <button type="submit" class="mock-subject-card fade-up">
            <div class="mock-subject-icon"><i class="fa-solid fa-microchip"></i></div>
            <h4>Operating System</h4>
            <p>Processes, memory &amp; scheduling</p>
        </button>
    </form>

    <form action="<%=request.getContextPath()%>/StartMockTestServlet" method="post" class="mock-subject-form">
        <input type="hidden" name="category" value="Computer Networks">
        <button type="submit" class="mock-subject-card fade-up">
            <div class="mock-subject-icon"><i class="fa-solid fa-network-wired"></i></div>
            <h4>Computer Networks</h4>
            <p>Protocols &amp; networking basics</p>
        </button>
    </form>

    <form action="<%=request.getContextPath()%>/StartMockTestServlet" method="post" class="mock-subject-form">
        <input type="hidden" name="category" value="OOPS">
        <button type="submit" class="mock-subject-card fade-up">
            <div class="mock-subject-icon"><i class="fa-solid fa-cubes"></i></div>
            <h4>OOPS</h4>
            <p>Object-oriented principles</p>
        </button>
    </form>

    <form action="<%=request.getContextPath()%>/StartMockTestServlet" method="post" class="mock-subject-form">
        <input type="hidden" name="category" value="Aptitude">
        <button type="submit" class="mock-subject-card fade-up">
            <div class="mock-subject-icon"><i class="fa-solid fa-calculator"></i></div>
            <h4>Aptitude</h4>
            <p>Quantitative &amp; logical reasoning</p>
        </button>
    </form>

</div>

<jsp:include page="/includes/footer.jsp" />

</body>
</html>
