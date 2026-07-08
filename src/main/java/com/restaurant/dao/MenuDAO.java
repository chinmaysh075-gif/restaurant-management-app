package com.restaurant.dao;

import java.util.List;
import com.restaurant.model.Menu;

public interface MenuDAO {

    boolean addMenu(Menu menu);

    Menu getMenuById(int menuId);

    List<Menu> getMenuByRestaurantId(int restaurantId);

    boolean updateMenu(Menu menu);

    boolean deleteMenu(int menuId);
}