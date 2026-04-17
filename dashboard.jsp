<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*, db.DBConnection, javax.servlet.http.*" %>

<%
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || sessionObj.getAttribute("user_id") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    int userId = (int) sessionObj.getAttribute("user_id");
    String username = (String) sessionObj.getAttribute("username");

    double total = 0;
    double todayTotal = 0;

    Connection conn = null;
    PreparedStatement totalPs = null;
    PreparedStatement todayPs = null;
    ResultSet totalRs = null;
    ResultSet todayRs = null;

    try {
        conn = DBConnection.getConnection();

        // TOTAL
        totalPs = conn.prepareStatement(
            "SELECT SUM(amount) FROM expenses WHERE user_id=?"
        );
        totalPs.setInt(1, userId);
        totalRs = totalPs.executeQuery();
        if (totalRs.next()) {
            total = totalRs.getDouble(1);
        }

        // TODAY
        java.sql.Date today = new java.sql.Date(System.currentTimeMillis());
        todayPs = conn.prepareStatement(
            "SELECT SUM(amount) FROM expenses WHERE user_id=? AND date=?"
        );
        todayPs.setInt(1, userId);
        todayPs.setDate(2, today);
        todayRs = todayPs.executeQuery();
        if (todayRs.next()) {
            todayTotal = todayRs.getDouble(1);
        }

    } catch(Exception e) {
        e.printStackTrace();
    } finally {
        try { if (totalRs != null) totalRs.close(); } catch(Exception e) {}
        try { if (todayRs != null) todayRs.close(); } catch(Exception e) {}
        try { if (totalPs != null) totalPs.close(); } catch(Exception e) {}
        try { if (todayPs != null) todayPs.close(); } catch(Exception e) {}
        try { if (conn != null) conn.close(); } catch(Exception e) {}
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/style.css?v=3">
</head>

<body>

<div class="main-container">

    <div class="dashboard-box">

        <h2>Welcome, <%= username %> 👋</h2>
        <p class="sub-text">Track your daily and total expenses easily</p>

        <!-- CARDS -->
        <div class="card-row">
            <div class="card">
                <h3>Today's Expense</h3>
                <p>&#8377; <%= todayTotal %></p>
            </div>

            <div class="card">
                <h3>Total Expense</h3>
                <p>&#8377; <%= total %></p>
            </div>
        </div>

        <!-- 🔥 CIRCLE BUTTONS -->
        <div class="circle-container">

            <a href="<%= request.getContextPath() %>/addExpense.jsp" class="circle-btn blue">
                <span>+</span>
                <p>Add</p>
            </a>

            <a href="<%= request.getContextPath() %>/viewExpense.jsp" class="circle-btn green">
                <span>📊</span>
                <p>View</p>
            </a>

            <a href="<%= request.getContextPath() %>/logout.jsp" class="circle-btn red">
                <span>⎋</span>
                <p>Logout</p>
            </a>

        </div>

        <p class="quote">"Track your expenses, control your future."</p>

    </div>

</div>

</body>
</html>