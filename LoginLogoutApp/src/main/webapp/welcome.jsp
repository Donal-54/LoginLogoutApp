<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String username = null;
    if (session != null) {
        username = (String) session.getAttribute("username");
    }
    if (username == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp?msg=Please+login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <title>Welcome</title>
    <meta http-equiv="Cache-Control" content="no-store" />
    <meta http-equiv="Pragma" content="no-cache" />
    <meta http-equiv="Expires" content="0" />
    <style>
        body { font-family: Arial, sans-serif; background: #f7f7f7; }
        .container { max-width: 640px; margin: 60px auto; padding: 24px; background: #fff; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,.1); }
        .btn { padding: 8px 14px; background: #c62828; color: #fff; border: none; cursor: pointer; }
        a { color: #1976d2; text-decoration: none; }
    </style>
</head>
<body>
<div class="container">
    <h2>Welcome, <%= username %>!</h2>
    <p>You are successfully logged in.</p>
    <form method="get" action="<%= request.getContextPath() %>/logout">
        <button type="submit" class="btn">Logout</button>
    </form>
</div>
</body>
</html>


