<%@page import="com.klef.jfsd.sdp.PlacementPortal.model.PlacementOfficer"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
PlacementOfficer po = (PlacementOfficer) session.getAttribute("placementOfficer");
if (po == null) {
    response.sendRedirect("posessionfail");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Placement Officer Dashboard</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 0;
            display: flex;
            align: center;
        }

        /* Dashboard Content */
        .dashboard {
            width: 75%;
            padding: 20px;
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
        }

        .card img {
            width: 50px;
            height: 50px;
            margin-bottom: 5px;
        }

        .card h3 {
            margin: 0;
            font-size: 20px;
            color: #007bff;
        }

        .card p {
            font-size: 24px;
            color: #555;
        }
    </style>
</head>
<body>
    <jsp:include page="ponavbar.jsp" />

    <div class="dashboard">
        <h2>Welcome, <%= po.getName() %></h2>
        <div class="card-layout">
            <!-- Number of Students -->
            <div class="card">
                <img src="resources/images/studenticon.png" alt="Students">
                <h3>12</h3>
                <p>Total Students</p>
            </div>
            <!-- Number of Job Applications -->
            <div class="card">
                <img src="resources/images/applicationicon.png" alt="Job Applications">
                <h3>5</h3>
                <p>Job Applications</p>
            </div>
            <!-- Number of Employees -->
            <div class="card">
                <img src="resources/images/empicon.png" alt="Employees">
                <h3>7</h3>
                <p>Total Employees</p>
            </div>
            <!-- Number of Students Applied -->
            <div class="card">
                <img src="resources/images/appliedicon.png" alt="Students Applied">
                <h3>8</h3>
                <p>Students Applied</p>
            </div>
            <!-- Number of Students Rejected -->
            <div class="card">
                <img src="resources/images/rejecticon.png" alt="Students Rejected">
                <h3>6</h3>
                <p>Students Rejected</p>
            </div>
            <!-- Number of Pending Applications -->
            <div class="card">
                <img src="resources/images/pendingicon.png" alt="Pending Applications">
                <h3>4</h3>
                <p>Pending Applications</p>
            </div>
        </div>
    </div>
</body>
</html>
