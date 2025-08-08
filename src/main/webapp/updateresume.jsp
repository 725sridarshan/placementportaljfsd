<%@ page import="com.klef.jfsd.sdp.PlacementPortal.model.Student" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%
Student s = (Student) session.getAttribute("student");
if (s == null) {
    response.sendRedirect("studentsessionfail");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>${resume.id == null ? "Update Resume" : "Update Resume"}</title>
    <style>
        body {
            font-family: Arial, sans-serif;
        }

        .form-container {
            margin: 20px auto;
            max-width: 400px;
            background: rgba(255, 255, 255, 0.9);
            padding: 50px;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        .form-title {
            font-size: 20px;
            font-weight: bold;
            margin-bottom: 15px;
        }

        form label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            text-align: left;
        }

        form input, form textarea, form button {
            width: 100%;
            margin-bottom: 15px;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        form button {
            background-color: #007bff;
            color: white;
            border: none;
            cursor: pointer;
        }

        form button:hover {
            background-color: #0056b3;
        }

        .modal {
            display: none;
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: white;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            padding: 20px;
            border-radius: 10px;
            z-index: 1000;
            width: 300px;
            text-align: center;
        }

        .modal h3 {
            margin-bottom: 15px;
            color: #333;
        }

        .modal button {
            padding: 10px 15px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .modal button:hover {
            background-color: #0056b3;
        }

        .modal-overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            z-index: 999;
        }
    </style>
    <script>
        function submitResume(event) {
            event.preventDefault();
            const form = event.target;
            const formData = new FormData(form);

            const xhr = new XMLHttpRequest();
            xhr.open("POST", "resumeadded", true);

            xhr.onload = function () {
                if (xhr.status === 200) {
                    document.querySelector(".modal-overlay").style.display = "block";
                    document.querySelector(".modal").style.display = "block";
                } else {
                    alert("Error submitting resume. Please try again.");
                }
            };

            xhr.send(formData);
        }

        function closeModal() {
            document.querySelector(".modal-overlay").style.display = "none";
            document.querySelector(".modal").style.display = "none";
        }
    </script>
</head>
<body>
    <%@ include file="studentnavbar.jsp" %>

    <div class="form-container">
        <div class="form-title">Update Resume</div>
        <form onsubmit="submitResume(event)" enctype="multipart/form-data">
            <label for="id">ID:</label>
            <input type="text" id="id" name="id" value="<%= s.getId() %>" readonly />

            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<%= s.getName() %>" required />

            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<%= s.getEmail() %>" required />

            <label for="phone">Phone:</label>
            <input type="text" id="phone" name="phone" value="<%= s.getContact() %>" required />

            <label for="education">Education:</label>
            <textarea id="education" name="education" required></textarea>

            <label for="skills">Skills:</label>
            <textarea id="skills" name="skills" required></textarea>

            <label for="projects">Projects:</label>
            <textarea id="projects" name="projects" required></textarea>

            <label for="achievements">Achievements:</label>
            <textarea id="achievements" name="achievements"></textarea>

            <label for="profilePicture">Upload Resume:</label>
            <input type="file" id="profilePicture" name="profilePicture" required />

            <button type="submit">Save</button>
        </form>
    </div>

    <div class="modal-overlay" onclick="closeModal()"></div>
    <div class="modal">
        <h3>Resume Submitted Successfully!</h3>
        <button onclick="closeModal()">Close</button>
    </div>
</body>
</html>
