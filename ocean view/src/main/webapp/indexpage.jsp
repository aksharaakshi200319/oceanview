<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String error = "";
    // If the form is submitted
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String user = request.getParameter("username");
        String pass = request.getParameter("password");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ocean_view_db", "root", "")) {
                // Securely check for the staff member
                String sql = "SELECT * FROM staff WHERE username=? AND password=?";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, user);
                ps.setString(2, pass);
                
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    session.setAttribute("user", user);
                    response.sendRedirect("Dashboard.jsp");
                    return; // Stop further execution
                } else {
                    error = "Invalid Username or Password";
                }
            }
        } catch (Exception e) {
            error = "Database Connection Error: " + e.getMessage();
        }
    }
    
    // Handle Logout
    if (request.getParameter("logout") != null) {
        session.invalidate();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Ocean View Resort | Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700&family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        :root { --luxury-gold: #c5a059; --ocean-dark: #0f172a; }
        body, html { height: 100%; margin: 0; font-family: 'Poppins', sans-serif; overflow: hidden; }
        .hero-bg { position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: url('https://images.unsplash.com/photo-1540518614846-7eded433c457?auto=format&fit=crop&w=1920&q=80'); background-size: cover; z-index: -1; }
        .overlay { position: absolute; width: 100%; height: 100%; background: linear-gradient(135deg, rgba(15, 23, 42, 0.9) 0%, rgba(15, 23, 42, 0.4) 100%); }
        .login-section { height: 100vh; display: flex; align-items: center; justify-content: center; }
        .glass-panel { background: rgba(255, 255, 255, 0.05); backdrop-filter: blur(15px); border: 1px solid rgba(255, 255, 255, 0.1); border-radius: 30px; padding: 50px; width: 100%; max-width: 450px; color: white; box-shadow: 0 25px 50px rgba(0,0,0,0.3); }
        .brand-title { font-family: 'Playfair Display', serif; color: var(--luxury-gold); font-size: 2.5rem; }
        .form-control-custom { background: rgba(255, 255, 255, 0.1); border: 1px solid rgba(255, 255, 255, 0.2); border-radius: 12px; padding: 12px; color: white; }
        .btn-gold { background-color: var(--luxury-gold); color: white; font-weight: 600; padding: 14px; border-radius: 12px; border: none; width: 100%; margin-top: 20px; text-transform: uppercase; }
    </style>
</head>
<body>
<div class="hero-bg"><div class="overlay"></div></div>
<div class="container login-section">
    <div class="glass-panel text-center">
        <h1 class="brand-title">Ocean View</h1>
        <p class="text-white-50 mb-5">Resort Management System</p>
        
        <%-- Validation Message --%>
        <% if(!error.isEmpty()) { %>
            <div class="alert alert-danger py-2" style="font-size: 0.8rem; background: rgba(220, 53, 69, 0.2); color: #ff8686; border: none;">
                <%= error %>
            </div>
        <% } %>

        <%-- Note: form action is now blank so it submits to itself for processing --%>
        <form action="" method="POST" class="text-start">
            <div class="mb-4">
                <label class="small ms-2">Username</label>
                <input type="text" name="username" class="form-control form-control-custom" placeholder="Staff ID" required>
            </div>
            <div class="mb-4">
                <label class="small ms-2">Password</label>
                <input type="password" name="password" class="form-control form-control-custom" placeholder="••••••••" required>
            </div>
            <button type="submit" class="btn btn-gold w-100">Authenticate</button>
        </form>
    </div>
</div>
</body>
</html>