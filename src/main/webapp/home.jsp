<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <%@include file="mainnavbar.jsp" %> <!-- Include the sidebar navbar -->

    <div class="main-content">

        <h2>Placement Mentor</h2>
        <div class="container">
                <p>Placement Mentor is a Spring Boot web app that helps students track placements 
                and receive guidance from mentors.</p>
			<img src="${pageContext.request.contextPath}/resources/images/bg2.png"  />
        </div>
    </div>
</body>
</html>