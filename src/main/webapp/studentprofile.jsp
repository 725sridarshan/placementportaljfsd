<%@page import="com.klef.jfsd.sdp.PlacementPortal.model.Student"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    Student student = (Student) session.getAttribute("student");
    if (student == null) {
        response.sendRedirect("studentsessionfail");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title></title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 20px;
        }
        .profile-container {
            text-align: center;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            width: 60%;
            margin: 40px auto;
            padding: 30px;
        }
        h2 {
            color: #444;
            margin-bottom: 20px;
        }
        .profile-details {
            text-align: left;
            margin: 0 auto;
            width: 90%;
        }
        .profile-details table {
            width: 100%;
            border-collapse: collapse;
            font-size: 16px;
        }
        .profile-details td {
            padding: 10px;
        }
        .profile-details td:first-child {
            font-weight: bold;
            text-align: right;
            color: #666;
        }
        .profile-details td:last-child {
            text-align: left;
            color: #333;
        }
        .button-container {
            margin-top: 20px;
        }
        .button {
            display: inline-block;
            margin: 10px;
            padding: 10px 20px;
            color: #fff;
            background-color: #007bff;
            text-decoration: none;
            border-radius: 5px;
        }
        .button:hover {
            background-color: #0056b3;
        }
        .button-secondary {
            background-color: #6c757d;
        }
        .button-secondary:hover {
            background-color: #5a6268;
        }
    </style>
</head>
<body>
<%@include file="studentnavbar.jsp" %>
    <div class="profile-container">
        <h2>Student Profile</h2>
        <div class="profile-details">
            <table>
                <tr>
                    <td>ID:</td>
                    <td><%= student.getId() %></td>
                </tr>
                <tr>
                    <td>Name:</td>
                    <td><%= student.getName() %></td>
                </tr>
                <tr>
                    <td>Gender:</td>
                    <td><%= student.getGender() %></td>
                </tr>
                <tr>
                    <td>Date of Birth:</td>
                    <td><%= student.getDateofbirth() %></td>
                </tr>
                <tr>
                    <td>Department:</td>
                    <td><%= student.getDepartment() %></td>
                </tr>
                <tr>
                    <td>Email:</td>
                    <td><%= student.getEmail() %></td>
                </tr>
                <tr>
                    <td>Contact:</td>
                    <td><%= student.getContact() %></td>
                </tr>
                <tr>
                    <td>Status:</td>
                    <td><%= student.getStatus() %></td>
                </tr>
            </table>
        </div>
        <div class="button-container">
            <a class="button" href="updatestudent">Update Profile</a>
            <a class="button button-secondary" href="studenthome">Back to Home</a>
        </div>
    </div>
</body>
</html>
