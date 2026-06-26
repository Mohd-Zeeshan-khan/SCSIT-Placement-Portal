<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <title>Placement Statistics | SCSIT Placement Portal</title>
</head>
<body>

<jsp:include page="/includes/header.jsp" />

<div class="section-title fade-up">
    <h2>Placement Statistics</h2>
    <p>Our recruiters, our students, and our track record</p>
</div>

<!-- ================= ABOUT PLACEMENTS + QUICK LINKS ================= -->
<div class="placement-about-grid fade-up">
    <div class="portal-card">
        <h2>Why Recruit Our Students?</h2>
        <p>
            Warm greetings on behalf of the School of Computer Science &amp; IT, Devi Ahilya University,
            Indore. Established in 1986, the School has endeavored into promoting technical education and
            research in the fast-growing branches of Computer Science and Information Technology. We are a
            University Teaching Department under DAVV with a goal to produce computer science specialists
            who can meet global challenges.
        </p>
        <p class="mt-20">
            Our teaching-learning process focuses on building analytical, problem-solving, and communication
            skills. Theory is complemented by practicals and live projects — many carried out for local
            entrepreneurs and reputed organizations like RR-CAT Indore, the Soybean Research Center, DRDO,
            NTPC, C-DAC, ST Microelectronics, and ISRO. We regularly organize skill-development workshops and
            seminars to keep students industry-ready, and our alumni now serve in top companies worldwide.
        </p>
    </div>

    <div class="form-card">
        <h3 class="text-primary mb-20">Quick Links</h3>
        <ul class="quick-links-list">
            <li><a href="#about" class="link-arrow"><i class="fa-solid fa-link"></i> About Placements</a></li>
            <li><a href="<%=request.getContextPath()%>/student/jobs.jsp" class="link-arrow"><i class="fa-solid fa-link"></i> Available Jobs</a></li>
            <li><a href="#past-students" class="link-arrow"><i class="fa-solid fa-link"></i> Past Students</a></li>
            <li><a href="#placement-faculty" class="link-arrow"><i class="fa-solid fa-link"></i> Placement Faculty</a></li>
            <li><a href="#past-companies" class="link-arrow"><i class="fa-solid fa-link"></i> Past Companies</a></li>
        </ul>
    </div>
</div>

<!-- ================= PLACEMENT FACULTY ================= -->
<div class="stats-section" id="placement-faculty">
    <div class="section-title">
        <h2>Placement Faculty</h2>
    </div>
    <div class="faculty-grid">
        <div class="faculty-card fade-up">
            <img src="https://scs.dauniv.ac.in/images/facultyimg/shraddha.jpg" alt="Shraddha Masih">
            <a href="https://scs.dauniv.ac.in/s_masih.php" target="_blank"><h4>Dr. Shraddha Masih</h4></a>
        </div>
        <div class="faculty-card fade-up">
             <img src="https://scs.dauniv.ac.in/images/facultyimg/ca.jpg" alt="Chetan Awasthi">
             <a href="https://scs.dauniv.ac.in/Chetan_Awasthi.php" target="_blank"><h4>Chetan Awasthi</h4></a>
        </div>
        <div class="faculty-card fade-up">
            <img src="https://scs.dauniv.ac.in/images/facultyimg/Megha_pics.jpeg" alt="Megha Patidar">
            <a href="https://scs.dauniv.ac.in/Megha-Patidar.php" target="_blank"><h4>Ms. Megha Patidar</h4></a>
        </div>
    </div>
</div>

<!-- ================= PLACED STUDENTS MARQUEE ================= -->
<div class="stats-section" id="past-students">
    <div class="section-title">
        <h2>Placements 2024</h2>
    </div>
    <div class="marquee-track">
        <div class="marquee-content">
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Shruti%20Solanki-Dice.jpg" alt="Shruti Solanki"><h5>Shruti Solanki</h5><p>DICE</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Chanchala%20Mukati-SafeSend.jpg" alt="Chanchal Mukati"><h5>Chanchal Mukati</h5><p>SafeSend</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Gautam%20Parmar-Infosys.png" alt="Gautam Parmar"><h5>Gautam Parmar</h5><p>Infosys</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Garima%20Savdekar-NucleusTeq.jpg" alt="Garima Savdekar"><h5>Garima Savdekar</h5><p>NucleusTeq</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Manvi%20Molpariya-Cognam.jpg" alt="Manvi Pariya"><h5>Manvi Pariya</h5><p>Cognam</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Sakshi%20Jain-Accenture.jpg" alt="Sakshi Jain"><h5>Sakshi Jain</h5><p>Accenture</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Samiksha%20Patel-FICO.jpg" alt="Samiksha Patel"><h5>Samiksha Patel</h5><p>FICO</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Ayushi%20Pawar-Accenture.png" alt="Ayushi Patel"><h5>Ayushi Patel</h5><p>Accenture</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Rajveer%20Choudhary-Infosys.jpg" alt="Rajveer Choudhary"><h5>Rajveer Choudhary</h5><p>Infosys</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Rohit%20Kumar-Infosys.png" alt="Rohit Kumar"><h5>Rohit Kumar</h5><p>Infosys</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Akanksha%20Singh-Accenture.jpg" alt="Akansha Singh"><h5>Akansha Singh</h5><p>Accenture</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Anjali%20Vishwakarma-Infosys.jpg" alt="Anjali Vishwakarma"><h5>Anjali Vishwakarma</h5><p>Infosys</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Disha%20Jadhav-FICO.jpg" alt="Disha Jadhav"><h5>Disha Jadhav</h5><p>FICO</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Aryan%20Shinde-Infosys.jpg" alt="Aryan Shinde"><h5>Aryan Shinde</h5><p>Infosys</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Skandh%20Jadon-Accenture.jpeg" alt="Skandh Jadon"><h5>Skandh Jadon</h5><p>Accenture</p></div>
        </div>
