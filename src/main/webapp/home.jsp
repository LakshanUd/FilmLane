<%@ page import="model.User" %>
<%@ page session="true" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, model.*, service.GenreService, service.MovieService" %>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    GenreService genreService = new GenreService();
    MovieService movieService = new MovieService();
    List<Genre> genres = genreService.getAllGenres();
%>

<%! 
    java.util.Random random = new java.util.Random();
    
    public String getRandomRating() {
        double rating = 5.0 + (5.0 * random.nextDouble());
        return String.format("%.1f", rating);
    }

    public int getRandomDuration() {
        return 60 + random.nextInt(121); // 60–180
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Welcome to FilmLane</title>    
    <link rel="icon" href="img/favicon.svg" type="image/png">

    <style>
        body {
            background-color: #121619 !important;
            color: #fff;
        }

        .hero {
            background: url('img/hero-bg.jpg') no-repeat center center;
            background-size: cover;
            height: 90vh;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-direction: column;
            text-align: center;
            text-shadow: 2px 2px 8px #000;
            transition: transform 8.9s ease;
        }
        
        .hero:hover {
            transform: scale(1.2);
        }

        .hero h1 {
            font-size: 4rem;
            font-weight: bold;
            margin-bottom: 10px;
            color: #f5c518;
        }

        .hero p {
            font-size: 1.2rem;
            color: #fff;
        }

        .btn-outline-warning {
            border-radius: 50px;
            padding: 12px 28px;
            font-weight: 600;
            font-size: 1.1rem;
            margin-top: 20px;
            transition: all 0.3s ease;
        }

        .btn-outline-warning:hover {
            background-color: #f5c518;
            color: #000;
        }

		.bg-dark-gradient {
		    background: linear-gradient(to right, #0f0f0f, #1a1a1a);
		}
				
        .genre-title h4 {
            color: #f5c518;
            border-left: 4px solid #f5c518;
            padding-left: 10px;
            margin-bottom: 20px;
        }

        .card {
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .card:hover {
            transform: translateY(-8px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.6);
        }

        .card-img-top {
            height: 300px;
            object-fit: cover;
            border-top-left-radius: 8px;
            border-top-right-radius: 8px;
        }

        .card-body {
            padding: 1rem;
        }

        .card-title {
            font-size: 1.05rem;
        }

        .btn-sm {
            font-size: 0.8rem;
        }
        
        .poster-card {
		    height: 340px;
		    position: relative;
		}
		
		.poster-img {
		    object-fit: cover;
		    height: 100%;
		    width: 100%;
		    transition: filter 0.3s ease;
		    border-radius: 8px;
            transition: transform 0.8s ease;
		}
		
		.poster-overlay {
		    position: absolute;
		    top: 0;
		    left: 0;
		    height: 100%;
		    width: 100%;
		    opacity: 0;
		    background-color: rgba(0, 0, 0, 0.4);
		    backdrop-filter: blur(5px);
		    transition: opacity 0.3s ease;
		    border-radius: 8px;
		}
		
		.poster-card:hover .poster-img {
		    filter: blur(4px);
		    transform: scale(1.02);
		}
		
		.poster-card:hover .poster-overlay {
		    opacity: 1;
		}

        @media (max-width: 576px) {
            .hero h1 {
                font-size: 2.5rem;
            }
        }
    </style>
</head>
<body class="text-white">

<%@ include file="header.jsp" %>

<!-- Hero Section -->
<section class="hero">
    <h1>Welcome to FilmLane</h1>
    <p>Stream your favorite movies by genre</p>
    <% if (loggedUser == null) { %>
    	<div class="d-flex gap-3">
	        <a href="login.jsp" class="btn btn-outline-warning">Sign In</a>
	        <a href="register.jsp" class="btn btn-outline-warning">Sign Up</a>
	       </div>
    <% } else { %>
        <a href="list-movies.jsp" class="btn btn-outline-warning btn-lg">Let's Get Started</a>
    <% } %>
</section>

<!-- Genre & Movie Cards Styled -->
<div class="container mt-5">
    <% for (Genre genre : genres) {
        List<Movie> movies = movieService.getMoviesByGenre(genre.getGenreId());
        if (!movies.isEmpty()) {
    %>
    <div class="mb-4">
        <div class="d-flex justify-content-between align-items-center mb-2">
            <h4 class="text-light fw-bold mb-0"><%= genre.getName() %></h4>
            <% if (movies.size() > 4) { %>
                <a href="list-movies.jsp?genreId=<%= genre.getGenreId() %>" class="btn btn-sm btn-outline-warning">View All</a>
            <% } %>
        </div>
        <div class="row">
            <% int count = 0;
               for (Movie movie : movies) {
                   if (count >= 4) break;
                   count++;
            %>
            <div class="col-sm-6 col-md-4 col-lg-3 mb-4">
                <div class="position-relative overflow-hidden rounded-3 poster-card">
                    <a href="view-movie.jsp?id=<%= movie.getMovieId() %>">
                        <img src="<%= movie.getPosterUrl() %>" class="w-100 h-100 poster-img" alt="<%= movie.getTitle() %>">
                        <div class="poster-overlay d-flex flex-column justify-content-center align-items-center text-white text-center p-3">
                            <h5 class="mb-1"><%= movie.getTitle() %></h5>
                            <small>
							    <%= movie.getReleaseYear() != 0 ? movie.getReleaseYear() : "N/A" %>
							    • ⭐ <%= getRandomRating() %>
							    • ⏱️ <%= getRandomDuration() %> min
							</small>

                        </div>
                    </a>
                </div>
            </div>
            <% } %>
        </div>
        <hr class="border-secondary border-3" />
    </div>
    <% }} %>
</div>


<%@ include file="footer.jsp" %>
<script src="JS/bootstrap.bundle.min.js"></script>
</body>
</html>
