package service;

import model.Card;
import utils.DBConnect;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CardService {

    public boolean addCard(Card card) {
        String sql = "INSERT INTO cards (user_id, card_number, cardholder_name, expiry_date, cvv) VALUES (?, ?, ?, ?, ?)";
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnect.getConnection();
            stmt = conn.prepareStatement(sql);

            stmt.setInt(1, card.getUserId());
            stmt.setString(2, card.getCardNumber());
            stmt.setString(3, card.getCardholderName());
            stmt.setString(4, card.getExpiryDate());
            stmt.setString(5, card.getCvv());

            return stmt.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        } finally {
            DBConnect.close(conn, stmt);
        }
    }

    public List<Card> getCardsByUserId(int userId) {
        List<Card> cards = new ArrayList<>();
        String sql = "SELECT * FROM cards WHERE user_id = ?";
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnect.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, userId);
            rs = stmt.executeQuery();

            while (rs.next()) {
                Card card = new Card();
                card.setId(rs.getInt("id"));
                card.setUserId(rs.getInt("user_id"));
                card.setCardNumber(rs.getString("card_number"));
                card.setCardholderName(rs.getString("cardholder_name"));
                card.setExpiryDate(rs.getString("expiry_date"));
                card.setCvv(rs.getString("cvv"));
                cards.add(card);
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBConnect.close(conn, stmt, rs);
        }

        return cards;
    }

    public Card getCardById(int cardId) {
        String sql = "SELECT * FROM cards WHERE id = ?";
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnect.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, cardId);
            rs = stmt.executeQuery();

            if (rs.next()) {
                Card card = new Card();
                card.setId(rs.getInt("id"));
                card.setUserId(rs.getInt("user_id"));
                card.setCardNumber(rs.getString("card_number"));
                card.setCardholderName(rs.getString("cardholder_name"));
                card.setExpiryDate(rs.getString("expiry_date"));
                card.setCvv(rs.getString("cvv"));
                return card;
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            DBConnect.close(conn, stmt, rs);
        }

        return null;
    }

    public boolean updateCard(Card card) {
        String sql = "UPDATE cards SET card_number = ?, cardholder_name = ?, expiry_date = ?, cvv = ? WHERE id = ? AND user_id = ?";
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnect.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, card.getCardNumber());
            stmt.setString(2, card.getCardholderName());
            stmt.setString(3, card.getExpiryDate());
            stmt.setString(4, card.getCvv());
            stmt.setInt(5, card.getId());
            stmt.setInt(6, card.getUserId());

            return stmt.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        } finally {
            DBConnect.close(conn, stmt);
        }
    }

    public boolean deleteCard(int cardId, int userId) {
        String sql = "DELETE FROM cards WHERE id = ? AND user_id = ?";
        Connection conn = null;
        PreparedStatement stmt = null;

        try {
            conn = DBConnect.getConnection();
            stmt = conn.prepareStatement(sql);
            stmt.setInt(1, cardId);
            stmt.setInt(2, userId);

            return stmt.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        } finally {
            DBConnect.close(conn, stmt);
        }
    }
}
