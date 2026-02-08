<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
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
            <a href="Dashboard" class="btn btn-outline-dark">Back</a>
        </div>
        
        <table class="table table-hover">
            <thead class="table-dark">
                <tr><th>ID</th><th>Guest Name</th><th>Contact</th><th>Room</th><th>Dates</th></tr>
            </thead>
            <tbody>
            <% 
                List<Map<String, String>> guestList = (List<Map<String, String>>) request.getAttribute("guestList");
                if (guestList != null && !guestList.isEmpty()) {
                    for (Map<String, String> guest : guestList) { 
            %>
                <tr>
                    <td><%= guest.get("id") %></td>
                    <td><b><%= guest.get("name") %></b></td>
                    <td><%= guest.get("contact") %></td>
                    <td><span class="badge bg-info text-dark"><%= guest.get("room") %></span></td>
                    <td class="small text-muted"><%= guest.get("dates") %></td>
                </tr>
            <% 
                    } 
                } else if (request.getAttribute("error") != null) { 
            %>
                <tr><td colspan="5" class="text-danger">Error: <%= request.getAttribute("error") %></td></tr>
            <% } else { %>
                <tr><td colspan="5" class="text-center text-muted">No reservations found.</td></tr>
            <% } %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>