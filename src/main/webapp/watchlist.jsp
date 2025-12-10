<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="model.User" %>
<%@ page import="model.Movie" %>
<%@ page import="service.MovieService" %>
<%@ page import="service.WatchlistService" %>

<%@ page session="true" %>
<%@ include file="header.jsp" %>

<%
    User user = (User) session.getAttribute("loggedUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    WatchlistService watchlistService = new WatchlistService();
    MovieService movieService = new MovieService();

    List<Integer> movieIds = watchlistService.getWatchlistMovieIdsByUser(user.getUserId());
    List<Movie> movies = new ArrayList<>();
    for (Integer movieId : movieIds) {
        Movie m = movieService.getMovieById(movieId);
        if (m != null) movies.add(m);
    }
%>

<html>
<head>
    <title>My Watchlist</title>
    <style>
        body {
            background-color: #121619 !important;
            color: #fff;
        }

        .watchlist-container {
            max-width: 1200px;
            margin: auto;
            padding: 30px;
        }

        .card {
            background-color: #181a1f;
            border: none;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.5);
        }

        .card-title {
            color: #f5c518;
            font-size: 1.2rem;
            font-weight: 600;
        }

        .card-text {
            font-size: 0.9rem;
            color: #ccc;
        }

        .btn-remove {
            background-color: transparent;
            border: 1px solid #f5c518;
            color: #f5c518;
            border-radius: 20px;
            padding: 5px 15px;
            font-weight: 500;
        }

        .btn-remove:hover {
            background-color: #f5c518;
            color: #000;
        }
    </style>
</head>
<body>

<div class="watchlist-container">
    <h2 class="text-center mb-4"><%= user.getFullName() %>'s Watchlist</h2>

    <% if (movies.isEmpty()) { %>
        <div class="alert alert-warning text-center">Your watchlist is empty.</div>
    <% } else { %>
        <div class="row">
            <% for (Movie m : movies) { %>
                <div class="col-md-3 mb-4">
                    <div class="card h-90">
                        <img src="<%= m.getPosterUrl() %>" class="card-img-top" alt="<%= m.getTitle() %> Poster">
                        <div class="card-body">
                            <h5 class="card-title"><%= m.getTitle() %></h5>
                            <p class="card-text">Year: <%= m.getReleaseYear() %></p>
                            <div class="d-flex justify-content-between">
						        <a href="view-movie.jsp?id=<%= m.getMovieId() %>" class="btn btn-outline-light btn-sm btn-action">View</a>
						        <a href="remove-watchlist?movieId=<%= m.getMovieId() %>" class="btn btn-outline-danger btn-sm btn-action" onclick="return confirm('Are you sure you want to delete this?');">Remove</a>
						    </div>
                            </div>
                    </div>
                </div>
            <% } %>
        </div>
    <% } %>

    <div class="text-center mt-4">
        <a href="javascript:history.back()" class="btn btn-outline-light">&larr; Back</a>
    </div>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
