package com.restaurant.model;

import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.Map;

public class Cart {

    private Map<Integer, CartItem> items = new LinkedHashMap<>();

    public void addItem(Menu menu, int quantity) {

        if (items.containsKey(menu.getMenuId())) {

            CartItem item = items.get(menu.getMenuId());
            item.setQuantity(item.getQuantity() + quantity);

        } else {

            items.put(menu.getMenuId(),
                    new CartItem(menu, quantity));
        }
    }

    public Collection<CartItem> getItems() {
        return items.values();
    }

    public double getGrandTotal() {

        double total = 0;

        for (CartItem item : items.values()) {

            total += item.getTotalPrice();
        }

        return total;
    }
    public void clearCart() {
    items.clear();
}

public void removeItem(int menuId) {
    items.remove(menuId);
}

public void updateQuantity(int menuId, int quantity) {

    if (items.containsKey(menuId)) {

        if (quantity <= 0) {
            items.remove(menuId);
        } else {
            items.get(menuId).setQuantity(quantity);
        }
    }
}
}