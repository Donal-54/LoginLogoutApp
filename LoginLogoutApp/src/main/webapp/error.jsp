<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <title>Login Error</title>
    <style>
        body { font-family: Arial, sans-serif; background: #fff3f3; }
        .container { max-width: 480px; margin: 60px auto; padding: 24px; background: #fff; border: 1px solid #ffcdd2; border-radius: 8px; }
        .err { color: #c62828; }
        a { color: #1976d2; text-decoration: none; }
    </style>
</head>
<body>
<div class="container">
    <h2 class="err">Invalid credentials</h2>
    <p><%= request.getParameter("msg") != null ? request.getParameter("msg") : "Please try again." %></p>
    <p><a href="<%= request.getContextPath() %>/login.jsp">Back to Login</a></p>
 </div>
</body>
</html>


