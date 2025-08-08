<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@page import="com.klef.jfsd.sdp.PlacementPortal.model.Admin"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
Admin a = (Admin)session.getAttribute("admin");
if(a==null)
{
	response.sendRedirect("adminsessionfail");
	return;
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 0;
            display: flex;
			align: center;
        }

        .dashboard {
            width: 85%;
            padding: 20px;
            margin: 0 auto;
        }

        .card-layout {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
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
    <%@include file="adminnavbar.jsp" %>

    <div class="dashboard">
        <h2>.   .   .   .    Welcome Admin</h2>
        <div class="card-layout">
            <!-- Employees -->
            <div class="card">
                <img src="resources/images/empicon.png" alt="Employees">
                <h3>Employees</h3>
                <p>8</p>
            </div>
            
            <!-- Students -->
            <div class="card">
                <img src="resources/images/studenticon.png" alt="Students">
                <h3>Students</h3>
                <p>15</p>
            </div>
            
            <!-- Placement Officers -->
            <div class="card">
                <img src="resources/images/empicon.png" alt="Placement Officers">
                <h3>Placement Officers</h3>
                <p>7</p>
            </div>
            
            <!-- Total Applications -->
            <div class="card">
                <img src="resources/images/applicationicon.png" alt="Applications">
                <h3>Total Applications</h3>
                <p>7</p>
            </div>
            
            <!-- Accepted Applications -->
            <div class="card">
                <img src="resources/images/jobicon.png" alt="Accepted Applications">
                <h3>Accepted</h3>
                <p>3</p>
            </div>
            
            <!-- Rejected Applications -->
            <div class="card">
                <img src="resources/images/rejecticon.png" alt="Rejected Applications">
                <h3>Rejected</h3>
                <p>2</p>
            </div>
            
            <!-- Pending Applications -->
            <div class="card">
                <img src="resources/images/pendingicon.png" alt="Pending Applications">
                <h3>Pending</h3>
                <p>3</p>
            </div>
            
            <!-- Total Companies -->
            <div class="card">
                <img src="resources/images/comicon.png" alt="Companies">
                <h3>Registered Companies</h3>
                <p>5</p>
            </div>
        </div>
    </div>
</body>
</html>