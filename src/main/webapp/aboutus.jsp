<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <meta charset="UTF-8">
    <title>About Us</title>
    <link rel="stylesheet" type="text/css" href="style.css">
    <link rel="stylesheet" type="text/css" href="about-contact.css">
</head>
<body>
    <%@ include file="mainnavbar.jsp" %>
    
    <div class="main-content">
        <h2>About Us</h2>
        <div class="team-container">
            <div class="team-card">
                <div class="member-info">
                    <div class="avatar"></div>
                    <h3>J Sri Darshan</h3>
                    <p class="role">Team Lead</p>
                    <p>Full Stack Developer with expertise in Spring Boot and React</p>
                    <div class="social-links">
                        <a href="#" class="social-icon">🔗</a>
                        <a href="#" class="social-icon">📧</a>
                    </div>
                </div>
            </div>

            <div class="team-card">
                <div class="member-info">
                    <div class="avatar"></div>
                    <h3>Y Pujith</h3>
                    <p class="role">Backend Developer</p>
                    <p>Database expert specializing in Spring Security and API development</p>
                    <div class="social-links">
                        <a href="#" class="social-icon">🔗</a>
                        <a href="#" class="social-icon">📧</a>
                    </div>
                </div>
            </div>

            <div class="team-card">
                <div class="member-info">
                    <div class="avatar"></div>
                    <h3>T Sai Vinay</h3>
                    <p class="role">Frontend Developer</p>
                    <p>UI/UX specialist with expertise in responsive design</p>
                    <div class="social-links">
                        <a href="#" class="social-icon">🔗</a>
                        <a href="#" class="social-icon">📧</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>