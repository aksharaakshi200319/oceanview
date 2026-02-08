import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;

@WebServlet("/roomdetails")
public class roomdetails extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        if (session.getAttribute("user") == null) {
            response.sendRedirect("indexpage.jsp");
            return;
        }

        // We use a List of Maps to hold our data
        List<Map<String, String>> guestList = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ocean_view_db", "root", "");
                 Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery("SELECT * FROM reservations")) {
                
                while(rs.next()) {
                    Map<String, String> row = new HashMap<>();
                    row.put("id", rs.getString(1));
                    row.put("name", rs.getString(2));
                    row.put("contact", rs.getString(4));
                    row.put("room", rs.getString(5));
                    row.put("dates", rs.getString(6) + " to " + rs.getString(7));
                    guestList.add(row);
                }
            }
        } catch (Exception e) {
            request.setAttribute("error", e.getMessage());
        }

        // Send the list to the JSP
        request.setAttribute("guestList", guestList);
        request.getRequestDispatcher("RoomDetails.jsp").forward(request, response);
    }
}