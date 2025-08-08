<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>View All Resumes</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 0;
        }

        h1 {
            text-align: center;
            margin: 20px 0;
            color: #333;
        }

        .container {
            max-width: 900px;
            margin: 0 auto;
            padding: 20px;
        }

        .card {
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            padding: 20px;
            margin: 20px 0;
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
        }

        .card img {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            object-fit: cover;
        }

        .card-content {
            flex: 1;
            margin-right: 20px;
        }

        .card-title {
            font-size: 18px;
            font-weight: bold;
            color: #333;
            margin: 0;
        }

        .card-details {
            font-size: 14px;
            color: #555;
            margin: 10px 0;
        }

        .view-button {
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .view-button a {
            display: inline-block;
            background-color: #007bff;
            color: #fff;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
            padding: 10px 15px;
            border-radius: 5px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.2);
            transition: background-color 0.3s ease;
        }

        .view-button a:hover {
            background-color: #0056b3;
        }

        .empty-message {
            text-align: center;
            color: #999;
            font-size: 16px;
        }
    </style>
</head>
<body>
    <%@ include file="empnavbar.jsp" %>
    <h1>All Applications</h1>

    <div class="container">
        <!-- Check if there are any resumes to display -->
        <c:if test="${not empty resumes}">
            <c:forEach var="resume" items="${resumes}">
                <div class="card">
                    <img src="placeholder-image.jpg" alt="Profile Picture"> <!-- Placeholder for an image -->
                    <div class="card-content">
                        <div class="card-title">${resume.name}</div>
                        <div class="card-details">
                            <p><strong>Email:</strong> ${resume.email}</p>
                            <p><strong>Phone:</strong> ${resume.phone}</p>
                            <p><strong>Education:</strong> ${resume.education}</p>
                            <p><strong>Skills:</strong> ${resume.skills}</p>
                            <p><strong>Projects:</strong> ${resume.projects}</p>
                            <p><strong>Achievements:</strong> ${resume.achievements}</p>
                        </div>
                    </div>
                    <div class="view-button">
                        <a href="viewresume?id=${resume.id}">View Resume</a>
                    </div>
                </div>
            </c:forEach>
        </c:if>

        <!-- If no resumes exist, show a message -->
        <c:if test="${empty resumes}">
            <div class="empty-message">No resumes available.</div>
        </c:if>
    </div>
</body>
</html>
