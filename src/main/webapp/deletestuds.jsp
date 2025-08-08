<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delete Students</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 40px 20px;
        }

        .section-title {
            color: #002147; /* Updated to match the navbar color */
            text-align: center;
            margin: 0 0 40px 0;
            font-size: 24px;
            text-decoration: underline;
            text-transform: uppercase;
        }

        table {
            width: 100%;
            max-width: 1000px; /* Adjusted to match placement officers table */
            margin: 0 auto;
            border-collapse: collapse;
            background-color: #ffffff;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }

        th, td {
            padding: 12px 10px;
            text-align: center;
            border-bottom: 1px solid #eee;
        }

        th {
            background-color: #002147; /* Updated to navbar color */
            color: white;
        }

        tr:nth-child(even) {
            background-color: #e9ecef; /* Light gray for even rows */
        }

        tr:hover:not(:first-child) {
            background-color: #dce6f1; /* Slightly darker hover effect */
        }

        a {
            text-decoration: none;
            color: #002147; /* Updated to navbar color */
        }

        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <%@ include file="adminnavbar.jsp" %>
    <h3 class="section-title">Delete Students</h3>
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Department</th>
            <th>Action</th>
        </tr>
        <c:forEach items="${slist}" var="student">
            <tr>
                <td><c:out value="${student.id}" /></td>
                <td><c:out value="${student.name}" /></td>
                <td><c:out value="${student.email}" /></td>
                <td><c:out value="${student.contact}" /></td>
                <td><c:out value="${student.department}" /></td>
                <td>
                    <a href='<c:url value="deletestudent?id=${student.id}" />'>Delete</a>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
