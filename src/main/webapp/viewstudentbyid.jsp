<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ page import="com.klef.jfsd.sdp.PlacementPortal.model.Admin" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Admin admin = (Admin) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect("adminsessionfail");
        return;
    }
%>

<%@ include file="adminnavbar.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View Student by ID</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 20px;
        }
        .form-container {
            text-align: center;
            margin-bottom: 20px;
        }
        label, input, button {
            font-size: 16px;
            margin: 5px;
        }
        button {
            background-color: #002147;
            color: #fff;
            border: none;
            padding: 8px 16px;
            cursor: pointer;
        }
        button:hover {
            background-color: #ff5500;
        }
        .error {
            color: red;
            text-align: center;
            margin-top: 10px;
        }
        table {
            width: 70%;
            margin: 0 auto;
            border-collapse: collapse;
            background-color: #fff;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }
        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: center;
        }
        th {
            background-color: #002147;
            color: #fff;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #ffe6cc;
        }
    </style>
</head>
<body>
    <h3 class="section-title">View Student by ID</h3>
    <div class="form-container">
<form action="viewstudentbyid" method="post">
    <label for="studentid">Enter Student ID:</label>
    <input type="number" id="studentid" name="id" required>
    <button type="submit">Search</button>
</form>

    </div>
    
    <c:if test="${not empty student}">
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Contact</th>
                <th>Department</th>
                <th>Date of Birth</th>
                <th>Password</th>
            </tr>
            <tr>
                <td><c:out value="${student.id}" /></td>
                <td><c:out value="${student.name}" /></td>
                <td><c:out value="${student.email}" /></td>
                <td><c:out value="${student.contact}" /></td>
                <td><c:out value="${student.department}" /></td>
                <td><c:out value="${student.dateofbirth}" /></td>
                <td><c:out value="${student.password}" /></td>
            </tr>
        </table>
    </c:if>
    
    <c:if test="${not empty error}">
        <p class="error">${error}</p>
    </c:if>
</body>
</html>
