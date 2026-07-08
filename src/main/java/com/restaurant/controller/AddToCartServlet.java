package com.restaurant.controller;

import com.restaurant.daoimpl.MenuDAOImpl;
import com.restaurant.model.Cart;
import com.restaurant.model.Menu;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/cart")
public class AddToCartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        int menuId = Integer.parseInt(request.getParameter("menuId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        MenuDAOImpl dao = new MenuDAOImpl();
        Menu menu = dao.getMenuById(menuId);

        HttpSession session = request.getSession();

        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null) {
            cart = new Cart();
        }

        cart.addItem(menu, quantity);

        session.setAttribute("cart", cart);

        response.sendRedirect("cart.jsp");
    }
}