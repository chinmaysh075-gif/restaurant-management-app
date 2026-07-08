package com.restaurant.controller;

import com.restaurant.daoimpl.MenuDAOImpl;
import com.restaurant.model.Menu;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

   @Override
protected void doGet(HttpServletRequest request,
                     HttpServletResponse response)
        throws ServletException, IOException {

    String restaurantIdParam = request.getParameter("restaurantId");

    if (restaurantIdParam == null || restaurantIdParam.trim().isEmpty()) {
        response.sendRedirect("restaurants");   // or "index.jsp" depending on your app
        return;
    }

    int restaurantId = Integer.parseInt(restaurantIdParam);

    MenuDAOImpl dao = new MenuDAOImpl();

    List<Menu> menuList = dao.getMenuByRestaurantId(restaurantId);

    request.setAttribute("menuList", menuList);

    request.getRequestDispatcher("menu.jsp")
           .forward(request, response);

    }
}