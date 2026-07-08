<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Order Success - Foodie Hub</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body style="display: flex; justify-content: center; align-items: center; min-height: 100vh;">
    <div class="glass-panel text-center" style="max-width: 500px; padding: 40px;">
        <div style="font-size: 4rem; margin-bottom: 20px;">🎉</div>
        
        <h2 style="color: var(--success); margin-bottom: 15px;">Order Placed Successfully!</h2>
        
        <p style="color: var(--text-secondary); margin-bottom: 30px; line-height: 1.6;">
            Thank you for your order! The restaurant has received it and will start preparing your delicious food shortly.
        </p>
        
        <div style="display: flex; gap: 15px; justify-content: center;">
            <a href="orderHistory" class="btn btn-primary">Track Order</a>
            <a href="restaurants" class="btn" style="background: rgba(255,255,255,0.1); color: var(--text-primary);">Back to Home</a>
        </div>
    </div>
</body>
</html>