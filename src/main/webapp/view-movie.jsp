<%@ page import="model.*, service.*, java.util.*" %>
<%@ include file="header.jsp" %>

<%
    User user = (User) session.getAttribute("loggedUser");

    int movieId = Integer.parseInt(request.getParameter("id"));
    MovieService movieService = new MovieService();
    Movie movie = movieService.getMovieById(movieId);

    SubscriptionService subService = new SubscriptionService();
    Subscription sub = (user != null) ? subService.getActiveSubscription(user.getUserId()) : null;

    GenreService genreService = new GenreService();
    Genre genre = genreService.getGenreById(movie.getGenreId());

    boolean hasAccess = false;

    if (user != null && sub != null && movie.getRequiredPlan() != null) {
        String required = movie.getRequiredPlan();
        String userPlan = sub.getPlanName();
        List<String> levels = Arrays.asList("Basic", "Standard", "Premium");

        if (levels.contains(userPlan) && levels.contains(required)) {
            int userLevel = levels.indexOf(userPlan);
            int movieLevel = levels.indexOf(required);
            hasAccess = userLevel >= movieLevel;
        }
    }

    // Always allow admin and moderator access
    if (user != null && ("moderator".equalsIgnoreCase(user.getRole()) || "admin".equalsIgnoreCase(user.getRole()))) {
        hasAccess = true;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title><%= movie.getTitle() %> - FilmLane</title>
    <style>
        body {
            background-color: #121619 !important;
            color: #fff;
        }

        .movie-container {
            max-width: 800px;
            margin: 80px auto;
            background: rgba(18, 22, 25, 0.6);
            border-radius: 16px;
            padding: 40px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.3);
            backdrop-filter: blur(10px);
        }

        .movie-title {
            font-size: 2.2rem;
            font-weight: 700;
            color: #f5c518;
        }

        .movie-poster {
            max-height: 320px;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        .btn-upgrade {
            background-color: #f5c518;
            color: #000;
            font-weight: 600;
            padding: 10px 20px;
            border-radius: 6px;
            text-decoration: none;
        }

        .btn-upgrade:hover {
            background-color: #d4af0c;
            color: #000;
        }

        .meta-label {
            font-weight: bold;
            color: #ccc;
        }

        .access-denied {
            padding: 20px;
            background-color: rgba(255, 60, 60, 0.1);
            border: 1px solid #ff4c4c;
            color: #ff4c4c;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        .action-links a {
            display: inline-block;
            margin: 8px 8px 0 0;
        }

        a.back-link {
            color: #f5c518;
            text-decoration: none;
            font-weight: 500;
        }

        a.back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<div class="container movie-container">
    <h1 class="movie-title"><%= movie.getTitle() %></h1>
    
    <% if (movie.getVideoUrl() == null || movie.getVideoUrl().trim().isEmpty()) { %>
    
    	<div class="row">
            <div class="col-md-4">
                <img src="<%= movie.getPosterUrl() %>" alt="Poster" class="img-fluid movie-poster">
            </div>
            <div class="col-md-8">
                <p><span class="meta-label">Genre:</span> <%= genre != null ? genre.getName() : "Unknown" %></p>
                <p><span class="meta-label">Release Year:</span> <%= movie.getReleaseYear() %></p>
                <p><span class="meta-label">Description:</span> <%= movie.getDescription() %></p>
                <p><span class="text-warning">Upcoming movie in <%= movie.getReleaseYear() %></span></p>

                <div class="action-links mt-4">
                	<% if (user == null) { %>
                    	<a href="movie-reviews.jsp?movieId=<%= movie.getMovieId() %>" class="btn btn-outline-warning btn-sm">Reviews</a>
                    <% } %>
                    <% if (user != null) { %>
                    	<a href="movie-reviews.jsp?movieId=<%= movie.getMovieId() %>" class="btn btn-outline-warning btn-sm">Reviews</a>
                        <a href="add-watchlist?movieId=<%= movie.getMovieId() %>" class="btn btn-outline-warning btn-sm">Add to Watchlist</a>
                    <% } %>

                    <% if (user != null && ("admin".equalsIgnoreCase(user.getRole()) || "moderator".equalsIgnoreCase(user.getRole()))) { %>
					    <a href="edit-movie.jsp?id=<%= movie.getMovieId() %>" class="btn btn-outline-secondary btn-sm">Edit</a>
					    <a href="delete-movie?id=<%= movie.getMovieId() %>" class="btn btn-outline-danger btn-sm"
					       onclick="return confirm('Are you sure you want to delete this?');">Delete</a>
					<% } %>                    
                </div>
                
            </div>
        </div>
    
    <% } else { %>
    
    	<% if (!hasAccess) { %>
        <div class="access-denied">
            <p>You need a <strong><%= movie.getRequiredPlan() %></strong> subscription to access this movie.</p>
            <a href="subscription.jsp" class="btn-upgrade">Upgrade Your Plan</a>
        </div>
        
        
        
        <div class="row">
            <div class="col-md-4">
                <img src="<%= movie.getPosterUrl() %>" alt="Poster" class="img-fluid movie-poster">
            </div>
            <div class="col-md-8">
                <p><span class="meta-label">Genre:</span> <%= genre != null ? genre.getName() : "Unknown" %></p>
                <p><span class="meta-label">Release Year:</span> <%= movie.getReleaseYear() %></p>
                <p><span class="meta-label">Description:</span> <%= movie.getDescription() %></p>

                <div class="action-links mt-4">
                	<% if (user == null) { %>
                    	<a href="movie-reviews.jsp?movieId=<%= movie.getMovieId() %>" class="btn btn-outline-warning btn-sm">Reviews</a>
                    <% } %>
                    <% if (user != null) { %>
                    	<a href="movie-reviews.jsp?movieId=<%= movie.getMovieId() %>" class="btn btn-outline-warning btn-sm">Reviews</a>
                        <a href="add-watchlist?movieId=<%= movie.getMovieId() %>" class="btn btn-outline-warning btn-sm">Add to Watchlist</a>
                    <% } %>

                    <% if (user != null && ("admin".equalsIgnoreCase(user.getRole()) || "moderator".equalsIgnoreCase(user.getRole()))) { %>
					    <a href="edit-movie.jsp?id=<%= movie.getMovieId() %>" class="btn btn-outline-secondary btn-sm">Edit</a>
					    <a href="delete-movie?id=<%= movie.getMovieId() %>" class="btn btn-outline-danger btn-sm"
					       onclick="return confirm('Are you sure you want to delete this?');">Delete</a>
					<% } %>                    
                </div>
                
            </div>
        </div>
        
        
        
	    <% } else { %>
	        <div class="row">
	            <div class="col-md-4">
	                <img src="<%= movie.getPosterUrl() %>" alt="Poster" class="img-fluid movie-poster">
	            </div>
	            <div class="col-md-8">
	                <p><span class="meta-label">Genre:</span> <%= genre != null ? genre.getName() : "Unknown" %></p>
	                <p><span class="meta-label">Release Year:</span> <%= movie.getReleaseYear() %></p>
	                <p><span class="meta-label">Description:</span> <%= movie.getDescription() %></p>
	                <p><span class="meta-label">Watch Now:</span> 
	                    <a href="<%= movie.getVideoUrl() %>" target="_blank" class="btn btn-outline-light btn-sm">Play Video</a>
	                </p>
	
	                <div class="action-links mt-4">
	                    <% if (user != null) { %>
	                    	<a href="movie-reviews.jsp?movieId=<%= movie.getMovieId() %>" class="btn btn-outline-warning btn-sm">Add Reviews</a>
	                        <a href="add-watchlist?movieId=<%= movie.getMovieId() %>" class="btn btn-outline-warning btn-sm">Add to Watchlist</a>
	                    <% } %>
	
	                    <% if (user != null && ("admin".equalsIgnoreCase(user.getRole()) || "moderator".equalsIgnoreCase(user.getRole()))) { %>
						    <a href="edit-movie.jsp?id=<%= movie.getMovieId() %>" class="btn btn-outline-secondary btn-sm">Edit</a>
						    <a href="delete-movie?id=<%= movie.getMovieId() %>" class="btn btn-outline-danger btn-sm"
						       onclick="return confirm('Are you sure you want to delete this?');">Delete</a>
						<% } %>                    
	                </div>
	                
	            </div>
	        </div>
	    <% } %>
	    
	<% } %>
    

    <div class="mt-4">
        <a href="javascript:history.back()" class="back-link">&larr; Back</a>
    </div>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
