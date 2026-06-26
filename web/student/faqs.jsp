<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <title>FAQs | SCSIT Placement Portal</title>
</head>
<body>

<jsp:include page="/includes/header.jsp" />

<div class="section-title fade-up">
    <h2>Frequently Asked Questions</h2>
    <p>Everything you need to know about SCSIT placements</p>
</div>

<div class="faq-list">

    <div class="faq-card fade-up" onclick="toggleFaq(this)">
        <h5><i class="fa-solid fa-circle-question"></i> What is the eligibility criteria for placements?</h5>
        <p class="faq-answer">
            The eligibility criteria vary by company and position. Generally, students need to meet
            specific academic requirements (CGPA, no active backlogs, etc.) set by recruiting companies.
            Detailed eligibility criteria are shared during placement season for each opportunity.
        </p>
    </div>

    <div class="faq-card fade-up" onclick="toggleFaq(this)">
        <h5><i class="fa-solid fa-circle-question"></i> How can I register for campus placements?</h5>
        <p class="faq-answer">
            Students can register through the placement portal provided by the Placement Cell. Make sure
            to complete your profile and upload all necessary documents, including your resume, by the
            registration deadline.
        </p>
    </div>

    <div class="faq-card fade-up" onclick="toggleFaq(this)">
        <h5><i class="fa-solid fa-circle-question"></i> What kind of companies participate in the placement drive?</h5>
        <p class="faq-answer">
            We host a wide range of companies, from multinational corporations to emerging startups,
            across sectors like IT, finance, consulting, manufacturing, and more. Each year, we aim to
            diversify the pool to meet the varied career interests of our students.
        </p>
    </div>

    <div class="faq-card fade-up" onclick="toggleFaq(this)">
        <h5><i class="fa-solid fa-circle-question"></i> How can I prepare for placements?</h5>
        <p class="faq-answer">
            We recommend participating in workshops and mock interviews organized by the Placement Cell,
            studying past placement papers, and practicing common interview questions. Developing technical
            skills relevant to your field and working on real-world projects also significantly enhance
            your employability — our Preparation Hub and Mock Test sections can help with this.
        </p>
    </div>

    <div class="faq-card fade-up" onclick="toggleFaq(this)">
        <h5><i class="fa-solid fa-circle-question"></i> Is there a dress code for placement interviews?</h5>
        <p class="faq-answer">
            Yes, formal business attire is mandatory for all placement interviews and interactions with
            recruiters. This helps in creating a professional impression and aligns with the expectations
            of most companies.
        </p>
    </div>

    <div class="faq-card fade-up" onclick="toggleFaq(this)">
        <h5><i class="fa-solid fa-circle-question"></i> Can I apply for multiple companies during the placement season?</h5>
        <p class="faq-answer">
            Yes, students are encouraged to apply for multiple companies unless otherwise specified by the
            Placement Cell. However, students are required to accept the first offer they receive unless
            specific rules are outlined for additional rounds.
        </p>
    </div>

    <div class="faq-card fade-up" onclick="toggleFaq(this)">
        <h5><i class="fa-solid fa-circle-question"></i> What support does the Placement Cell provide?</h5>
        <p class="faq-answer">
            The Placement Cell provides guidance and support in resume building, interview preparation,
            skill development, and career counseling. We also facilitate campus placements, on-site
            recruitment, and industry interaction sessions.
        </p>
    </div>

    <div class="faq-card fade-up" onclick="toggleFaq(this)">
        <h5><i class="fa-solid fa-circle-question"></i> How are students informed about placement opportunities?</h5>
        <p class="faq-answer">
            All registered students receive updates via email and the placement portal about upcoming
            placement opportunities, application deadlines, and necessary preparations for interviews.
        </p>
    </div>

</div>

<script>
    function toggleFaq(card) {
        var wasOpen = card.classList.contains('open');
        document.querySelectorAll('.faq-card.open').forEach(function (c) {
            c.classList.remove('open');
        });
        if (!wasOpen) {
            card.classList.add('open');
        }
    }
</script>

<jsp:include page="/includes/footer.jsp" />

</body>
</html>
