<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>View All Jobs</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: url('background.jpg') no-repeat center center fixed;
            background-size: cover;
            margin: 0;
            padding: 0;
        }

        h1 {
            text-align: center;
            color: #003366;
            margin-top: 20px;
        }

        .job-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
            padding: 20px;
			padding-left: 10%;
        }

        .job-card {
            background: rgba(255, 255, 255, 0.7);
            backdrop-filter: blur(10px);
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            padding: 20px;
            width: 300px;
            display: flex;
            flex-direction: column;
            align-items: center;
            
        }

        .job-card h3 {
            margin: 0;
            color: #003366;
            text-align: center;
        }

        .job-card p {
            margin: 10px 0;
            text-align: center;
            color: #333;
        }

        .job-card button {
            margin-top: 10px;
            padding: 10px 20px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
            transition: background-color 0.3s ease;
        }

        .job-card button:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <%@include file="studentnavbar.jsp" %>
    <h1>View All Jobs</h1>
    <div class="job-container">
        <c:forEach var="job" items="${jobs}">
            <div class="job-card">
                <h3>${job.title}</h3>
                <p><strong>Description:</strong> ${job.description}</p>
                <p><strong>Location:</strong> ${job.location}</p>
                <p><strong>Salary:</strong> ${job.salary}</p>
                <p><strong>Requirements:</strong> ${job.requirements}</p>
                <form action="applyforjob" method="get">
                    <input type="hidden" name="jobId" value="${job.id}">
                    <button type="submit">Apply</button>
                </form>
            </div>
        </c:forEach>
    </div>
</body>
</html>
