package service;

import model.Movie;
import utils.DBConnect;

import java.sql.*;
import java.util.*;

public class MovieService {

    public List<Movie> getAllMovies() {
        List<Movie> movies = new ArrayList<>();
        String sql = "SELECT * FROM movies";

        try (Connection conn = DBConnect.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Movie movie = new Movie();
                movie.setMovieId(rs.getInt("movie_id"));
                movie.setTitle(rs.getString("title"));
                movie.setDescription(rs.getString("description"));
                movie.setReleaseYear(rs.getInt("release_year"));
                movie.setGenreId(rs.getInt("genre_id"));
                movie.setPosterUrl(rs.getString("poster_url"));
                movie.setVideoUrl(rs.getString("video_url"));
                movie.setRequiredPlan(rs.getString("required_plan"));

                movies.add(movie);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return movies;
    }

    public boolean addMovie(Movie movie) {
    	String sql = "INSERT INTO movies (title, description, release_year, genre_id, poster_url, video_url, required_plan) VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, movie.getTitle());
            stmt.setString(2, movie.getDescription());
            stmt.setInt(3, movie.getReleaseYear());
            stmt.setInt(4, movie.getGenreId());
            stmt.setString(5, movie.getPosterUrl());
            stmt.setString(6, movie.getVideoUrl());
            stmt.setString(7, movie.getRequiredPlan());

            return stmt.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public Movie getMovieById(int id) {
        String sql = "SELECT * FROM movies WHERE movie_id = ?";
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                Movie movie = new Movie();
                movie.setMovieId(rs.getInt("movie_id"));
                movie.setTitle(rs.getString("title"));
                movie.setDescription(rs.getString("description"));
                movie.setReleaseYear(rs.getInt("release_year"));
                movie.setGenreId(rs.getInt("genre_id"));
                movie.setPosterUrl(rs.getString("poster_url"));
                movie.setVideoUrl(rs.getString("video_url"));
                movie.setRequiredPlan(rs.getString("required_plan"));
                return movie;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean updateMovie(Movie movie) {
    	String sql = "UPDATE movies SET title=?, description=?, release_year=?, genre_id=?, poster_url=?, video_url=?, required_plan=? WHERE movie_id=?";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, movie.getTitle());
            stmt.setString(2, movie.getDescription());
            stmt.setInt(3, movie.getReleaseYear());
            stmt.setInt(4, movie.getGenreId());
            stmt.setString(5, movie.getPosterUrl());
            stmt.setString(6, movie.getVideoUrl());
            stmt.setString(7, movie.getRequiredPlan());
            stmt.setInt(8, movie.getMovieId());

            return stmt.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteMovie(int id) {
        String sql = "DELETE FROM movies WHERE movie_id = ?";

        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public List<Movie> getMoviesByGenre(int genreId) {
        List<Movie> movies = new ArrayList<>();
        String sql = "SELECT * FROM movies WHERE genre_id = ?";
        try (Connection conn = DBConnect.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
        	
            stmt.setInt(1, genreId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Movie movie = new Movie();
                movie.setMovieId(rs.getInt("movie_id"));
                movie.setTitle(rs.getString("title"));
                movie.setReleaseYear(rs.getInt("release_year"));
                movie.setPosterUrl(rs.getString("poster_url"));
                movie.setGenreId(rs.getInt("genre_id"));
                movies.add(movie);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return movies;
    }

}
