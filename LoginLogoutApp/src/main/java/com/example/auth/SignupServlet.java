package com.example.auth;

import org.mindrot.jbcrypt.BCrypt;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

@WebServlet(name = "SignupServlet", urlPatterns = {"/signup"})
public class SignupServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || password == null || username.trim().isEmpty() || password.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/register.jsp?error=Invalid+input");
            return;
        }

        String hashed = BCrypt.hashpw(password, BCrypt.gensalt(12));
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement("INSERT INTO users(username, password) VALUES(?, ?)");) {
            ps.setString(1, username);
            ps.setString(2, hashed);
            ps.executeUpdate();
        } catch (SQLException e) {
            String code = e.getSQLState();
            // 23000 is integrity constraint violation (duplicate key)
            if (code != null && code.startsWith("23")) {
                response.sendRedirect(request.getContextPath() + "/register.jsp?error=Username+already+exists");
                return;
            }
            throw new ServletException("Database error during signup", e);
        }

        response.sendRedirect(request.getContextPath() + "/login.jsp?msg=Registration+successful.+Please+login");
    }
}


