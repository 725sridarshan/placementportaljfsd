<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@include file="empnavbar.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Post a New Job</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: url('background.jpg') no-repeat center center fixed;
            background-size: cover;
        }

        .form-container {
            width: 400px;
            margin: 50px auto;
            background: rgba(255, 255, 255, 0.6);
            backdrop-filter: blur(10px);
            padding: 45px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }

        .form-container h2 {
            text-align: center;
            color: #003366;
            margin-bottom: 20px;
        }

        .form-container label {
            font-weight: bold;
            color: #003366;
            display: block;
            margin-bottom: 5px;
        }

        .form-container input[type="text"],
        .form-container input[type="number"],
        .form-container textarea {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(5px);
        }

        .form-container input[type="submit"] {
            width: 100%;
            padding: 10px;
            border: none;
            border-radius: 5px;
            background-color: #003366;
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .form-container input[type="submit"]:hover {
            background-color: #0055a5;
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Post a New Job</h2>
        <form action="savejob" method="post">
            <label>Title:</label>
            <input type="text" name="title" required>

            <label>Description:</label>
            <textarea name="description" required></textarea>

            <label>Location:</label>
            <input type="text" name="location" required>

            <label>Salary:</label>
            <input type="number" name="salary" required>

            <label>Requirements:</label>
            <textarea name="requirements" required></textarea>

            <input type="submit" value="Post Job">
        </form>
    </div>
</body>
</html>
