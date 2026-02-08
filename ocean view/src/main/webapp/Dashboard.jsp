<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard | Ocean View</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        :root { --ocean: #0f172a; --gold: #c5a059; }
        .sidebar { background: var(--ocean); min-height: 100vh; color: white; width: 250px; position: fixed; }
        .main-content { margin-left: 250px; width: 100%; }
        .nav-link { color: rgba(255,255,255,0.7); transition: 0.3s; cursor: pointer; text-decoration: none; display: block; padding: 10px; }
        .nav-link:hover { color: var(--gold); transform: translateX(5px); }
        .action-card { border: none; border-radius: 15px; transition: 0.3s; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        .action-card:hover { transform: translateY(-5px); box-shadow: 0 10px 20px rgba(197, 160, 89, 0.2); }
    </style>
</head>
<body class="bg-light d-flex">

<div class="sidebar p-4 shadow">
    <h3 class="mb-5" style="font-family: 'Playfair Display'; color: var(--gold);">Ocean View</h3>
    <ul class="nav flex-column gap-3">
        <li><a href="Dashboard" class="nav-link"><i class="fas fa-th-large me-2"></i> Dashboard</a></li>
        <li><a href="AddReservation" class="nav-link"><i class="fas fa-plus-circle me-2"></i> Add Guest</a></li>
        <li><a href="roomdetails" class="nav-link"><i class="fas fa-users me-2"></i> Reservations</a></li>
        <li><a href="Billing" class="nav-link"><i class="fas fa-file-invoice-dollar me-2"></i> Billing</a></li>
        <li class="mt-5"><a href="index?logout=1" class="btn btn-outline-danger btn-sm w-100">Logout</a></li>
    </ul>
</div>

<div class="main-content p-5">
    <div class="d-flex justify-content-between align-items-center mb-5">
        <div>
            <h2>Welcome, <%= session.getAttribute("user") %></h2>
            <p class="text-muted">Ocean View Resort Management System</p>
        </div>
        <div class="d-flex align-items-center gap-3">
            <span class="badge bg-dark px-3 py-2">
                <%-- Fallback if serverTime attribute is null --%>
                <%= request.getAttribute("serverTime") != null ? request.getAttribute("serverTime") : new java.util.Date() %>
            </span>
        </div>
    </div>

    <div class="row g-4">
        <div class="col-md-4">
            <a href="AddReservation" class="text-decoration-none">
                <div class="card action-card p-4 text-center">
                    <i class="fas fa-calendar-check fa-3x text-primary mb-3"></i>
                    <h5 class="text-dark">New Reservation</h5>
                </div>
            </a>
        </div>
        <div class="col-md-4">
            <a href="roomdetails" class="text-decoration-none">
                <div class="card action-card p-4 text-center">
                    <i class="fas fa-users fa-3x text-success mb-3"></i>
                    <h5 class="text-dark">View Records</h5>
                </div>
            </a>
        </div>
        <div class="col-md-4">
            <a href="Billing" class="text-decoration-none">
                <div class="card action-card p-4 text-center">
                    <i class="fas fa-file-invoice-dollar fa-3x text-warning mb-3"></i>
                    <h5 class="text-dark">Billing</h5>
                </div>
            </a>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>