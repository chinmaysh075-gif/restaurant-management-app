<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.restaurant.model.Cart" %>
<%@ page import="com.restaurant.model.CartItem" %>

<html>
<head>
    <title>Your Cart - Foodie Hub</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <nav class="navbar">
        <a href="restaurants" class="navbar-brand">Foodie Hub</a>
        <div class="navbar-nav">
            <a href="orderHistory" class="nav-link">My Orders</a>
            <a href="cart.jsp" class="nav-link" style="color: var(--text-primary);">Cart</a>
            <a href="profile.jsp" class="nav-link">Profile</a>
            <a href="login.html" class="nav-link">Logout</a>
        </div>
    </nav>

    <div class="container">
        <h2 style="margin-bottom: 2rem; color: var(--accent);">Shopping Cart</h2>

        <div class="glass-panel">
        <%
            Cart cart = (Cart) session.getAttribute("cart");

            if(cart == null || cart.getItems().isEmpty()) {
        %>
            <div class="text-center" style="padding: 40px 0;">
                <h3 style="color: var(--text-secondary); margin-bottom: 20px;">Your cart is empty</h3>
                <a href="restaurants" class="btn btn-primary">Continue Shopping</a>
            </div>
        <%
            } else {
        %>
            <div class="table-responsive">
                <table class="glass-table">
                    <thead>
                        <tr>
                            <th>Item</th>
                            <th>Price</th>
                            <th>Quantity</th>
                            <th>Total</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        for(CartItem item : cart.getItems()) {
                    %>
                        <tr>
                            <td>
                                <div style="display: flex; align-items: center; gap: 15px;">
                                    <img src="<%= item.getMenu().getImagePath() != null ? item.getMenu().getImagePath() : "https://via.placeholder.com/50" %>" style="width: 50px; height: 50px; border-radius: 8px; object-fit: cover;">
                                    <span><%= item.getMenu().getItemName() %></span>
                                </div>
                            </td>
                            <td>₹ <%= item.getMenu().getPrice() %></td>
                            <td><%= item.getQuantity() %></td>
                            <td style="font-weight: 600;">₹ <%= item.getTotalPrice() %></td>
                        </tr>
                    <%
                        }
                    %>
                    </tbody>
                </table>
            </div>

            <div style="display: flex; justify-content: space-between; align-items: center; margin-top: 30px; padding-top: 20px; border-top: 1px solid var(--glass-border);">
                <a href="restaurants" class="btn" style="background: rgba(255,255,255,0.1); color: var(--text-primary);">Back to Menu</a>
                
                <div style="text-align: right;">
                    <div style="font-size: 1.5rem; margin-bottom: 15px;">
                        <span style="color: var(--text-secondary); font-size: 1.1rem; margin-right: 10px;">Grand Total:</span> 
                        <span style="color: var(--success); font-weight: 700;">₹ <%= cart.getGrandTotal() %></span>
                    </div>
                    
                    <form action="checkout" method="post" style="display: inline-block;">
                        <button type="submit" class="btn btn-success" style="padding: 12px 30px; font-size: 1.1rem;">
                            Proceed to Checkout
                        </button>
                    </form>
                </div>
            </div>
        <%
            }
        %>
        </div>
    </div>

</body>
</html>