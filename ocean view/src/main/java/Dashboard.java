import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/Dashboard")
public class Dashboard extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);

        // 1. AUTHENTICATION CHECK (Moved from JSP)
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("indexpage.jsp?error=1");
            return;
        }

        // 2. DATA PREPARATION (Optional)
        // You could query your DB here to get stats like "Total Guests" 
        // and pass them to the JSP using request.setAttribute()
        request.setAttribute("serverTime", new java.util.Date());

        // 3. FORWARD TO JSP
        request.getRequestDispatcher("Dashboard.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}