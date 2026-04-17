<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*, db.DBConnection, javax.servlet.http.*" %>

<%
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || sessionObj.getAttribute("user_id") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    int userId = (int) sessionObj.getAttribute("user_id");
    double total = 0;

    String labels = "";
    String values = "";

    Connection conn = null;
    PreparedStatement ps = null;
    PreparedStatement gps = null;
    ResultSet rs = null;
    ResultSet grs = null;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Expenses</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/style.css?v=2">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body>

<div class="page-wrapper">

    <div class="table-section">
        <h2 class="page-title">Your Expenses</h2>
        <p class="sub-text">Track and review all your recorded expenses</p>

        <table>
            <tr>
                <th>ID</th>
                <th>Amount</th>
                <th>Category</th>
                <th>Date</th>
                <th>Description</th>
                <th>Action</th>
            </tr>

            <%
                try {
                    conn = DBConnection.getConnection();

                    String sql = "SELECT e.*, c.name AS category_name " +
                                 "FROM expenses e " +
                                 "JOIN categories c ON e.category_id = c.id " +
                                 "WHERE e.user_id=? ORDER BY e.date DESC, e.id DESC";

                    ps = conn.prepareStatement(sql);
                    ps.setInt(1, userId);
                    rs = ps.executeQuery();

                    while (rs.next()) {
                        total += rs.getDouble("amount");
            %>

            <tr>
                <td><%= rs.getInt("id") %></td>
                <td>&#8377; <%= rs.getDouble("amount") %></td>
                <td><%= rs.getString("category_name") %></td>
                <td><%= rs.getDate("date") %></td>
                <td><%= rs.getString("description") %></td>
                <td>
                    <a class="delete-btn"
                       href="<%= request.getContextPath() %>/deleteExpense?id=<%= rs.getInt("id") %>"
                       onclick="return confirm('Are you sure you want to delete this expense?');">
                        Delete
                    </a>
                </td>
            </tr>

            <%
                    }

                    String graphSql = "SELECT c.name, SUM(e.amount) AS total_amount " +
                                      "FROM expenses e " +
                                      "JOIN categories c ON e.category_id = c.id " +
                                      "WHERE e.user_id=? " +
                                      "GROUP BY c.name";

                    gps = conn.prepareStatement(graphSql);
                    gps.setInt(1, userId);
                    grs = gps.executeQuery();

                    while (grs.next()) {
                        labels += "'" + grs.getString("name") + "',";
                        values += grs.getDouble("total_amount") + ",";
                    }

                } catch(Exception e) {
                    e.printStackTrace();
                } finally {
                    try { if (rs != null) rs.close(); } catch(Exception e) {}
                    try { if (grs != null) grs.close(); } catch(Exception e) {}
                    try { if (ps != null) ps.close(); } catch(Exception e) {}
                    try { if (gps != null) gps.close(); } catch(Exception e) {}
                    try { if (conn != null) conn.close(); } catch(Exception e) {}
                }
            %>
        </table>

        <div class="total-box">
            Total Expense: &#8377; <%= total %>
        </div>
    </div>

    <div class="chart-section">
        <h3 class="chart-title">Expense Analysis</h3>
        <div class="chart-container">
            <canvas id="expenseChart"></canvas>
        </div>
    </div>

    <script>
var ctx = document.getElementById('expenseChart').getContext('2d');

new Chart(ctx, {
    type: 'bar',
    data: {
        labels: [<%= labels %>],
        datasets: [{
            label: 'Category-wise Expenses',
            data: [<%= values %>],
            backgroundColor: '#204c72',
            borderColor: '#0f2f4a',
            borderWidth: 1
        }]
    },
    options: {
        responsive: true,
        plugins: {
            legend: {
                display: true
            }
        },
        scales: {
            y: {
                beginAtZero: true
                    }
                }
            }
        });
    </script>

    <div class="bottom-quote">
        "Do not save what is left after spending, spend what is left after saving."
    </div>

    <div class="back-link-box">
        <a href="<%= request.getContextPath() %>/dashboard.jsp">&larr; Back to Dashboard</a>
    </div>

</div>

</body>
</html>