import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.*;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

@WebServlet("/Billing")
public class Billing extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        // Security check
        if (session.getAttribute("user") == null) {
            response.sendRedirect("indexpage.jsp");
            return;
        }

        String resId = request.getParameter("search_id");
        if (resId != null && !resId.isEmpty()) {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ocean_view_db", "root", "");
                     PreparedStatement ps = con.prepareStatement("SELECT * FROM reservations WHERE res_id=?")) {
                    
                    ps.setString(1, resId);
                    ResultSet rs = ps.executeQuery();
                    
                    if (rs.next()) {
                        // Perform Calculations
                        LocalDate cin = rs.getDate(6).toLocalDate();
                        LocalDate cout = rs.getDate(7).toLocalDate();
                        long nights = ChronoUnit.DAYS.between(cin, cout);
                        if (nights < 1) nights = 1;

                        String roomType = rs.getString(5);
                        double rate = roomType.equalsIgnoreCase("Suite") ? 350 : (roomType.equalsIgnoreCase("Deluxe") ? 200 : 100);
                        double total = nights * rate;

                        // Pass data to JSP
                        request.setAttribute("resData", rs.getString(1)); // ID
                        request.setAttribute("guestName", rs.getString(2));
                        request.setAttribute("roomType", roomType);
                        request.setAttribute("nights", nights);
                        request.setAttribute("rate", rate);
                        request.setAttribute("total", total);
                        request.setAttribute("found", true);
                    } else {
                        request.setAttribute("error", "Reservation ID not found.");
                    }
                }
            } catch (Exception e) {
                request.setAttribute("error", "Database Error: " + e.getMessage());
            }
        }
        
        // Forward back to JSP
        request.getRequestDispatcher("Billing.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}