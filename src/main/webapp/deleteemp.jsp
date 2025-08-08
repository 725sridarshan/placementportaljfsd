<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delete Employees</title>
    <style>
        /* Base Styles */
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 40px 20px;
        }

        /* Section Title */
        .section-title {
            color: #002147;
            text-align: center;
            margin: 0 0 40px 0;
            font-size: 24px;
            text-decoration: underline;
            text-transform: uppercase;
        }

        /* Table Container */
        table {
            width: 100%;
            max-width: 1000px;
            margin: 0 auto;
            border-collapse: collapse;
            background-color: #ffffff;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            table-layout: fixed;
        }

        /* Column Widths */
        th:nth-child(1), 
        td:nth-child(1) { /* ID */
            width: 40px;
            min-width: 40px;
            max-width: 40px;
            padding-left: 0;
            padding-right: 0;
        }

        th:nth-child(2), 
        td:nth-child(2) { /* NAME */
            width: 10%;
        }

        th:nth-child(3), 
        td:nth-child(3) { /* GENDER */
            width: 8%;
        }

        th:nth-child(4), 
        td:nth-child(4) { /* DATE OF BIRTH */
            width: 12%;
        }

        th:nth-child(5), 
        td:nth-child(5) { /* DEPARTMENT */
            width: 12%;
        }

        th:nth-child(6), 
        td:nth-child(6) { /* SALARY */
            width: 10%;
        }

        th:nth-child(7), 
        td:nth-child(7) { /* LOCATION */
            width: 8%;
        }

        th:nth-child(8), 
        td:nth-child(8) { /* EMAIL */
            width: 15%;
        }

        th:nth-child(9), 
        td:nth-child(9) { /* CONTACT */
            width: 12%;
        }

        th:nth-child(10), 
        td:nth-child(10) { /* STATUS */
            width: 10%;
        }
        
        th:nth-child(11), 
        td:nth-child(11) { /* Action */
            width: 8%;
        }

        /* Table Header */
        th {
            background-color: #002147;
            color: white;
            padding: 15px 10px;
            font-weight: normal;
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
        td:nth-child(1) { /* ID */
            text-align: center;
        }

        td:nth-child(2), /* Name */
        td:nth-child(5), /* Department */
        td:nth-child(7), /* Location */
        td:nth-child(8) { /* Email */
            text-align: left;
        }

        td:nth-child(3), /* Gender */
        td:nth-child(4), /* Date of Birth */
        td:nth-child(9), /* Contact */
        td:nth-child(10), { /* Status */
        td:nth-child(11)
            text-align: center;
        }

        td:nth-child(6) { /* Salary */
            text-align: right;
            padding-right: 20px;
        }

        /* Row Styling */
        tr:nth-child(even) {
            background-color: #fff5ef;
        }

        tr:nth-child(odd) {
            background-color: #ffffff;
        }

        /* Row Hover Effect */
        tr:hover:not(:first-child) {
            background-color: #fff0e6;
            transition: background-color 0.3s ease;
        }

        /* Responsive Design */
        @media (max-width: 1200px) {
            table {
                margin: 0 10px;
                font-size: 14px;
            }
        }

        @media (max-width: 768px) {
            body {
                padding: 20px 10px;
            }

            table {
                display: block;
                overflow-x: auto;
                white-space: nowrap;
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
    <h3 class="section-title">Delete Employees</h3>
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
            <th>ACTION</th>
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
                <td>
             <a href='<c:url value="delete?id=${emp.id}"></c:url>'>Delete</a>
           </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>