<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View All Placement Officers</title>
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
            color: #ff6b00;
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
        }

        /* Column Widths */
        th:nth-child(1), td:nth-child(1) { width: 10%; } /* ID */
        th:nth-child(2), td:nth-child(2) { width: 25%; } /* NAME */
        th:nth-child(3), td:nth-child(3) { width: 25%; } /* EMAIL */
        th:nth-child(4), td:nth-child(4) { width: 20%; } /* PHONE */
        th:nth-child(5), td:nth-child(5) { width: 20%; } /* DEPARTMENT */

        /* Table Header */
        th {
            background-color: #002147; /* Matching navbar dark blue */
            color: white;
            padding: 15px 12px;
            font-weight: 500;
            text-align: left;
            border: none;
            white-space: nowrap;
        }

        /* Table Cells */
        td {
            padding: 12px;
            border-bottom: 1px solid #eee;
            color: #333;
        }

        /* Row Styling */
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
                margin-bottom: 20px;
            }
            
            /* Ensure horizontal scrolling for small screens */
            .table-container {
                margin: 0 -15px;
                border-radius: 0;
            }
            
            /* Adjust column widths for mobile */
            th, td {
                min-width: 120px;
            }
            th:first-child, td:first-child {
                min-width: 60px;
            }
        }
    </style>
</head>
<body>
    <%@include file="adminnavbar.jsp" %>
    <div class="main-content">
        <h3 class="section-title">View All Placement Officers</h3>
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>NAME</th>
                        <th>EMAIL</th>
                        <th>PHONE</th>
                        <th>DEPARTMENT</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${polist}" var="po">
                        <tr>
                            <td><c:out value="${po.id}"/></td>
                            <td><c:out value="${po.name}"/></td>
                            <td><c:out value="${po.email}"/></td>
                            <td><c:out value="${po.phone}"/></td>
                            <td><c:out value="${po.department}"/></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>