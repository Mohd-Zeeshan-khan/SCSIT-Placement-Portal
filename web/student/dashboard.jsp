<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page session="true"%>
<%
String user=(String)session.getAttribute("user");

if(user==null){
response.sendRedirect("../login.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard</title>

    <style>
        body{
            margin:0;
            font-family: Arial, sans-serif;
            background:#f4f6f9;
        }

        .navbar{
            background:#002147;
            color:white;
            padding:15px;
            font-size:22px;
            font-weight:bold;
        }

        .container{
            display:flex;
        }

        .sidebar{
            width:220px;
            background:#0d2c54;
            height:100vh;
            padding-top:20px;
        }

        .sidebar a{
            display:block;
            color:white;
            padding:15px;
            text-decoration:none;
        }

        .sidebar a:hover{
            background:#163d6b;
        }

        .content{
            flex:1;
            padding:30px;
        }

        .card{
            background:white;
            padding:20px;
            border-radius:10px;
            box-shadow:0 0 10px rgba(0,0,0,0.1);
        }
    </style>

</head>

<body>

<div class="navbar">
    SCSIT Placement Portal
</div>

<div class="container">

    <div class="sidebar">
        <a href="#">Dashboard</a>
        <a href="profile.jsp">Profile</a>
        <a href="#">Jobs</a>
        <a href="notices.jsp">Notices</a>
        <a href="jobs.jsp">Search Jobs</a>
        <a href="../LogoutServlet">Logout</a>
    </div>

    <div class="content">

        <div class="card">
            <h2>Welcome <%= user %></h2>

            <p>
                Login Successful 🎉
            </p>

            <p>
                Welcome to SCSIT Placement Portal.
            </p>
        </div>

    </div>

</div>

</body>
</html>