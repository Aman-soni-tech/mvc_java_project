<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration</title>
<style>
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

body {
    background-color: #f4f7f6;
    display: flex;
    flex-direction: column;
    min-height: 100vh;
}

.form-card {
    background-color: #ffffff;
    padding: 32px;
    border-radius: 8px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    width: 100%;
    max-width: 400px;
    margin: auto; /* Centers the form horizontally and vertically below the navbar */
}

.mb-3 {
    margin-bottom: 18px;
}

.form-label {
    display: block;
    margin-bottom: 6px;
    font-weight: 600;
    color: #333333;
    font-size: 14px;
}

.form-control {
    width: 100%;
    padding: 10px 12px;
    border: 1px solid #cccccc;
    border-radius: 5px;
    font-size: 14px;
    transition: border-color 0.2s ease;
}

.form-control:focus {
    outline: none;
    border-color: #0d6efd;
    box-shadow: 0 0 0 3px rgba(13, 110, 253, 0.15);
}

.btn {
    width: 100%;
    padding: 11px;
    border: none;
    border-radius: 5px;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    transition: background-color 0.2s ease;
}

.btn-primary {
    background-color: #0d6efd;
    color: #ffffff;
}

.btn-primary:hover {
    background-color: #0b5ed7;
}
</style>
</head>
<body>

<%@ include file="navbar.jsp" %>

<!-- form page to represent our data. -->
<div class="form-card">
<form action="register" method="post">
  <div class="mb-3">
    <label for="fullname" class="form-label">Full Name</label>
    <input type="text" id="fullname" class="form-control" name="fullname" placeholder="John Wick">
  </div>
  
  <div class="mb-3">
    <label for="username" class="form-label">UserName</label>
    <input type="text" id="username" class="form-control" name="username" placeholder="John@123">
  </div>
  
  <div class="mb-3">
    <label for="password" class="form-label">Password</label>
    <input type="password" id="password" class="form-control" name="password">
  </div>
 
  <button type="submit" class="btn btn-primary">Register</button>
</form>
</div>

</body>
</html>
