<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Apply for Job</title>
    <style>
        body {
            font-family: Arial, sans-serif;
        }

        form {
            margin: 20px auto;
            max-width: 400px;
            background: rgba(255, 255, 255, 0.9);
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        form label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }

        form input, form textarea {
            width: 100%;
            margin-bottom: 15px;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        form input[type="submit"] {
            background-color: #007bff;
            color: white;
            border: none;
            cursor: pointer;
        }

        form input[type="submit"]:hover {
            background-color: #0056b3;
        }

        /* Popup Modal */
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
        function submitApplication(event) {
            event.preventDefault();
            const form = event.target;

            // AJAX request
            const xhr = new XMLHttpRequest();
            xhr.open("POST", "applyforjob", true);
            xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");

            const formData = new FormData(form);
            const params = new URLSearchParams();
            formData.forEach((value, key) => params.append(key, value));

            xhr.onload = function () {
                if (xhr.status === 200) {
                    // Show the modal on successful submission
                    document.querySelector(".modal-overlay").style.display = "block";
                    document.querySelector(".modal").style.display = "block";
                } else {
                    alert("Error submitting application. Please try again.");
                }
            };
            xhr.send(params.toString());
        }

        function closeModal() {
            document.querySelector(".modal-overlay").style.display = "none";
            document.querySelector(".modal").style.display = "none";
        }
    </script>
</head>
<body>
    <%@include file="studentnavbar.jsp" %>
    <h2>Apply for Job</h2>

    <c:if test="${not empty job}">
        <form onsubmit="submitApplication(event)">
            <input type="hidden" name="jobId" value="${job.id}" />

            <label for="email">Email:</label>
            <input type="text" id="email" name="email" placeholder="Enter your email" required />

            <label for="jobTitle">Job Title:</label>
            <input type="text" id="jobTitle" name="jobTitle" value="${job.title}" readonly />

            <label for="jobDescription">Job Description:</label>
            <textarea id="jobDescription" name="jobDescription" readonly>${job.description}</textarea>

            <label for="jobLocation">Location:</label>
            <input type="text" id="jobLocation" name="jobLocation" value="${job.location}" readonly />

            <label for="jobSalary">Salary:</label>
            <input type="text" id="jobSalary" name="jobSalary" value="${job.salary}" readonly />

            <input type="submit" value="Apply for Job" />
        </form>
    </c:if>

    <c:if test="${empty job}">
        <div class="message">No job details found.</div>
    </c:if>

    <!-- Modal -->
    <div class="modal-overlay" onclick="closeModal()"></div>
    <div class="modal">
        <h3>Application Sent Successfully!</h3>
        <button onclick="closeModal()">Close</button>
    </div>
</body>
</html>
