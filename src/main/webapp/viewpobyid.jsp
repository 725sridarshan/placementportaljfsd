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
    <title>View Placement Officer by ID</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            display: flex;
        }

        .main-content {
            margin-left: 200px;
            padding: 40px;
            width: calc(100% - 200px);
        }

        .section-title {
            color: #002147; /* Changed to navbar color */
            text-align: center;
            margin: 0 0 40px 0;
            font-size: 24px;
            text-transform: uppercase;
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
            background-color: #002147; /* Changed to navbar color */
            color: #fff;
            border: none;
            padding: 8px 16px;
            cursor: pointer;
        }

        button:hover {
            background-color: #001737; /* Slightly darker shade for hover */
        }

        .error {
            color: red;
            text-align: center;
            margin-top: 10px;
        }

        .table-container {
            overflow-x: auto;
            margin-top: 20px;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background-color: #ffffff;
        }

        th {
            background-color: #002147; /* Changed to navbar color */
            color: white;
            padding: 15px 12px;
            font-weight: 500;
            text-align: left;
            border: none;
            white-space: nowrap;
        }

        td {
            padding: 12px;
            border-bottom: 1px solid #eee;
            color: #333;
        }

        tr:nth-child(even) {
            background-color: #f8f9fa;
        }

        tr:nth-child(odd) {
            background-color: #ffffff;
        }

        tbody tr:hover {
            background-color: #e9ecef;
            transition: background-color 0.3s ease;
        }

        @media (max-width: 768px) {
            .main-content {
                margin-left: 0;
                width: 100%;
                padding: 15px;
            }

            .table-container {
                margin: 0 -15px;
                border-radius: 0;
            }

            th, td {
                min-width: 120px;
            }
        }
    </style>
</head>
<body>
    <div class="main-content">
        <h3 class="section-title">View Placement Officer by ID</h3>
        <div class="form-container">
            <form action="viewpobyid" method="post">
                <label for="poid">Enter Placement Officer ID:</label>
                <input type="number" id="poid" name="poid" required>
                <button type="submit">Search</button>
            </form>
        </div>

        <c:if test="${not empty po}">
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Department</th>
                            <th>Password</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><c:out value="${po.id}" /></td>
                            <td><c:out value="${po.name}" /></td>
                            <td><c:out value="${po.email}" /></td>
                            <td><c:out value="${po.phone}" /></td>
                            <td><c:out value="${po.department}" /></td>
                            <td><c:out value="${po.password}" /></td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <p class="error">${error}</p>
        </c:if>
    </div>
</body>
</html>
