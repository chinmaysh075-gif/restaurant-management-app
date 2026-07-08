package com.restaurant.daoimpl;

import com.restaurant.dao.MenuDAO;
import com.restaurant.model.Menu;
import com.restaurant.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MenuDAOImpl implements MenuDAO {

    private Connection con;

    public MenuDAOImpl() {
        con = DBConnection.getConnection();
    }

    @Override
    public boolean addMenu(Menu menu) {
        return false;
    }

@Override
public Menu getMenuById(int menuId) {

    String sql = "SELECT * FROM menu WHERE menu_id=?";

    try {

        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, menuId);

        ResultSet rs = ps.executeQuery();

        if(rs.next()){

            Menu menu = new Menu();

            menu.setMenuId(rs.getInt("menu_id"));
            menu.setRestaurantId(rs.getInt("restaurant_id"));
            menu.setItemName(rs.getString("item_name"));
            menu.setDescription(rs.getString("description"));
            menu.setPrice(rs.getDouble("price"));
            menu.setAvailable(rs.getBoolean("is_available"));
            menu.setImagePath(rs.getString("image_path"));

            return menu;
        }

    } catch(Exception e) {
        e.printStackTrace();
    }

    return null;
}

    @Override
    public List<Menu> getMenuByRestaurantId(int restaurantId) {

        List<Menu> list = new ArrayList<>();

        String sql = "SELECT * FROM menu WHERE restaurant_id=?";

        try {

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, restaurantId);

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {

                Menu menu = new Menu();

                menu.setMenuId(rs.getInt("menu_id"));
                menu.setRestaurantId(rs.getInt("restaurant_id"));
                menu.setItemName(rs.getString("item_name"));
                menu.setDescription(rs.getString("description"));
                menu.setPrice(rs.getDouble("price"));
                menu.setAvailable(rs.getBoolean("is_available"));
                menu.setImagePath(rs.getString("image_path"));

                list.add(menu);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public boolean updateMenu(Menu menu) {
        return false;
    }

    @Override
    public boolean deleteMenu(int menuId) {
        return false;
    }
}