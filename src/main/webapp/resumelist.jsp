<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
     <%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Resume List</title>
</head>
<body>
<h1>All Resumes</h1>
<table border="1">
    <thead>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach items="${resumes}" var="resume">
            <tr>
                <td>${resume.id}</td>
                <td>${resume.name}</td>
                <td>${resume.email}</td>
                <td>${resume.phone}</td>
                <td>
                    <a href="/resume/view/${resume.id}">View</a> |
                    <a href="/resume/update/${resume.id}">Update</a> |
                    <a href="/resume/delete/${resume.id}" onclick="return confirm('Are you sure you want to delete this resume?');">Delete</a>
                </td>
            </tr>
        </c:forEach>
    </tbody>
</table>
<a href="/resume/add">Add New Resume</a>
</body>
</html>
