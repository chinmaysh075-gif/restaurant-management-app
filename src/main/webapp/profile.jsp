<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.restaurant.model.User" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.html");
        return;
    }
%>

<html>
<head>
    <title>My Profile - Foodie Hub</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .profile-header {
            display: flex;
            align-items: center;
            gap: 20px;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid var(--glass-border);
        }
        
        .avatar {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: var(--accent);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            font-weight: bold;
            color: white;
            text-transform: uppercase;
        }

        .info-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .info-item {
            background: rgba(255, 255, 255, 0.02);
            padding: 15px;
            border-radius: 10px;
            border: 1px solid rgba(255, 255, 255, 0.05);
        }

        .info-label {
            font-size: 0.85rem;
            color: var(--text-secondary);
            margin-bottom: 5px;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        .info-value {
            font-size: 1.1rem;
            color: var(--text-primary);
            font-weight: 500;
        }
    </style>
</head>
<body>

    <nav class="navbar">
        <a href="restaurants" class="navbar-brand">Foodie Hub</a>
        <div class="navbar-nav">
            <a href="orderHistory" class="nav-link">My Orders</a>
            <a href="cart.jsp" class="nav-link">Cart</a>
            <a href="profile.jsp" class="nav-link" style="color: var(--text-primary);">Profile</a>
            <a href="login.html" class="nav-link">Logout</a>
        </div>
    </nav>

    <div class="container" style="max-width: 800px; margin-top: 40px;">
        <h2 style="margin-bottom: 2rem; color: var(--accent);">User Profile</h2>

        <div class="glass-panel">
            <div class="profile-header">
                <div class="avatar">
                    <%= user.getUsername().substring(0, 1) %>
                </div>
                <div>
                    <h3 style="margin: 0; font-size: 1.8rem;"><%= user.getUsername() %></h3>
                    <span class="badge" style="background: rgba(56, 189, 248, 0.2); color: var(--accent); margin-top: 8px;"><%= user.getRole() %> Account</span>
                </div>
            </div>

            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Email Address</div>
                    <div class="info-value"><%= user.getEmail() != null ? user.getEmail() : "N/A" %></div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">Delivery Address</div>
                    <div class="info-value"><%= user.getAddress() != null ? user.getAddress() : "N/A" %></div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">Account Created</div>
                    <div class="info-value"><%= user.getCreatedDate() != null ? user.getCreatedDate() : "N/A" %></div>
                </div>
                
                <div class="info-item">
                    <div class="info-label">Last Login</div>
                    <div class="info-value"><%= user.getLastLoginDate() != null ? user.getLastLoginDate() : "N/A" %></div>
                </div>
            </div>
            
            <div style="margin-top: 30px; text-align: center;">
                <a href="restaurants" class="btn" style="background: rgba(255,255,255,0.1); color: var(--text-primary);">Back to Home</a>
            </div>
        </div>
    </div>

</body>
</html>
