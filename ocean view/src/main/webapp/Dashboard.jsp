<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // AUTHENTICATION CHECK
    if (session.getAttribute("user") == null) {
        response.sendRedirect("indexpage.jsp?error=1");
        return;
    }
%>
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
        .nav-link { color: rgba(255,255,255,0.7); transition: 0.3s; cursor: pointer; }
        .nav-link:hover { color: var(--gold); transform: translateX(5px); }
        .action-card { border: none; border-radius: 15px; transition: 0.3s; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        .action-card:hover { transform: translateY(-5px); box-shadow: 0 10px 20px rgba(197, 160, 89, 0.2); }
        .modal-header { background: var(--ocean); color: white; }
    </style>
</head>
<body class="bg-light d-flex">

<div class="sidebar p-4 shadow">
    <h3 class="mb-5" style="font-family: 'Playfair Display'; color: var(--gold);">Ocean View</h3>
    <ul class="nav flex-column gap-3">
        <li><a href="Dashboard.jsp" class="nav-link"><i class="fas fa-th-large me-2"></i> Dashboard</a></li>
        <li><a href="AddReservation.jsp" class="nav-link"><i class="fas fa-plus-circle me-2"></i> Add Guest</a></li>
        <li><a href="RoomDetails.jsp" class="nav-link"><i class="fas fa-users me-2"></i> Reservations</a></li>
        <li><a href="Billing.jsp" class="nav-link"><i class="fas fa-file-invoice-dollar me-2"></i> Billing</a></li>
        <li><a class="nav-link" data-bs-toggle="modal" data-bs-target="#helpModal"><i class="fas fa-question-circle me-2"></i> Get Help</a></li>
        <li class="mt-5"><a href="indexpage.jsp?logout=1" class="btn btn-outline-danger btn-sm w-100">Logout</a></li>
    </ul>
</div>

<div class="main-content p-5">
    <div class="d-flex justify-content-between align-items-center mb-5">
        <div>
            <h2>Welcome, Staff</h2>
            <p class="text-muted">Ocean View Resort Management System</p>
        </div>
        <div class="d-flex align-items-center gap-3">
            <button class="btn btn-outline-dark btn-sm" data-bs-toggle="modal" data-bs-target="#helpModal">
                <i class="fas fa-info-circle me-1"></i> Help Guide
            </button>
            <span class="badge bg-dark px-3 py-2"><%= new java.util.Date() %></span>
        </div>
    </div>

    <div class="row g-4">
        <div class="col-md-4">
            <a href="AddReservation.jsp" class="text-decoration-none">
                <div class="card action-card p-4 text-center">
                    <i class="fas fa-calendar-check fa-3x text-primary mb-3"></i>
                    <h5 class="text-dark">New Reservation</h5>
                </div>
            </a>
        </div>
        <div class="col-md-4">
            <a href="RoomDetails.jsp" class="text-decoration-none">
                <div class="card action-card p-4 text-center">
                    <i class="fas fa-clipboard-list fa-3x text-success mb-3"></i>
                    <h5 class="text-dark">Active Guests</h5>
                </div>
            </a>
        </div>
        <div class="col-md-4">
            <a href="Billing.jsp" class="text-decoration-none">
                <div class="card action-card p-4 text-center">
                    <i class="fas fa-cash-register fa-3x text-warning mb-3"></i>
                    <h5 class="text-dark">Quick Billing</h5>
                </div>
            </a>
        </div>
    </div>
</div>

<div class="modal fade" id="helpModal" tabindex="-1" aria-labelledby="helpModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content border-0 shadow">
            <div class="modal-header">
                <h5 class="modal-title" id="helpModalLabel"><i class="fas fa-hands-helping me-2"></i> System Help & Guidelines</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body p-4">
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <h6><i class="fas fa-plus-circle text-primary me-2"></i>New Reservations</h6>
                        <p class="small text-muted">Use this to register new guests. Ensure the Check-out date is always after the Check-in date.</p>
                    </div>
                    <div class="col-md-6 mb-3">
                        <h6><i class="fas fa-file-invoice-dollar text-warning me-2"></i>Billing System</h6>
                        <p class="small text-muted">Enter the unique Reservation ID to compute the total stay cost based on room rates.</p>
                    </div>
                    <div class="col-md-6 mb-3">
                        <h6><i class="fas fa-list text-success me-2"></i>Room Details</h6>
                        <p class="small text-muted">View a complete list of current bookings and guest contact information.</p>
                    </div>
                    <div class="col-md-6 mb-3">
                        <h6><i class="fas fa-sign-out-alt text-danger me-2"></i>Exiting</h6>
                        <p class="small text-muted">Always use the 'Logout' button to end your session securely before closing the browser.</p>
                    </div>
                </div>
                <hr>
                <p class="small text-center text-muted">For technical issues, contact the IT department at ext: 101</p>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>