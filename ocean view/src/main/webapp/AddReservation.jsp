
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
 
        <form action="${pageContext.request.contextPath}/AddReservation" method="POST" class="row g-3">
            <div class="col-md-6"><label>Res ID</label><input type="text" name="res_id" class="form-control" required></div>
            <div class="col-md-6"><label>Full Name</label><input type="text" name="guest_name" class="form-control" required></div>
            <div class="col-12"><label>Address</label><input type="text" name="address" class="form-control"></div>
            <div class="col-md-6"><label>Contact</label><input type="text" name="contact" class="form-control" required></div>
            <div class="col-md-6"><label>Room Type</label>
                <select name="room_type" class="form-select"><option>Standard</option><option>Deluxe</option><option>Suite</option></select>
            </div>
           <div class="col-md-6">
    <label>Check-in</label>
    <input type="date" name="check_in" id="check_in" class="form-control" required>
</div>
<div class="col-md-6">
    <label>Check-out</label>
    <input type="date" name="check_out" id="check_out" class="form-control" required disabled>
</div>
            <div class="col-12 mt-4">
                <button type="submit" class="btn btn-primary w-100">Save Booking</button>
                <a href="Dashboard.jsp" class="btn btn-link w-100 text-secondary">Back to Menu</a>
            </div>
            
            <%-- Display message from Servlet --%>
<% 
    String status = (String) request.getAttribute("status");
    String message = (String) request.getAttribute("message");
    if(status != null) { 
%>
    <div class="alert alert-<%= status.equals("success") ? "success" : "danger" %> alert-dismissible fade show" role="alert">
        <%= message %>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
    </div>
<% } %>
        </form>
    </div>
</div>


<script>
    const checkInInput = document.getElementById('check_in');
    const checkOutInput = document.getElementById('check_out');

    // Set minimum Check-in to today
    const today = new Date().toISOString().split('T')[0];
    checkInInput.setAttribute('min', today);

    checkInInput.addEventListener('change', function() {
        if (this.value) {
            // Enable Check-out once Check-in is picked
            checkOutInput.disabled = false;
            
            // Set min Check-out to Check-in date + 1 day
            let selectedDate = new Date(this.value);
            selectedDate.setDate(selectedDate.getDate() + 1);
            
            const minCheckOut = selectedDate.toISOString().split('T')[0];
            checkOutInput.setAttribute('min', minCheckOut);
            
            // Clear Check-out if it's now invalid
            if (checkOutInput.value && checkOutInput.value < minCheckOut) {
                checkOutInput.value = '';
            }
        } else {
            checkOutInput.disabled = true;
            checkOutInput.value = '';
        }
    });
</script>
</body>
</html>