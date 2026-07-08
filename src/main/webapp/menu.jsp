<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*,com.restaurant.model.Menu" %>

<html>
<head>
    <title>Menu - Foodie Hub</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <nav class="navbar">
        <a href="restaurants" class="navbar-brand">Foodie Hub</a>
        <div class="navbar-nav">
            <a href="orderHistory" class="nav-link">My Orders</a>
            <a href="cart.jsp" class="nav-link">Cart</a>
            <a href="profile.jsp" class="nav-link">Profile</a>
            <a href="login.html" class="nav-link">Logout</a>
        </div>
    </nav>

    <div class="container">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem;">
            <h2 style="color: var(--accent); margin: 0;">Restaurant Menu</h2>
            <a href="restaurants" class="btn btn-primary" style="background: rgba(255,255,255,0.1);">Back to Restaurants</a>
        </div>
        
        <div class="grid-container">
            <%
                List<Menu> list = (List<Menu>)request.getAttribute("menuList");
                if (list != null && !list.isEmpty()) {
                    for(Menu m : list) {
            %>
            <div class="card">
                <img src="<%= m.getImagePath() != null ? m.getImagePath() : "https://via.placeholder.com/350x200" %>" alt="<%= m.getItemName() %>" class="card-img-top">
                
                <div class="card-body">
                    <h3 class="card-title"><%= m.getItemName() %></h3>
                    <p class="card-text"><%= m.getDescription() != null ? m.getDescription() : "Delicious food item prepared fresh." %></p>
                    
                    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 15px;">
                        <span style="font-size: 1.25rem; font-weight: 600; color: var(--success);">₹<%= m.getPrice() %></span>
                        <% if (m.isAvailable()) { %>
                            <span class="badge" style="background: rgba(34, 197, 94, 0.2); color: var(--success); margin: 0;">Available</span>
                        <% } else { %>
                            <span class="badge" style="background: rgba(239, 68, 68, 0.2); color: var(--danger); margin: 0;">Out of Stock</span>
                        <% } %>
                    </div>
                    
                    <% if (m.isAvailable()) { %>
                    <form action="cart" method="post" style="margin-top: auto; display: flex; gap: 10px;">
                        <input type="hidden" name="action" value="add">
                        <input type="hidden" name="menuId" value="<%= m.getMenuId() %>">
                        <input type="number" name="quantity" value="1" min="1" class="form-control" style="width: 80px;">
                        <button type="submit" class="btn btn-success" style="flex-grow: 1;">Add to Cart</button>
                    </form>
                    <% } else { %>
                        <button class="btn" style="background: rgba(255,255,255,0.1); color: var(--text-secondary); width: 100%; cursor: not-allowed;" disabled>Unavailable</button>
                    <% } %>
                </div>
            </div>
            <%
                    }
                } else {
            %>
            <div class="glass-panel text-center" style="grid-column: 1 / -1;">
                <p>No menu items available for this restaurant.</p>
            </div>
            <%
                }
            %>
        </div>
    </div>

</body>
</html>