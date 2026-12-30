<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home - MyApp</title>
<style>
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

body {
    background-color: #f4f7f6;
    color: #333333;
    display: flex;
    flex-direction: column;
    min-height: 100vh;
    overflow-x: hidden;
}

/* Keyframe Animations */
@keyframes fadeInUp {
    from {
        opacity: 0;
        transform: translateY(25px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes floatShape {
    0%, 100% {
        transform: translateY(0px) rotate(0deg);
    }
    50% {
        transform: translateY(-20px) rotate(8deg);
    }
}

@keyframes pulseGlow {
    0%, 100% {
        box-shadow: 0 8px 20px rgba(13, 110, 253, 0.25);
    }
    50% {
        box-shadow: 0 12px 28px rgba(13, 110, 253, 0.45);
    }
}

/* Hero Section */
.hero {
    position: relative;
    flex: 1;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    text-align: center;
    padding: 60px 20px;
    background: linear-gradient(135deg, #f4f7f6 0%, #e7f0ff 100%);
    overflow: hidden;
}

/* Animated Background Decorative Shapes */
.bg-circle {
    position: absolute;
    border-radius: 50%;
    background: linear-gradient(135deg, rgba(13, 110, 253, 0.12), rgba(13, 110, 253, 0.03));
    z-index: 0;
    animation: floatShape 6s ease-in-out infinite;
}

.circle-1 {
    width: 300px;
    height: 300px;
    top: -60px;
    left: -80px;
}

.circle-2 {
    width: 220px;
    height: 220px;
    bottom: 40px;
    right: -50px;
    animation-delay: 2s;
}

.hero-content {
    position: relative;
    z-index: 1;
    max-width: 720px;
}

.badge {
    display: inline-block;
    background-color: #dce9ff;
    color: #0d6efd;
    font-size: 13px;
    font-weight: 700;
    padding: 6px 14px;
    border-radius: 20px;
    margin-bottom: 18px;
    letter-spacing: 0.5px;
    animation: fadeInUp 0.6s ease-out forwards;
}

.hero-title {
    font-size: 46px;
    font-weight: 800;
    color: #1a1a1a;
    line-height: 1.2;
    margin-bottom: 18px;
    opacity: 0;
    animation: fadeInUp 0.7s ease-out 0.15s forwards;
}

.hero-title span {
    color: #0d6efd;
}

.hero-subtitle {
    font-size: 18px;
    color: #555555;
    line-height: 1.6;
    margin-bottom: 32px;
    opacity: 0;
    animation: fadeInUp 0.7s ease-out 0.3s forwards;
}

/* Action Buttons */
.hero-buttons {
    display: flex;
    gap: 16px;
    justify-content: center;
    flex-wrap: wrap;
    opacity: 0;
    animation: fadeInUp 0.7s ease-out 0.45s forwards;
}

.btn-primary-hero {
    background-color: #0d6efd;
    color: #ffffff;
    padding: 14px 28px;
    border-radius: 8px;
    text-decoration: none;
    font-size: 16px;
    font-weight: 600;
    transition: transform 0.2s ease, background-color 0.2s ease;
    animation: pulseGlow 3s infinite;
}

.btn-primary-hero:hover {
    background-color: #0b5ed7;
    transform: translateY(-3px);
}

.btn-secondary-hero {
    background-color: #ffffff;
    color: #333333;
    padding: 14px 28px;
    border-radius: 8px;
    text-decoration: none;
    font-size: 16px;
    font-weight: 600;
    border: 1px solid #d0d7de;
    transition: transform 0.2s ease, border-color 0.2s ease, color 0.2s ease;
}

.btn-secondary-hero:hover {
    border-color: #0d6efd;
    color: #0d6efd;
    transform: translateY(-3px);
}

/* Feature Cards Section */
.features {
    position: relative;
    z-index: 1;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
    gap: 24px;
    width: 100%;
    max-width: 960px;
    margin-top: 56px;
}

.feature-card {
    background-color: #ffffff;
    padding: 28px 24px;
    border-radius: 12px;
    box-shadow: 0 6px 18px rgba(0, 0, 0, 0.06);
    text-align: left;
    opacity: 0;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.feature-card:nth-child(1) {
    animation: fadeInUp 0.7s ease-out 0.6s forwards;
}

.feature-card:nth-child(2) {
    animation: fadeInUp 0.7s ease-out 0.75s forwards;
}

.feature-card:nth-child(3) {
    animation: fadeInUp 0.7s ease-out 0.9s forwards;
}

.feature-card:hover {
    transform: translateY(-8px);
    box-shadow: 0 14px 28px rgba(13, 110, 253, 0.14);
}

.feature-icon {
    width: 44px;
    height: 44px;
    background-color: #eef4ff;
    color: #0d6efd;
    border-radius: 10px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 20px;
    font-weight: 700;
    margin-bottom: 16px;
}

.feature-card h3 {
    font-size: 18px;
    color: #1a1a1a;
    margin-bottom: 8px;
}

.feature-card p {
    font-size: 14px;
    color: #666666;
    line-height: 1.5;
}
</style>
</head>
<body>

<%@ include file="navbar.jsp" %>

<section class="hero">
    <!-- Decorative floating background circles -->
    <div class="bg-circle circle-1"></div>
    <div class="bg-circle circle-2"></div>

    <div class="hero-content">
        <span class="badge">WELCOME TO MYAPP</span>
        <h1 class="hero-title">Manage Your Account <span>Effortlessly</span></h1>
        <p class="hero-subtitle">
            A fast, clean, and reliable Spring MVC platform to register new users,
            access your dashboard, and manage records seamlessly.
        </p>

        <div class="hero-buttons">
            <a href="${pageContext.request.contextPath}/register" class="btn-primary-hero">Get Started — Register</a>
            <a href="${pageContext.request.contextPath}/login" class="btn-secondary-hero">Sign In</a>
        </div>
    </div>

    <div class="features">
        <div class="feature-card">
            <div class="feature-icon">+</div>
            <h3>Quick Registration</h3>
            <p>Create your account in seconds with instant validation and clean form handling.</p>
        </div>

        <div class="feature-card">
            <div class="feature-icon">&#10003;</div>
            <h3>Secure Access</h3>
            <p>Sign in safely to view and manage your profile information anytime.</p>
        </div>

        <div class="feature-card">
            <div class="feature-icon">&times;</div>
            <h3>Easy Record Control</h3>
            <p>Update or remove user records smoothly with single-click actions.</p>
        </div>
    </div>
</section>

</body>
</html>
