<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register</title>

    <!-- CSS -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/style.css?v=2">
</head>
<body>

<div class="main-container">

    <div class="auth-box">

        <h2>Create Account 📝</h2>
        <p class="sub-text">Start managing your expenses easily</p>

        <form action="register" method="post">

            <input type="text" name="username" placeholder="Enter Username" required>

            <input type="email" name="email" placeholder="Enter Email" required>

            <input type="password" name="password" placeholder="Enter Password" required>

            <button type="submit">Register</button>

        </form>

        <p class="switch-link">
            Already have an account? 
            <a href="<%= request.getContextPath() %>/login.jsp">Login</a>
        </p>

    </div>

</div>

</body>
</html>