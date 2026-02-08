import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.time.LocalDate;

@WebServlet("/AddReservation")
public class AddReservation extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        // Security check
        if (session.getAttribute("user") == null) {
            response.sendRedirect("indexpage.jsp");
            return;
        }

        String resId = request.getParameter("res_id");
        String guestName = request.getParameter("guest_name");
        String address = request.getParameter("address");
        String contact = request.getParameter("contact");
        String roomType = request.getParameter("room_type");
        String checkIn = request.getParameter("check_in");
        String checkOut = request.getParameter("check_out");

        try {
            LocalDate cin = LocalDate.parse(checkIn);
            LocalDate cout = LocalDate.parse(checkOut);

            // Server-side validation
            if (!cout.isAfter(cin)) {
                request.setAttribute("status", "error");
                request.setAttribute("message", "Check-out must be after check-in.");
            } else if (cin.isBefore(LocalDate.now())) {
                request.setAttribute("status", "error");
                request.setAttribute("message", "Check-in cannot be in the past.");
            } else {
                Class.forName("com.mysql.cj.jdbc.Driver");
                try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ocean_view_db", "root", "");
                     PreparedStatement ps = con.prepareStatement("INSERT INTO reservations VALUES (?, ?, ?, ?, ?, ?, ?)")) {
                    
                    ps.setString(1, resId);
                    ps.setString(2, guestName);
                    ps.setString(3, address);
                    ps.setString(4, contact);
                    ps.setString(5, roomType);
                    ps.setString(6, checkIn);
                    ps.setString(7, checkOut);
                    
                    ps.executeUpdate();
                    request.setAttribute("status", "success");
                    request.setAttribute("message", "Reservation Registered Successfully!");
                }
            }
        } catch (Exception e) {
            request.setAttribute("status", "error");
            request.setAttribute("message", "System Error: " + e.getMessage());
        }

        // Forward back to the JSP to display the message
        request.getRequestDispatcher("AddReservation.jsp").forward(request, response);
    }
}