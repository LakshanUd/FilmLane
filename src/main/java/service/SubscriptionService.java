package service;

import model.Subscription;
import utils.DBConnect;

import java.sql.*;

public class SubscriptionService {

    public Subscription getActiveSubscription(int userId) {
        String sql = "SELECT * FROM subscriptions WHERE user_id = ? AND is_active = TRUE";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Subscription sub = new Subscription();
                sub.setSubscriptionId(rs.getInt("subscription_id"));
                sub.setUserId(rs.getInt("user_id"));
                sub.setPlanName(rs.getString("plan_name"));
                sub.setPrice(rs.getDouble("price"));
                sub.setStartDate(rs.getDate("start_date"));
                sub.setEndDate(rs.getDate("end_date"));
                sub.setActive(rs.getBoolean("is_active"));
                return sub;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean createSubscription(Subscription sub) {
        String sql = "INSERT INTO subscriptions (user_id, plan_name, price, start_date, end_date, is_active) VALUES (?, ?, ?, ?, ?, TRUE)";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, sub.getUserId());
            stmt.setString(2, sub.getPlanName());
            stmt.setDouble(3, sub.getPrice());
            stmt.setDate(4, sub.getStartDate());
            stmt.setDate(5, sub.getEndDate());

            return stmt.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean cancelSubscription(int userId) {
        String sql = "UPDATE subscriptions SET is_active = FALSE WHERE user_id = ? AND is_active = TRUE";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            return stmt.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public void updateUserSubscription(int userId, String newPlan, int durationDays) {
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnect.getConnection();

            // Update only active subscription
            String sql = "UPDATE subscriptions SET plan_name = ?, price = ?, end_date = DATE_ADD(start_date, INTERVAL ? DAY) " +
                         "WHERE user_id = ? AND end_date >= CURDATE()";

            stmt = conn.prepareStatement(sql);
            stmt.setString(1, newPlan);

            // Set price based on plan
            double price = switch (newPlan) {
                case "Standard" -> 14.99;
                case "Premium" -> 19.99;
                default -> 9.99; // Basic
            };
            stmt.setDouble(2, price);
            stmt.setInt(3, durationDays);
            stmt.setInt(4, userId);

            stmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
        	DBConnect.close(conn, stmt, (ResultSet) null);
        }
    }

}
