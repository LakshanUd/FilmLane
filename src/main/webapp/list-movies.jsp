<%@ page import="java.util.List" %>
<%@ page import="model.Movie" %>
<%@ page import="service.MovieService" %>
<%@ page import="service.GenreService" %>
<%@ page import="model.Genre" %>
<%@ page import="model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="header.jsp" %>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    MovieService movieService = new MovieService();
    GenreService genreService = new GenreService();
    List<Movie> movieList = movieService.getAllMovies();
%>

<!DOCTYPE html>
<html>
<head>
    <title>All Content | FilmLane</title>
    <style>
        body {
            background-color: #121619;
            color: #fff;
        }
        .container {
            padding-top: 80px;
        }

        .nav-tabs .nav-link {
            color: #ccc;
        }

        .nav-tabs .nav-link.active {
            color: #121619 !important;
            border-bottom: 2px solid #f5c518;
        }

        .poster-card {
            position: relative;
            overflow: hidden;
            border-radius: 10px;
            transition: transform 0.3s ease;
        }

        .poster-card:hover {
            transform: scale(1.03);
        }

        .poster-card img {
            width: 100%;
            height: 350px;
            object-fit: cover;
            filter: brightness(0.9);
            transition: filter 0.3s ease;
        }

        .poster-info {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            background: rgba(0, 0, 0, 0.6);
            padding: 10px;
            transform: translateY(100%);
            transition: transform 0.3s ease;
            font-size: 0.9rem;
            color: #fff;
        }

        .poster-card:hover .poster-info {
            transform: translateY(0);
        }

        .poster-info h5 {
            margin: 0;
            color: #fff;
            font-size: 1.5rem;
        }
    </style>
</head>
<body>
<div class="container">
    <ul class="nav nav-tabs mb-4" id="contentTabs">
        <li class="nav-item">
            <a class="nav-link active" href="#movies" data-bs-toggle="tab">Movies</a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="#tvseries" data-bs-toggle="tab">TV Series</a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="#webseries" data-bs-toggle="tab">Web Series</a>
        </li>
    </ul>

    <div class="tab-content">
        <div class="tab-pane fade show active" id="movies">
            <div class="row">
                <% for (Movie movie : movieList) {
                    Genre genre = genreService.getGenreById(movie.getGenreId());
                    if (genre != null && !genre.getName().equalsIgnoreCase("TV Series") && !genre.getName().equalsIgnoreCase("Web Series")) {
                %>
                <div class="col-md-3 mb-4">
                    <a href="view-movie.jsp?id=<%= movie.getMovieId() %>" class="poster-card d-block">
                        <img src="<%= movie.getPosterUrl() %>" alt="<%= movie.getTitle() %>">
                        <div class="poster-info">
                            <h5><%= movie.getTitle() %></h5>
                            <span><%= genre.getName() %></span>
                        </div>
                    </a>
                </div>
                <% }} %>
            </div>
        </div>

        <div class="tab-pane fade" id="tvseries">
            <div class="row">
                <% for (Movie movie : movieList) {
                    Genre genre = genreService.getGenreById(movie.getGenreId());
                    if (genre != null && genre.getName().equalsIgnoreCase("TV Series")) {
                %>
                <div class="col-md-3 mb-4">
                    <a href="view-movie.jsp?id=<%= movie.getMovieId() %>" class="poster-card d-block">
                        <img src="<%= movie.getPosterUrl() %>" alt="<%= movie.getTitle() %>">
                        <div class="poster-info">
                            <h5><%= movie.getTitle() %></h5>
                            <span><%= genre.getName() %></span>
                        </div>
                    </a>
                </div>
                <% }} %>
            </div>
        </div>
        
        <div class="tab-pane fade show active" id="webseries">
            <div class="row">
                <% for (Movie movie : movieList) {
                    Genre genre = genreService.getGenreById(movie.getGenreId());
                    if (genre != null && genre.getName().equalsIgnoreCase("Web Series")) {
                %>
                <div class="col-md-3 mb-4">
                    <a href="view-movie.jsp?id=<%= movie.getMovieId() %>" class="poster-card d-block">
                        <img src="<%= movie.getPosterUrl() %>" alt="<%= movie.getTitle() %>">
                        <div class="poster-info">
                            <h5><%= movie.getTitle() %></h5>
                            <span><%= genre.getName() %></span>
                        </div>
                    </a>
                </div>
                <% }} %>
            </div>
        </div>
        
    </div>
</div>

<%@ include file="footer.jsp" %>
<script src="JS/bootstrap.bundle.min.js"></script>

</body>
</html>
