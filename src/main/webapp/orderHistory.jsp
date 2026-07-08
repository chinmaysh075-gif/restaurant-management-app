<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*,com.restaurant.model.Order" %>

<html>
<head>
    <title>Order History - Foodie Hub</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <nav class="navbar">
        <a href="restaurants" class="navbar-brand">Foodie Hub</a>
        <div class="navbar-nav">
            <a href="orderHistory" class="nav-link" style="color: var(--text-primary);">My Orders</a>
            <a href="cart.jsp" class="nav-link">Cart</a>
            <a href="profile.jsp" class="nav-link">Profile</a>
            <a href="login.html" class="nav-link">Logout</a>
        </div>
    </nav>

    <div class="container">
        <h2 style="margin-bottom: 2rem; color: var(--accent);">Your Order History</h2>

        <div class="glass-panel">
        <%
            List<Order> list = (List<Order>) request.getAttribute("orderList");

            if (list == null || list.isEmpty()) {
        %>
            <div class="text-center" style="padding: 40px 0;">
                <h3 style="color: var(--text-secondary); margin-bottom: 20px;">You haven't placed any orders yet.</h3>
                <a href="restaurants" class="btn btn-primary">Start Ordering</a>
            </div>
        <%
            } else {
        %>
            <div class="table-responsive">
                <table class="glass-table">
                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Restaurant ID</th>
                            <th>Date</th>
                            <th>Payment Method</th>
                            <th>Status</th>
                            <th>Total Amount</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        for (Order o : list) {
                    %>
                        <tr>
                            <td style="font-weight: 500;">#<%= o.getOrderId() %></td>
                            <td><%= o.getRestaurantId() %></td>
                            <td style="color: var(--text-secondary);"><%= o.getOrderDate() %></td>
                            <td>
                                <span class="badge" style="background: rgba(255,255,255,0.1);"><%= o.getPaymentMethod() %></span>
                            </td>
                            <td>
                                <% if(o.getStatus().equalsIgnoreCase("Pending")) { %>
                                    <span class="badge" style="background: rgba(245, 158, 11, 0.2); color: var(--warning); margin:0;">⏳ Pending</span>
                                <% } else if(o.getStatus().equalsIgnoreCase("Completed") || o.getStatus().equalsIgnoreCase("Delivered")) { %>
                                    <span class="badge" style="background: rgba(34, 197, 94, 0.2); color: var(--success); margin:0;">✅ <%= o.getStatus() %></span>
                                <% } else { %>
                                    <span class="badge" style="background: rgba(255, 255, 255, 0.1); margin:0;"><%= o.getStatus() %></span>
                                <% } %>
                            </td>
                            <td style="font-weight: 700; color: var(--success);">₹ <%= o.getTotalAmount() %></td>
                        </tr>
                    <%
                        }
                    %>
                    </tbody>
                </table>
            </div>

            <div style="margin-top: 30px; text-align: center;">
                <a href="restaurants" class="btn" style="background: rgba(255,255,255,0.1); color: var(--text-primary);">Back to Restaurants</a>
            </div>
        <%
            }
        %>
        </div>
    </div>

</body>
</html>
