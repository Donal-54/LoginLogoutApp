<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <title>Register</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f7f7f7; }
        .container { max-width: 360px; margin: 60px auto; padding: 24px; background: #fff; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,.1); }
        .field { margin: 12px 0; }
        label { display: block; margin-bottom: 6px; }
        input[type=text], input[type=password] { width: 100%; padding: 10px; box-sizing: border-box; }
        .btn { width: 100%; padding: 10px; background: #2e7d32; color: #fff; border: none; cursor: pointer; }
        .msg { color: #2e7d32; margin-bottom: 12px; }
        .err { color: #c62828; margin-bottom: 12px; }
        a { text-decoration: none; color: #1976d2; }
    </style>
</head>
<body>
<div class="container">
    <h2>Create Account</h2>
    <div class="err"><%= request.getParameter("error") != null ? request.getParameter("error") : "" %></div>
    <form method="post" action="<%= request.getContextPath() %>/signup">
        <div class="field">
            <label for="username">Username</label>
            <input type="text" id="username" name="username" required autocomplete="username" />
        </div>
        <div class="field">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" required autocomplete="new-password" />
        </div>
        <button type="submit" class="btn">Register</button>
    </form>
    <p><a href="<%= request.getContextPath() %>/login.jsp">Back to Login</a></p>
</div>
</body>
</html>


