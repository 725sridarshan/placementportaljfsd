<%@page import="com.klef.jfsd.sdp.PlacementPortal.model.PlacementOfficer"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Job Post</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 0;
        }
        .container {
            max-width: 600px;
            margin: 50px auto;
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }
        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }
        form {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }
        label {
            font-weight: bold;
            color: #555;
        }
        input, textarea, select, button {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        button {
            background-color: #007bff;
            color: #fff;
            font-size: 16px;
            border: none;
            cursor: pointer;
        }
        button:hover {
            background-color: #0056b3;
        }
        .back-button {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            color: #fff;
            background-color: #ff6b00;
            text-decoration: none;
            border-radius: 5px;
            text-align: center;
        }
        .back-button:hover {
            background-color: #ff5500;
        }
    </style>
</head>
<body>
    <%@include file="empnavbar.jsp" %>
    <div class="container">
        <h2>Add Job Post</h2>
        <form action="savepost" method="post">
            <label for="companyName">Company Name</label>
            <input type="text" id="companyName" name="companyName" placeholder="Enter company name" required />

            <label for="jobTitle">Job Title</label>
            <input type="text" id="jobTitle" name="jobTitle" placeholder="Enter job title" required />

            <label for="jobDescription">Job Description</label>
            <textarea id="jobDescription" name="jobDescription" placeholder="Enter job description" rows="5" required></textarea>

            <label for="jobLocation">Job Location</label>
            <input type="text" id="jobLocation" name="jobLocation" placeholder="Enter job location" required />

            <label for="salary">Salary</label>
            <input type="number" id="salary" name="salary" placeholder="Enter salary (e.g., 50000)" required />

            <label for="experience">Experience Required</label>
            <input type="text" id="experience" name="experience" placeholder="Enter experience requirements (e.g., 2 years)" required />

            <label for="applicationDeadline">Application Deadline</label>
            <input type="date" id="applicationDeadline" name="applicationDeadline" required />

            <button type="submit">Add Post</button>
        </form>
        <a href="pohome" class="back-button">Back to Home</a>
    </div>
</body>
</html>
