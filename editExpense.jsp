<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*, db.DBConnection, javax.servlet.http.*" %>

<%
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || sessionObj.getAttribute("user_id") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    int id = Integer.parseInt(request.getParameter("id"));

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    String dateValue = "";
    double amount = 0;
    String description = "";

    try {
        conn = DBConnection.getConnection();
        ps = conn.prepareStatement("SELECT * FROM expenses WHERE id=?");
        ps.setInt(1, id);
        rs = ps.executeQuery();

        if (rs.next()) {
            amount = rs.getDouble("amount");
            description = rs.getString("description");
            if (rs.getDate("date") != null) {
                dateValue = rs.getDate("date").toString();
            }
        } else {
            out.println("Expense not found");
            return;
        }

    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (rs != null) rs.close(); } catch(Exception e) {}
        try { if (ps != null) ps.close(); } catch(Exception e) {}
        try { if (conn != null) conn.close(); } catch(Exception e) {}
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Expense</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/style.css?v=2">
</head>
<body>

<div class="main-container">

    <div class="auth-box">

        <h2>Edit Expense</h2>
        <p class="sub-text">Update your expense details</p>

        <form action="updateExpense" method="post">

            <input type="hidden" name="id" value="<%= id %>">

            <input type="number" step="0.01" name="amount"
                   value="<%= amount %>"
                   placeholder="Amount (&#8377;)" required>

            <input type="date" name="date"
                   value="<%= dateValue %>" required>

            <input type="text" name="description"
                   value="<%= description %>"
                   placeholder="Enter Description">

            <button type="submit">Update Expense</button>

        </form>

        <p class="switch-link">
            <a href="<%= request.getContextPath() %>/viewExpense.jsp">
                &larr; Back to Expenses
            </a>
        </p>

    </div>

</div>

</body>
</html>