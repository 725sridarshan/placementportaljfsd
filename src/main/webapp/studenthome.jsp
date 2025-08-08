<%@page import="com.klef.jfsd.sdp.PlacementPortal.model.Student"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
Student s = (Student)session.getAttribute("student");
if(s==null)
{
	response.sendRedirect("studentsessionfail");
	return;
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 0;
            display: flex;
        }

        .dashboard {
            width: 85%;
            padding: 20px;
            margin: 0 auto;
        }

        .card-layout {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
            justify-content: center;
            margin-top: 30px;
        }

        .card {
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.2);
            padding: 20px;
            text-align: center;
            transition: transform 0.3s;
        }

        .card:hover {
            transform: scale(1.05);
        }

        .card img {
            width: 50px;
            height: 50px;
            margin-bottom: 10px;
        }

        .card h3 {
            margin: 0;
            font-size: 20px;
            color: #007bff;
        }

        .card p {
            font-size: 24px;
            color: #555;
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <%@include file="studentnavbar.jsp" %>

    <div class="dashboard">
        <h2>Welcome, <%=s.getName()%></h2>
        <div class="card-layout">
            <!-- Available Jobs -->
            <div class="card">
                <img src="resources/images/jobicon.png" alt="Available Jobs">
                <h3>Available Jobs</h3>
                <p>12</p>
            </div>
            
            <!-- Applied Jobs -->
            <div class="card">
                <img src="resources/images/appliedicon.png" alt="Applied Jobs">
                <h3>Applied Jobs</h3>
                <p>5</p>
            </div>
            
            <!-- Pending Applications -->
            <div class="card">
                <img src="resources/images/pendingicon.png" alt="Pending Applications">
                <h3>Pending Applications</h3>
                <p>3</p>
            </div>
            
            <!-- Accepted Jobs -->
            <div class="card">
                <img src="resources/images/comicon.png" alt="Accepted Jobs">
                <h3>Accepted Jobs</h3>
                <p>1</p>
            </div>
            
            <!-- Rejected Jobs -->
            <div class="card">
                <img src="resources/images/rejecticon.png" alt="Rejected Jobs">
                <h3>Rejected Jobs</h3>
                <p>2</p>
            </div>
        </div>
    </div>
</body>
</html>