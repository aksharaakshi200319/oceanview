<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.time.*" %>
<%
    if (session.getAttribute("user") == null) { response.sendRedirect("indexpage.jsp"); return; }
    
    String statusMessage = "";
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            LocalDate cin = LocalDate.parse(request.getParameter("check_in"));
            LocalDate cout = LocalDate.parse(request.getParameter("check_out"));
            
            if (!cout.isAfter(cin)) {
                statusMessage = "<div class='alert alert-danger'>Check-out must be after check-in.</div>";
            } else if (cin.isBefore(LocalDate.now())) {
                statusMessage = "<div class='alert alert-danger'>Check-in cannot be in the past.</div>";
            } else {
                Class.forName("com.mysql.cj.jdbc.Driver");
                try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ocean_view_db", "root", "");
                     PreparedStatement ps = con.prepareStatement("INSERT INTO reservations VALUES (?, ?, ?, ?, ?, ?, ?)")) {
                    ps.setString(1, request.getParameter("res_id"));
                    ps.setString(2, request.getParameter("guest_name"));
                    ps.setString(3, request.getParameter("address"));
                    ps.setString(4, request.getParameter("contact"));
                    ps.setString(5, request.getParameter("room_type"));
                    ps.setString(6, request.getParameter("check_in"));
                    ps.setString(7, request.getParameter("check_out"));
                    ps.executeUpdate();
                    statusMessage = "<div class='alert alert-success'>Reservation Registered Successfully!</div>";
                }
            }
        } catch (Exception e) { statusMessage = "<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>"; }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>New Guest | Ocean View</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-5">
    <div class="col-md-8 mx-auto card shadow p-5">
        <h2 class="mb-4">Register New Guest</h2>
        <%= statusMessage %>
        <form method="POST" class="row g-3">
            <div class="col-md-6"><label>Res ID</label><input type="text" name="res_id" class="form-control" required></div>
            <div class="col-md-6"><label>Full Name</label><input type="text" name="guest_name" class="form-control" required></div>
            <div class="col-12"><label>Address</label><input type="text" name="address" class="form-control"></div>
            <div class="col-md-6"><label>Contact</label><input type="text" name="contact" class="form-control" required></div>
            <div class="col-md-6"><label>Room Type</label>
                <select name="room_type" class="form-select"><option>Standard</option><option>Deluxe</option><option>Suite</option></select>
            </div>
            <div class="col-md-6"><label>Check-in</label><input type="date" name="check_in" class="form-control" required></div>
            <div class="col-md-6"><label>Check-out</label><input type="date" name="check_out" class="form-control" required></div>
            <div class="col-12 mt-4">
                <button type="submit" class="btn btn-primary w-100">Save Booking</button>
                <a href="Dashboard.jsp" class="btn btn-link w-100 text-secondary">Back to Menu</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>