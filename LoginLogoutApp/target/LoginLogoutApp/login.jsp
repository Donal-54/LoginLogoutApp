<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <meta http-equiv="Content-Security-Policy" content="default-src 'self'; style-src 'self' 'unsafe-inline'"> 
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Login</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f7f7f7; }
        .container { max-width: 360px; margin: 60px auto; padding: 24px; background: #fff; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,.1); }
        h2 { margin-top: 0; }
        .field { margin: 12px 0; }
        label { display: block; margin-bottom: 6px; }
        input[type=text], input[type=password] { width: 100%; padding: 10px; box-sizing: border-box; }
        .btn { width: 100%; padding: 10px; background: #1976d2; color: #fff; border: none; cursor: pointer; }
        .msg { color: #2e7d32; margin-bottom: 12px; }
        .err { color: #c62828; margin-bottom: 12px; }
        .actions { display: flex; justify-content: space-between; margin-top: 8px; }
        a { text-decoration: none; color: #1976d2; }
    </style>
    <script>
        if (location.protocol !== 'https:' && location.hostname !== 'localhost') {
            // Recommend HTTPS in production
            console.warn('Use HTTPS in production for secure credentials transmission.');
        }
    </script>
    <meta http-equiv="Cache-Control" content="no-store" />
    <meta http-equiv="Pragma" content="no-cache" />
    <meta http-equiv="Expires" content="0" />
    <meta http-equiv="X-Content-Type-Options" content="nosniff" />
</head>
<body>
<div class="container">
    <h2>Login</h2>
    <div class="msg"><%= request.getParameter("msg") != null ? request.getParameter("msg") : "" %></div>
    <div class="err"><%= request.getParameter("error") != null ? request.getParameter("error") : "" %></div>
    <form method="post" action="<%= request.getContextPath() %>/login">
        <div class="field">
            <label for="username">Username</label>
            <input type="text" id="username" name="username" required autocomplete="username" />
        </div>
        <div class="field">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" required autocomplete="current-password" />
        </div>
        <button type="submit" class="btn">Login</button>
    </form>
    <div class="actions">
        <a href="register.jsp">Register</a>
    </div>
 </div>
</div>
</body>
</html>


