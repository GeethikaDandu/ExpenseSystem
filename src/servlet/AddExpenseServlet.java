package servlet;

import db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.*;
import javax.servlet.http.*;

public class AddExpenseServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        int userId = (int) session.getAttribute("user_id");

        String amount = request.getParameter("amount");
        String categoryId = request.getParameter("category_id");
        String date = request.getParameter("date");
        String description = request.getParameter("description");

        try {
            Connection conn = DBConnection.getConnection();

            String sql = "INSERT INTO expenses (user_id, amount, category_id, date, description) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setInt(1, userId);
            ps.setDouble(2, Double.parseDouble(amount));
            ps.setInt(3, Integer.parseInt(categoryId));
            ps.setString(4, date);
            ps.setString(5, description);

            ps.executeUpdate();

            response.sendRedirect("dashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}