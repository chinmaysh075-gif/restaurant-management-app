<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*,com.restaurant.model.Restaurant" %>

<html>
<head>
    <title>Restaurants - Foodie Hub</title>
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
        <h2 style="margin-bottom: 2rem; color: var(--accent);">Available Restaurants</h2>
        
        <div class="grid-container">
            <%
                List<Restaurant> list = (List<Restaurant>)request.getAttribute("restaurants");
                if (list != null) {
                    for(Restaurant r : list) {
            %>
            <div class="card">
                <img src="<%= r.getImagePath() != null ? r.getImagePath() : "https://via.placeholder.com/350x200" %>" alt="<%= r.getName() %>" class="card-img-top">
                <div class="card-body">
                    <h3 class="card-title"><%= r.getName() %></h3>
                    <div style="margin-bottom: 15px;">
                        <span class="badge"><%= r.getCuisineType() %></span>
                        <span class="badge" style="background: rgba(245, 158, 11, 0.2); color: var(--warning);">⭐ <%= r.getRating() %></span>
                        <span class="badge" style="background: rgba(34, 197, 94, 0.2); color: var(--success);">⏱️ <%= r.getDeliveryTime() %> mins</span>
                    </div>
                    
                    <form action="menu" method="get" style="margin-top: auto;">
                        <input type="hidden" name="restaurantId" value="<%= r.getRestaurantId() %>">
                        <button type="submit" class="btn btn-primary" style="width: 100%;">View Menu</button>
                    </form>
                </div>
            </div>
            <%
                    }
                } else {
            %>
            <p>No restaurants available at the moment.</p>
            <%
                }
            %>
        </div>
    </div>

</body>
</html>