<!--         duplicate set for seamless loop 
        <div class="marquee-content" aria-hidden="true">
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Shruti%20Solanki-Dice.jpg" alt=""><h5>Shruti Solanki</h5><p>DICE</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Chanchala%20Mukati-SafeSend.jpg" alt=""><h5>Chanchal Mukati</h5><p>SafeSend</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Gautam%20Parmar-Infosys.png" alt=""><h5>Gautam Parmar</h5><p>Infosys</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Garima%20Savdekar-NucleusTeq.jpg" alt=""><h5>Garima Savdekar</h5><p>NucleusTeq</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Manvi%20Molpariya-Cognam.jpg" alt=""><h5>Manvi Pariya</h5><p>Cognam</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Sakshi%20Jain-Accenture.jpg" alt=""><h5>Sakshi Jain</h5><p>Accenture</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Samiksha%20Patel-FICO.jpg" alt=""><h5>Samiksha Patel</h5><p>FICO</p></div>
            <div class="student-tile"><img src="https://scs.dauniv.ac.in/assets/placements/2021/Ayushi%20Pawar-Accenture.png" alt=""><h5>Ayushi Patel</h5><p>Accenture</p></div>
        </div>-->
    </div>
</div>

<!-- ================= RECRUITER LOGOS MARQUEE ================= -->
<div class="stats-section" id="past-companies">
    <div class="section-title">
        <h2>Our Recruiters &amp; Partners</h2>
    </div>
    <div class="marquee-track logos">
        <div class="marquee-content">
            <div class="logo-tile"><img src="https://images.squarespace-cdn.com/content/v1/5d23ae890b7dee000180ec51/1586367987659-BZ5L8BA1UZBLNVFMATYK/ke17ZwdGBToddI8pDm48kPjg6bM-W17gCtBWJ8Mjp2AUqsxRUqqbr1mOJYKfIPR7LoDQ9mXPOjoJoqy81S2I8N_N4V1vUb5AoIIIbLZhVYwL8IeDg6_3B-BRuF4nNrNcQkVuAT7tdErd0wQFEGFSnBItPiluyZS-UhYJJ6omcW3Y-2_8y8J8iHad74oPUfQWBOqOCHXbC31Z0m-iT7ZRQQ/accenturelogo.png" alt="Accenture"></div>
            <div class="logo-tile"><img src="https://th.bing.com/th/id/OIP.UyBdFlcuer4YmAm7ulw09wHaEd?w=286&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7" alt="Amdocs"></div>
            <div class="logo-tile"><img src="https://th.bing.com/th/id/OIP.-qsHehf9bna9qR0ScEFP7gHaDA?w=322&h=141&c=7&r=0&o=5&dpr=1.3&pid=1.7" alt="Capgemini"></div>
            <div class="logo-tile"><img src="https://th.bing.com/th/id/OIP.FkGNfATWn7VUk0k-Iz-b2QHaGS?w=178&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7" alt="Capillary"></div>
            <div class="logo-tile"><img src="https://th.bing.com/th/id/OIP.oh8AJRR9pjyBjLBdYQWUawAAAA?w=132&h=150&c=7&r=0&o=5&dpr=1.3&pid=1.7" alt="Cleartrail"></div>
            <div class="logo-tile"><img src="https://th.bing.com/th/id/OIP.HTSOAx8rglysCVEcx0RflwHaCa?w=319&h=113&c=7&r=0&o=5&dpr=1.3&pid=1.7" alt="Cognam"></div>
            <div class="logo-tile"><img src="https://th.bing.com/th/id/OIP.cu4eSa20CWvBzOA2dsN3vAHaEK?w=307&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7" alt="Cognizant"></div>
            <div class="logo-tile"><img src="https://th.bing.com/th/id/OIP.ZlzwoB6b_VEZ63CRj4R5qgHaC9?w=313&h=140&c=7&r=0&o=5&dpr=1.3&pid=1.7" alt="Infosys"></div>
            <div class="logo-tile"><img src="https://th.bing.com/th/id/OIP.iz0l2PLYQDTZgy32ELt1UAHaEa?w=297&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7" alt="TCS"></div>
            <div class="logo-tile"><img src="https://th.bing.com/th/id/OIP.R0xPQ7olFtHSdcBssbSI2AHaEK?w=316&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7" alt="Wipro"></div>
            <div class="logo-tile"><img src="https://th.bing.com/th/id/OIP.hRdpi21W-qf50yPPNKsrwQHaHy?w=165&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7" alt="EY"></div>
            <div class="logo-tile"><img src="https://th.bing.com/th/id/OIP.YELsdgeVfV8jDoZz2cTjyQHaCr?w=323&h=126&c=7&r=0&o=5&dpr=1.3&pid=1.7" alt="Fico"></div>
        </div>
