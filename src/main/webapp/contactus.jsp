<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Contact Us</title>
    <link rel="stylesheet" type="text/css" href="style.css">
    <link rel="stylesheet" type="text/css" href="about-contact.css">
</head>
<body>
    <%@ include file="mainnavbar.jsp" %>
    
    <div class="main-content">
        <h2>Contact Us</h2>
        <div class="contact-container">
            <div class="contact-card">
                <div class="contact-info">
                    <h3>Get in Touch</h3>
                    <form class="contact-form">
                        <div class="form-group">
                            <label>Name</label>
                            <input type="text" required>
                        </div>
                        <div class="form-group">
                            <label>Email</label>
                            <input type="email" required>
                        </div>
                        <div class="form-group">
                            <label>Message</label>
                            <textarea rows="5" required></textarea>
                        </div>
                        <button type="submit" class="submit-btn">Send Message</button>
                    </form>
                </div>
                <div class="contact-details">
                    <div class="detail-item">
                        <i class="location-icon">📍</i>
                        <p>KL University, Vijayawada, AP</p>
                    </div>
                    <div class="detail-item">
                        <i class="email-icon">✉️</i>
                        <p>contact@placementmentor.com</p>
                    </div>
                    <div class="detail-item">
                        <i class="phone-icon">📞</i>
                        <p>+91 9874563210</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>