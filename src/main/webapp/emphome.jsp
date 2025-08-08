<%@page import="com.klef.jfsd.sdp.PlacementPortal.model.Employee"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
Employee e = (Employee)session.getAttribute("employee");
if(e==null)
{
	response.sendRedirect("empsessionfail");
	return;
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Employee Dashboard</title>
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
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
            justify-content: center;
            margin-top: 30px;
            padding-left: 10%;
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
    <%@include file="empnavbar.jsp" %>

    <div class="dashboard">
        <h2>Welcome, <%=e.getName()%></h2>
        <div class="card-layout">
            <!-- Total Job Postings -->
            <div class="card">
                <img src="resources/images/jobicon.png" alt="Job Postings">
                <h3>Job Postings</h3>
                <p>12</p>
            </div>
            
            <!-- Active Job Postings -->
            <div class="card">
                <img src="resources/images/pendingicon.png" alt="Active Job Postings">
                <h3>Active Postings</h3>
                <p>8</p>
            </div>
            
            <!-- Total Applications Received -->
            <div class="card">
                <img src="resources/images/applicationicon.png" alt="Applications Received">
                <h3>Applications Received</h3>
                <p>9</p>
            </div>
            
            <!-- Shortlisted Candidates -->
            <div class="card">
                <img src="resources/images/comicon.png" alt="Shortlisted Candidates">
                <h3>Shortlisted Candidates</h3>
                <p>3</p>
            </div>
        </div>
    </div>
</body>
</html>