<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ page import="com.klef.jfsd.sdp.PlacementPortal.model.Admin"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Admin admin = (Admin)session.getAttribute("admin");
    if(admin==null) {
        response.sendRedirect("adminsessionfail");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Employee by ID</title>
    <style>
        /* Base Styles */
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 0;
            display: flex;
        }

        /* Main Content Container */
        .main-content {
            margin-left: 200px; /* Width of the navbar */
            padding: 40px;
            width: calc(100% - 200px);
        }

        /* Section Title */
        .section-title {
            color: #002147;
            text-align: center;
            margin: 0 0 40px 0;
            font-size: 24px;
            text-transform: uppercase;
        }

        /* Form Styling */
        .form-container {
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            margin-bottom: 30px;
            text-align: center;
        }

        .form-container label {
            font-size: 16px;
            margin-right: 10px;
            color: #333;
        }

        .form-container input {
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 16px;
            margin-right: 10px;
            width: 200px;
        }

        .form-container button {
            background-color: #002147;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s;
        }

        .form-container button:hover {
            background-color: #003470;
        }

        /* Table Styling */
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
            background-color: #002147;
            color: white;
            padding: 15px 12px;
            text-align: left;
            font-weight: 500;
        }

        td {
            padding: 12px;
            border-bottom: 1px solid #eee;
            color: #333;
        }

        tr:hover {
            background-color: #e9ecef;
            transition: background-color 0.3s;
        }

        /* Error Message */
        .error {
            color: #dc3545;
            background-color: #f8d7da;
            padding: 10px 15px;
            border-radius: 4px;
            margin-top: 20px;
            text-align: center;
            font-size: 14px;
        }

        /* Responsive Design */
        @media (max-width: 1200px) {
            .main-content {
                padding: 20px;
            }
        }

        @media (max-width: 768px) {
            .main-content {
                margin-left: 0;
                width: 100%;
                padding: 15px;
            }
            .section-title {
                font-size: 20px;
                margin-bottom: 20px;
            }
            .form-container input {
                width: 100%;
                margin-bottom: 10px;
            }
            .form-container label {
                display: block;
                margin-bottom: 5px;
            }
            .form-container button {
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <%@ include file="adminnavbar.jsp" %>
    <div class="main-content">
        <h3 class="section-title">View Employee by ID</h3>
        
        <div class="form-container">
            <form action="viewempbyid" method="post">
                <label for="id">Enter Employee ID:</label>
                <input type="number" id="id" name="id" required>
                <button type="submit">Search</button>
            </form>
        </div>

        <c:if test="${not empty employee}">
            <div class="table-container">
                <table>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Gender</th>
                        <th>Date of Birth</th>
                        <th>Department</th>
                        <th>Salary</th>
                        <th>Location</th>
                        <th>Email</th>
                        <th>Contact</th>
                        <th>Status</th>
                    </tr>
                    <tr>
                        <td><c:out value="${employee.id}" /></td>
                        <td><c:out value="${employee.name}" /></td>
                        <td><c:out value="${employee.gender}" /></td>
                        <td><c:out value="${employee.dateofbirth}" /></td>
                        <td><c:out value="${employee.department}" /></td>
                        <td><c:out value="${employee.salary}" /></td>
                        <td><c:out value="${employee.location}" /></td>
                        <td><c:out value="${employee.email}" /></td>
                        <td><c:out value="${employee.contact}" /></td>
                        <td><c:out value="${employee.status}" /></td>
                    </tr>
                </table>
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <p class="error">${error}</p>
        </c:if>
    </div>
</body>
</html>