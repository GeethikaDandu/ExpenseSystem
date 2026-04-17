<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*, db.DBConnection, javax.servlet.http.*" %>

<%
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || sessionObj.getAttribute("user_id") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Expense</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/style.css?v=2">
</head>
<body>

<div class="main-container">

    <div class="auth-box">

        <h2>Add Expense</h2>
        <p class="sub-text">Enter your expense details below</p>

        <form action="addExpense" method="post">

            <input type="number" step="0.01" name="amount" placeholder="Amount (&#8377;)" required>

            <select name="category_id" required>
                <option value="">Select Category</option>

                <%
                    Connection conn = null;
                    Statement st = null;
                    ResultSet rs = null;

                    try {
                        conn = DBConnection.getConnection();
                        st = conn.createStatement();
                        rs = st.executeQuery("SELECT * FROM categories");

                        while (rs.next()) {
                %>
                    <option value="<%= rs.getInt("id") %>">
                        <%= rs.getString("name") %>
                    </option>
                <%
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    } finally {
                        try { if (rs != null) rs.close(); } catch (Exception e) {}
                        try { if (st != null) st.close(); } catch (Exception e) {}
                        try { if (conn != null) conn.close(); } catch (Exception e) {}
                    }
                %>
            </select>

            <input type="date" name="date" required>

            <input type="text" name="description" placeholder="Enter Description">

            <button type="submit">Save Expense</button>

        </form>

        <p class="switch-link">
            <a href="<%= request.getContextPath() %>/dashboard.jsp">&larr; Back to Dashboard</a>
        </p>

    </div>

</div>

</body>
</html>