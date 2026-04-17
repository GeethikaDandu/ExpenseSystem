package servlet;

import db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.*;
import javax.servlet.http.*;

public class UpdateExpenseServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String amount = request.getParameter("amount");
        String date = request.getParameter("date");
        String description = request.getParameter("description");

        try {
            Connection conn = DBConnection.getConnection();

            String sql = "UPDATE expenses SET amount=?, date=?, description=? WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setDouble(1, Double.parseDouble(amount));
            ps.setString(2, date);
            ps.setString(3, description);
            ps.setInt(4, id);

            ps.executeUpdate();

            response.sendRedirect("viewExpense.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}