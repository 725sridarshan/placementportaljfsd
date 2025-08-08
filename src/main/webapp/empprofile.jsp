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

<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Home</title>
    <link rel="stylesheet" href="style.css">
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 20px;
        }

        .employee-details {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
            max-width: 1200px;
            margin: 0 auto;
        }

        .detail-card {
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            padding: 20px;
            width: 300px;
            text-align: center;
            transition: transform 0.3s ease;
        }

        .detail-card:hover {
            transform: scale(1.05);
        }

        .detail-card h3 {
            color: #007bff;
            margin-bottom: 10px;
            border-bottom: 2px solid #007bff;
            padding-bottom: 10px;
        }

        .detail-card p {
            margin: 10px 0;
            color: #333;
            font-weight: bold;
        }

        .detail-card .label {
            color: #666;
            font-weight: normal;
            margin-right: 5px;
        }
    </style>
</head>
<body>
    <div align="center">
        <%@include file="empnavbar.jsp" %>
        
        <div class="employee-details">
            <div class="detail-card">
                <h3>Personal Information</h3>
                <p><span class="label">ID:</span> <%=e.getId() %></p>
                <p><span class="label">Name:</span> <%=e.getName() %></p>
                <p><span class="label">Gender:</span> <%=e.getGender() %></p>
                <p><span class="label">Date of Birth:</span> <%=e.getDateofbirth() %></p>
            </div>

            <div class="detail-card">
                <h3>Professional Details</h3>
                <p><span class="label">Department:</span> <%=e.getDepartment() %></p>
                <p><span class="label">Salary:</span> <%=e.getSalary() %></p>
                <p><span class="label">Status:</span> <%=e.getStatus() %></p>
            </div>

            <div class="detail-card">
                <h3>Contact Information</h3>
                <p><span class="label">Email:</span> <%=e.getEmail() %></p>
                <p><span class="label">Location:</span> <%=e.getLocation() %></p>
                <p><span class="label">Contact:</span> <%=e.getContact() %></p>
            </div>
        </div>
    </div>
</body>
</html>