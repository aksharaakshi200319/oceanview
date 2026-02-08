<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<% if (session.getAttribute("user") == null) { response.sendRedirect("indexpage.jsp"); return; } %>
<!DOCTYPE html>
<html>
<head>
    <title>Guest Records | Ocean View</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="card shadow p-4 border-0">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2>Guest Records</h2>
            <a href="Dashboard.jsp" class="btn btn-outline-dark">Back</a>
        </div>
        <table class="table table-hover">
            <thead class="table-dark"><tr><th>ID</th><th>Guest Name</th><th>Contact</th><th>Room</th><th>Dates</th></tr></thead>
            <tbody>
            <% 
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ocean_view_db", "root", "");
                     Statement st = con.createStatement();
                     ResultSet rs = st.executeQuery("SELECT * FROM reservations")) {
                    while(rs.next()) { %>
                        <tr>
                            <td><%=rs.getString(1)%></td>
                            <td><b><%=rs.getString(2)%></b></td>
                            <td><%=rs.getString(4)%></td>
                            <td><span class="badge bg-info"><%=rs.getString(5)%></span></td>
                            <td class="small text-muted"><%=rs.getString(6)%> to <%=rs.getString(7)%></td>
                        </tr>
                    <% } 
                }
            } catch(Exception e) { out.print("<tr><td colspan='5' class='text-danger'>Error: " + e.getMessage() + "</td></tr>"); } %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>