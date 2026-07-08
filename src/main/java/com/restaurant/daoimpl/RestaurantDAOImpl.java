package com.restaurant.daoimpl;

import com.restaurant.dao.RestaurantDAO;
import com.restaurant.model.Restaurant;
import com.restaurant.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RestaurantDAOImpl implements RestaurantDAO {

    private Connection con;

    public RestaurantDAOImpl() {
        con = DBConnection.getConnection();
    }

    @Override
    public boolean addRestaurant(Restaurant restaurant) {
        return false;
    }

    @Override
    public Restaurant getRestaurantById(int restaurantId) {
        return null;
    }

    @Override
    public List<Restaurant> getAllRestaurants() {

        List<Restaurant> list = new ArrayList<>();

        String sql = "SELECT * FROM restaurants";

        try {

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(sql);

            while(rs.next()) {

                Restaurant r = new Restaurant();

                r.setRestaurantId(rs.getInt("restaurant_id"));
                r.setName(rs.getString("name"));
                r.setCuisineType(rs.getString("cuisine_type"));
                r.setDeliveryTime(rs.getInt("delivery_time"));
                r.setAddress(rs.getString("address"));
                r.setRating(rs.getDouble("rating"));
                r.setActive(rs.getBoolean("is_active"));
                r.setImagePath(rs.getString("image_path"));

                list.add(r);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public boolean updateRestaurant(Restaurant restaurant) {
        return false;
    }

    @Override
    public boolean deleteRestaurant(int restaurantId) {
        return false;
    }
}