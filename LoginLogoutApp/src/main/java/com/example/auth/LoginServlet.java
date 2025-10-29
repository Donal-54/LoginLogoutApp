package com.example.auth;

import org.mindrot.jbcrypt.BCrypt;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || password == null || username.trim().isEmpty() || password.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/error.jsp?msg=Invalid+input");
            return;
        }

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT password FROM users WHERE username = ?")) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String hashed = rs.getString("password");
                    if (hashed != null && BCrypt.checkpw(password, hashed)) {
                        HttpSession session = request.getSession(true);
                        session.setAttribute("username", username);
                        session.setMaxInactiveInterval(30 * 60); // 30 minutes
                        response.sendRedirect(request.getContextPath() + "/welcome.jsp");
                        return;
                    }
                }
            }
        } catch (SQLException e) {
            // Avoid logging sensitive data
            throw new ServletException("Database error during login", e);
        }

        response.sendRedirect(request.getContextPath() + "/error.jsp?msg=Invalid+credentials");
    }
}


