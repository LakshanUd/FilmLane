package service;

import model.Watchlist;
import utils.DBConnect;

import java.sql.*;
import java.util.*;

public class WatchlistService {

    public List<Integer> getWatchlistMovieIdsByUser(int userId) {
        List<Integer> movieIds = new ArrayList<>();
        String sql = "SELECT movie_id FROM watchlist WHERE user_id = ?";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                movieIds.add(rs.getInt("movie_id"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return movieIds;
    }

    public boolean addToWatchlist(int userId, int movieId) {
        String sql = "INSERT IGNORE INTO watchlist (user_id, movie_id) VALUES (?, ?)";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            stmt.setInt(2, movieId);
            return stmt.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean removeFromWatchlist(int userId, int movieId) {
        String sql = "DELETE FROM watchlist WHERE user_id = ? AND movie_id = ?";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            stmt.setInt(2, movieId);
            return stmt.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
