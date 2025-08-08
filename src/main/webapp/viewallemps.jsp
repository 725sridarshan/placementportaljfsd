<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View All Employees</title>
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

        /* Table Container */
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
            table-layout: fixed;
        }

        /* Column Widths */
        th:nth-child(1), td:nth-child(1) { width: 40px; }
        th:nth-child(2), td:nth-child(2) { width: 10%; }
        th:nth-child(3), td:nth-child(3) { width: 8%; }
        th:nth-child(4), td:nth-child(4) { width: 12%; }
        th:nth-child(5), td:nth-child(5) { width: 12%; }
        th:nth-child(6), td:nth-child(6) { width: 10%; }
        th:nth-child(7), td:nth-child(7) { width: 8%; }
        th:nth-child(8), td:nth-child(8) { width: 15%; }
        th:nth-child(9), td:nth-child(9) { width: 12%; }
        th:nth-child(10), td:nth-child(10) { width: 10%; }

        /* Table Header */
        th {
            background-color: #002147; /* Matching navbar dark blue */
            color: white;
            padding: 15px 10px;
            font-weight: 500;
            text-align: center;
            border: none;
            white-space: nowrap;
        }

        /* Table Cells */
        td {
            padding: 12px 10px;
            border-bottom: 1px solid #eee;
            color: #333;
        }

        /* Column-specific alignment */
        td:nth-child(1) { text-align: center; }
        td:nth-child(2), 
        td:nth-child(5),
        td:nth-child(7),
        td:nth-child(8) { text-align: left; }
        td:nth-child(3),
        td:nth-child(4),
        td:nth-child(9),
        td:nth-child(10) { text-align: center; }
        td:nth-child(6) { 
            text-align: right;
            padding-right: 20px;
        }

        /* Row Styling */
        tr:nth-child(even) { background-color: #f8f9fa; }
        tr:nth-child(odd) { background-color: #ffffff; }
        tr:hover:not(:first-child) {
            background-color: #e9ecef;
            transition: background-color 0.3s ease;
        }

        /* Responsive Design */
        @media (max-width: 1200px) {
            .main-content {
                padding: 20px;
            }
            table {
                font-size: 14px;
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
                margin: 0 0 30px 0;
            }
        }
    </style>
</head>
<body>
    <%@include file="adminnavbar.jsp" %>
    <div class="main-content">
        <h3 class="section-title">View All Employees</h3>
        <div class="table-container">
            <table>
                <tr>
                    <th>ID</th>
                    <th>NAME</th>
                    <th>GENDER</th>
                    <th>DATE OF BIRTH</th>
                    <th>DEPARTMENT</th>
                    <th>SALARY</th>
                    <th>LOCATION</th>
                    <th>EMAIL</th>
                    <th>CONTACT</th>
                    <th>STATUS</th>
                </tr>
                <c:forEach items="${emplist}" var="emp">
                    <tr>
                        <td><c:out value="${emp.id}"/></td>
                        <td><c:out value="${emp.name}"/></td>
                        <td><c:out value="${emp.gender}"/></td>
                        <td><c:out value="${emp.dateofbirth}"/></td>
                        <td><c:out value="${emp.department}"/></td>
                        <td><c:out value="${emp.salary}"/></td>
                        <td><c:out value="${emp.location}"/></td>
                        <td><c:out value="${emp.email}"/></td>
                        <td><c:out value="${emp.contact}"/></td>
                        <td><c:out value="${emp.status}"/></td>
                    </tr>
                </c:forEach>
            </table>
        </div>
    </div>
</body>
</html>