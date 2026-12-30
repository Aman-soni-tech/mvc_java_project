<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
<style>
.navbar {
    background-color: #ffffff;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
    padding: 0 32px;
    height: 64px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    width: 100%;
    position: sticky;
    top: 0;
    z-index: 1000;
}

.navbar-brand {
    font-size: 20px;
    font-weight: 700;
    color: #0d6efd;
    text-decoration: none;
    letter-spacing: -0.5px;
}

.navbar-nav {
    list-style: none;
    display: flex;
    gap: 24px;
    align-items: center;
    margin: 0;
    padding: 0;
}

.nav-link {
    text-decoration: none;
    color: #444444;
    font-size: 15px;
    font-weight: 500;
    padding: 8px 12px;
    border-radius: 5px;
    transition: color 0.2s ease, background-color 0.2s ease;
}

.nav-link:hover {
    color: #0d6efd;
    background-color: #f0f5ff;
}

.nav-link.active {
    color: #0d6efd;
    font-weight: 600;
}

.nav-btn {
    background-color: #0d6efd;
    color: #ffffff;
    padding: 8px 16px;
    border-radius: 5px;
    text-decoration: none;
    font-size: 14px;
    font-weight: 600;
    transition: background-color 0.2s ease;
}

.nav-btn:hover {
    background-color: #0b5ed7;
    color: #ffffff;
}
</style>

<nav class="navbar">
    <a href="/mvc.setup/" class="navbar-brand">MyApp</a>
    
    <ul class="navbar-nav">
        <li><a href="/mvc.setup/home" class="nav-link">Home</a></li>
        <li><a href="/mvc.setup/register" class="nav-link active">Register</a></li>
        <li><a href="/mvc.setup/delete" class="nav-link">Delete</a></li>
        <li><a href="/mvc.setup/login" class="nav-btn">Login</a></li>
    </ul>
</nav>
