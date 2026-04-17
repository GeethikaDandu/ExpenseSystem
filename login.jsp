<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>

    <!-- CSS -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/style.css?v=2">
</head>
<body>

<div class="main-container">

    <div class="auth-box">

        <h2>Welcome Back 👋</h2>
        <p class="sub-text">Login to continue managing your expenses</p>

        <form action="login" method="post">

            <input type="email" name="email" placeholder="Enter Email" required>

            <input type="password" name="password" placeholder="Enter Password" required>

            <button type="submit">Login</button>

        </form>

        <p class="switch-link">
            Don't have an account? 
            <a href="<%= request.getContextPath() %>/register.jsp">Register</a>
        </p>

    </div>

</div>

</body>
</html>