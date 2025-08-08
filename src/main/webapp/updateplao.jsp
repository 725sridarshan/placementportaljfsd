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
    <title>Update Placement Officer</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 20px;
        }
        .form-container {
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            width: 60%;
            margin: 40px auto;
            padding: 30px;
        }
        h2 {
            text-align: center;
            color: #444;
        }
        form {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }
        label {
            font-weight: bold;
            margin-bottom: 5px;
            color: #555;
        }
        input[type="text"],
        input[type="email"],
        input[type="password"] {
            width: 90%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 14px;
        }
        button {
            background-color: #007bff;
            color: white;
            padding: 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }
        button:hover {
            background-color: #0056b3;
        }
        .back-link {
            display: block;
            margin-top: 20px;
            text-align: center;
            color: #007bff;
            text-decoration: none;
        }
        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<%@include file="ponavbar.jsp" %>
    <div class="form-container">
        <h2>Update Placement Officer</h2>
        <form action="updatepo" method="post">
            <input type="hidden" name="poid" value="<%= po.getId() %>"/>

            <label for="poname">Name:</label>
            <input type="text" id="poname" name="poname" value="<%= po.getName() %>" required/>

            <label for="poemail">Email:</label>
            <input type="email" id="poemail" name="poemail" value="<%= po.getEmail() %>" required/>

            <label for="pophone">Phone:</label>
            <input type="text" id="pophone" name="pophone" value="<%= po.getPhone() %>" required/>

            <label for="podepartment">Department:</label>
            <input type="text" id="podepartment" name="podepartment" value="<%= po.getDepartment() %>" required/>

            <label for="popwd">Password:</label>
            <input type="password" id="popwd" name="popwd" value="<%= po.getPassword() %>" required/>

            <button type="submit">Update</button>
        </form>
        <a class="back-link" href="pohome">Back to Home</a>
    </div>
</body>
</html>