<!--        <div class="marquee-content" aria-hidden="true">
            <div class="logo-tile"><img src="https://images.squarespace-cdn.com/content/v1/5d23ae890b7dee000180ec51/1586367987659-BZ5L8BA1UZBLNVFMATYK/ke17ZwdGBToddI8pDm48kPjg6bM-W17gCtBWJ8Mjp2AUqsxRUqqbr1mOJYKfIPR7LoDQ9mXPOjoJoqy81S2I8N_N4V1vUb5AoIIIbLZhVYwL8IeDg6_3B-BRuF4nNrNcQkVuAT7tdErd0wQFEGFSnBItPiluyZS-UhYJJ6omcW3Y-2_8y8J8iHad74oPUfQWBOqOCHXbC31Z0m-iT7ZRQQ/accenturelogo.png" alt=""></div>
            <div class="logo-tile"><img src="https://th.bing.com/th/id/OIP.UyBdFlcuer4YmAm7ulw09wHaEd?w=286&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7" alt=""></div>
            <div class="logo-tile"><img src="https://th.bing.com/th/id/OIP.-qsHehf9bna9qR0ScEFP7gHaDA?w=322&h=141&c=7&r=0&o=5&dpr=1.3&pid=1.7" alt=""></div>
            <div class="logo-tile"><img src="https://th.bing.com/th/id/OIP.FkGNfATWn7VUk0k-Iz-b2QHaGS?w=178&h=180&c=7&r=0&o=5&dpr=1.3&pid=1.7" alt=""></div>
            <div class="logo-tile"><img src="https://th.bing.com/th/id/OIP.oh8AJRR9pjyBjLBdYQWUawAAAA?w=132&h=150&c=7&r=0&o=5&dpr=1.3&pid=1.7" alt=""></div>
            <div class="logo-tile"><img src="https://th.bing.com/th/id/OIP.HTSOAx8rglysCVEcx0RflwHaCa?w=319&h=113&c=7&r=0&o=5&dpr=1.3&pid=1.7" alt=""></div>
        </div>-->
    </div>
</div>

<!-- ================= YEARLY PLACEMENT REPORTS ================= -->
<div class="stats-section">
    <div class="section-title">
        <h2>Placement Reports by Year</h2>
    </div>
    <div class="year-grid">
        <a href="https://scs.dauniv.ac.in/assets/placements/Placement-2024-25.pdf" target="_blank" class="year-card fade-up">
            <i class="fa-solid fa-file-pdf"></i> Placements 2025
        </a>
        <a href="https://scs.dauniv.ac.in/assets/placements/Placement-2024.pdf" target="_blank" class="year-card fade-up">
            <i class="fa-solid fa-file-pdf"></i> Placements 2024
        </a>
        <a href="https://scs.dauniv.ac.in/assets/placements/Placement-2023.pdf" target="_blank" class="year-card fade-up">
            <i class="fa-solid fa-file-pdf"></i> Placements 2023
        </a>
        <a href="https://scs.dauniv.ac.in/assets/placements/Placement-2022.pdf" target="_blank" class="year-card fade-up">
            <i class="fa-solid fa-file-pdf"></i> Placements 2022
        </a>
        <a href="https://scs.dauniv.ac.in/assets/placements/Placement-2021.pdf" target="_blank" class="year-card fade-up">
            <i class="fa-solid fa-file-pdf"></i> Placements 2021
        </a>
        <a href="https://scs.dauniv.ac.in/assets/placements/Placement-2020.pdf" target="_blank" class="year-card fade-up">
            <i class="fa-solid fa-file-pdf"></i> Placements 2020
        </a>
        <a href="https://scs.dauniv.ac.in/assets/placements/placement-2019.pdf" target="_blank" class="year-card fade-up">
            <i class="fa-solid fa-file-pdf"></i> Placements 2019
        </a>
        <a href="https://scs.dauniv.ac.in/assets/placements/Placement-2018.pdf" target="_blank" class="year-card fade-up">
            <i class="fa-solid fa-file-pdf"></i> Placements 2018
        </a>
    </div>
</div>

<jsp:include page="/includes/footer.jsp" />

</body>
</html>
