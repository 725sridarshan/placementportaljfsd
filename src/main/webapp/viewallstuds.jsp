<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View All Students</title>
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
            max-width: 1200px;
            margin: 0 auto;
            border-collapse: collapse;
            background-color: #ffffff;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            table-layout: fixed;
        }

        /* Column Widths */
        th, td {
            text-align: left;
            padding: 10px 15px;
        }

        /* Header Styles */
        th {
            background-color: #002147;
            color: white;
            text-align: center;
        }

        /* Table Rows */
        tr:nth-child(even) {
            background-color: #fff5ef;
        }

        tr:nth-child(odd) {
            background-color: #ffffff;
        }

        tr:hover:not(:first-child) {
            background-color: #ffe4d6;
            transition: background-color 0.3s ease;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            table {
                display: block;
                overflow-x: auto;
                white-space: nowrap;
            }
        }
    </style>
</head>
<body>
    <%@include file="adminnavbar.jsp" %>
    <h3 class="section-title">View All Students</h3>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>NAME</th>
                <th>EMAIL</th>
                <th>CONTACT</th>
                <th>DEPARTMENT</th>
                <th>STATUS</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${stulist}" var="student">
                <tr>
                    <td><c:out value="${student.id}"/></td>
                    <td><c:out value="${student.name}"/></td>
                    <td><c:out value="${student.email}"/></td>
                    <td><c:out value="${student.contact}"/></td>
                    <td><c:out value="${student.department}"/></td>
                    <td><c:out value="${student.status}"/></td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>
