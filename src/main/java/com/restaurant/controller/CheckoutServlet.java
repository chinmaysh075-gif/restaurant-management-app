package com.restaurant.controller;

import com.restaurant.daoimpl.OrderDAOImpl;
import com.restaurant.daoimpl.OrderItemDAOImpl;
import com.restaurant.model.Cart;
import com.restaurant.model.CartItem;
import com.restaurant.model.Order;
import com.restaurant.model.OrderItem;
import com.restaurant.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.html");
            return;
        }

        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null || cart.getItems().isEmpty()) {
            response.sendRedirect("cart.jsp");
            return;
        }

        int restaurantId = cart.getItems().iterator().next().getMenu().getRestaurantId();

        Order order = new Order();
        order.setUserId(user.getUserId());
        order.setRestaurantId(restaurantId);
        order.setTotalAmount(cart.getGrandTotal());
        order.setStatus("Pending");
        order.setPaymentMethod("Credit Card"); // Default or we could get from request

        OrderDAOImpl orderDAO = new OrderDAOImpl();
        boolean orderPlaced = orderDAO.placeOrder(order);

        if (orderPlaced) {
            OrderItemDAOImpl orderItemDAO = new OrderItemDAOImpl();
            for (CartItem cartItem : cart.getItems()) {
                OrderItem orderItem = new OrderItem();
                orderItem.setOrderId(order.getOrderId());
                orderItem.setMenuId(cartItem.getMenu().getMenuId());
                orderItem.setQuantity(cartItem.getQuantity());
                orderItem.setItemTotal(cartItem.getTotalPrice());
                orderItemDAO.addOrderItem(orderItem);
            }
        }

        session.setAttribute("lastOrder", cart);
        cart.clearCart();

        response.sendRedirect("orderSuccess.jsp");
    }
}