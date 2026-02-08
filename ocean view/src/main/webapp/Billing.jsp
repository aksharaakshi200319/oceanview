<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%-- No need for SQL imports here anymore! --%>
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
            <%-- Make sure action points to your Servlet --%>
            <form action="Billing" method="GET" class="d-flex gap-2">
                <input type="text" name="search_id" class="form-control" placeholder="Enter Reservation ID" required>
                <button class="btn btn-dark">Generate</button>
            </form>
        </div>
    </div>

    <%-- Error Message --%>
    <% if(request.getAttribute("error") != null) { %>
        <div class="alert alert-warning col-md-6 mx-auto"><%= request.getAttribute("error") %></div>
    <% } %>

    <%-- Success: Display Invoice --%>
    <% if(request.getAttribute("found") != null) { %>
        <div class="col-md-8 mx-auto card p-5 shadow border-top border-warning border-5">
            <div class="text-center mb-4">
                <h1 style="color: #c5a059;">Ocean View Resort</h1>
                <p>Galle, Sri Lanka | Official Receipt</p>
            </div>
            <hr>
            <div class="row">
                <div class="col-6">
                    <p><b>Guest:</b> <%= request.getAttribute("guestName") %></p>
                    <p><b>Room:</b> <%= request.getAttribute("roomType") %></p>
                </div>
                <div class="col-6 text-end">
                    <p><b>Receipt #:</b> <%= request.getAttribute("resData") %></p>
                    <p><b>Date:</b> <%= java.time.LocalDate.now() %></p>
                </div>
            </div>
            <table class="table mt-4">
                <tr class="table-light">
                    <td>Stay Duration</td>
                    <td class="text-end"><%= request.getAttribute("nights") %> Nights</td>
                </tr>
                <tr class="table-light">
                    <td>Nightly Rate</td>
                    <td class="text-end">$<%= String.format("%.2f", (Double)request.getAttribute("rate")) %></td>
                </tr>
                <tr class="h3">
                    <td>Total Due</td>
                    <td class="text-end text-success">$<%= String.format("%.2f", (Double)request.getAttribute("total")) %></td>
                </tr>
            </table>
            <div class="mt-5 text-center no-print">
                <button onclick="window.print()" class="btn btn-success px-5">Print Invoice</button>
                <a href="Dashboard.jsp" class="btn btn-link">Back to Home</a>
            </div>
        </div>
    <% } %>
</div>
</body>
</html>