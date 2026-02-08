<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.time.*, java.time.temporal.ChronoUnit" %>
<% if (session.getAttribute("user") == null) { response.sendRedirect("indexpage.jsp"); return; } %>
<!DOCTYPE html>
<html>
<head>
    <title>Billing | Ocean View</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style> @media print { .no-print { display: none; } } </style>
</head>
<body class="bg-light">
<div class="container py-5">
    <div class="col-md-6 mx-auto no-print">
        <div class="card p-4 shadow mb-4">
            <h3>Invoice Generator</h3>
            <form class="d-flex gap-2">
                <input type="text" name="search_id" class="form-control" placeholder="Enter Reservation ID" required>
                <button class="btn btn-dark">Generate</button>
            </form>
        </div>
    </div>

    <% 
        String resId = request.getParameter("search_id");
        if(resId != null) {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ocean_view_db", "root", "");
                     PreparedStatement ps = con.prepareStatement("SELECT * FROM reservations WHERE res_id=?")) {
                    ps.setString(1, resId);
                    ResultSet rs = ps.executeQuery();
                    if(rs.next()) {
                        LocalDate cin = rs.getDate(6).toLocalDate();
                        LocalDate cout = rs.getDate(7).toLocalDate();
                        long nights = ChronoUnit.DAYS.between(cin, cout);
                        if(nights < 1) nights = 1;
                        
                        double rate = rs.getString(5).equalsIgnoreCase("Suite") ? 350 : (rs.getString(5).equalsIgnoreCase("Deluxe") ? 200 : 100);
                        double total = nights * rate;
    %>
        <div class="col-md-8 mx-auto card p-5 shadow border-top border-warning border-5">
            <div class="text-center mb-4">
                <h1 style="color: #c5a059;">Ocean View Resort</h1>
                <p>Galle, Sri Lanka | Official Receipt</p>
            </div>
            <hr>
            <div class="row">
                <div class="col-6"><p><b>Guest:</b> <%=rs.getString(2)%></p><p><b>Room:</b> <%=rs.getString(5)%></p></div>
                <div class="col-6 text-end"><p><b>Receipt #:</b> <%=rs.getString(1)%></p><p><b>Date:</b> <%=LocalDate.now()%></p></div>
            </div>
            <table class="table mt-4">
                <tr class="table-light"><td>Stay Duration</td><td class="text-end"><%=nights%> Nights</td></tr>
                <tr class="table-light"><td>Nightly Rate</td><td class="text-end">$<%=String.format("%.2f", rate)%></td></tr>
                <tr class="h3"><td>Total Due</td><td class="text-end text-success">$<%=String.format("%.2f", total)%></td></tr>
            </table>
            <div class="mt-5 text-center no-print">
                <button onclick="window.print()" class="btn btn-success px-5">Print Invoice</button>
                <a href="Dashboard.jsp" class="btn btn-link">Back to Home</a>
            </div>
        </div>
    <%              } else { out.print("<div class='alert alert-warning col-md-6 mx-auto'>Reservation ID not found.</div>"); }
                }
            } catch(Exception e) { out.print("<div class='alert alert-danger'>" + e.getMessage() + "</div>"); }
        }
    %>
</div>
</body>
</html>