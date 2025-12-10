<%@ page import="model.Movie" %>
<%@ page import="service.MovieService" %>
<%@ page import="service.GenreService, model.Genre, java.util.List" %>
<%@ include file="header.jsp" %>

<%
	String idParam = request.getParameter("id");
	if (idParam == null || idParam.isEmpty()) {
	    out.println("<h3>Error: Movie ID is missing in the URL.</h3>");
	    return;
	}

    int id = Integer.parseInt(request.getParameter("id"));
    MovieService movieService = new MovieService();
    Movie movie = movieService.getMovieById(id);
    
    if (movie == null) {
        out.println("<h3>Error: No movie found with ID " + id + "</h3>");
        return;
    }
    
    GenreService genreService = new GenreService();
    List<Genre> genreList = genreService.getAllGenres();
    List<Movie> movieList = movieService.getAllMovies();
    
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Movie | FilmLane</title>
    <style>
        body {
            background-color: #121619 !important;
            color: #fff;
        }

        .edit-container {
            max-width: 600px;
            margin: 100px auto;
            background-color: #181a1f;
            padding: 40px 30px;
            border-radius: 12px;
            box-shadow: 0 0 10px rgba(0,0,0,0.4);
        }

        .edit-container h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #f5c518;
        }

        .form-label {
            font-weight: 500;
        }

        .form-control {
            background-color: rgba(0, 0, 0, 0.3);
            border: 1px solid #444;
            color: #fff;
        }

        .form-control:focus {
            border-color: #f5c518;
            box-shadow: 0 0 6px #f5c518;
        }

        .btn-update {
            background-color: #f5c518;
            color: #000;
            font-weight: bold;
        }

        .btn-update:hover {
            background-color: #d4af0c;
        }

        a.back-link {
            color: #f5c518;
            text-decoration: none;
            display: block;
            margin-top: 20px;
            text-align: center;
        }

        a.back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<div class="edit-container">
    <h2>Edit Movie</h2>
    <form action="update-movie" method="post" enctype="multipart/form-data">

        <input type="hidden" name="movieId" value="<%= movie.getMovieId() %>">

        <div class="mb-3">
            <label class="form-label">Title</label>
            <input type="text" name="title" class="form-control" value="<%= movie.getTitle() %>" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Description</label>
            <textarea name="description" class="form-control" rows="3"><%= movie.getDescription() %></textarea>
        </div>

        <div class="mb-3">
            <label class="form-label">Release Year</label>
            <input type="number" name="releaseYear" id="releaseYear" class="form-control" min="1800" value="<%= movie.getReleaseYear() %>" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Genre</label>
            <select name="genreId" class="form-control" required>
                <% for (Genre g : genreList) { %>
                    <option value="<%= g.getGenreId() %>" <%= g.getGenreId() == movie.getGenreId() ? "selected" : "" %>>
                        <%= g.getName() %>
                    </option>
                <% } %>
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label">Poster Image</label>
            <div class="mb-3">
			    <img src="<%= movie.getPosterUrl() %>" alt="Current Poster" id="posterPreview" width="120" style="border-radius:6px;"><br><br>
			    
			    <input type="file" name="posterImage" class="form-control">
			
			    <input type="hidden" name="existingPoster" value="<%= movie.getPosterUrl() %>">
			</div>

        </div>

        <div class="mb-3">
            <label class="form-label">Video URL</label>
            <input type="text" name="videoUrl" id="videoUrl" class="form-control" value="<%= movie.getVideoUrl() != null ? movie.getVideoUrl() : "" %>">
        </div>
        
        <div class="mb-3">
		    <label class="form-label">Required Plan</label>
		    <select name="requiredPlan" class="form-control" required>
		        <option value="Basic" <%= "Basic".equals(movie.getRequiredPlan()) ? "selected" : "" %>>Basic</option>
		        <option value="Standard" <%= "Standard".equals(movie.getRequiredPlan()) ? "selected" : "" %>>Standard</option>
		        <option value="Premium" <%= "Premium".equals(movie.getRequiredPlan()) ? "selected" : "" %>>Premium</option>
		    </select>
		</div>


        <div class="d-grid">
            <button type="submit" class="btn btn-update">Update Movie</button>
        </div>
    </form>

    <a href="javascript:history.back()" class="back-link">&larr; Back</a>
</div>

<%@ include file="footer.jsp" %>
<script src="JS/bootstrap.bundle.min.js"></script>
<script>
	const posterInput = document.querySelector('input[name="posterImage"]');
	const posterPreview = document.getElementById('posterPreview');
	
	if (posterInput) {
	    posterInput.addEventListener('change', function () {
	        const file = this.files[0];
	        if (file) {
	            const reader = new FileReader();
	            reader.onload = function (e) {
	                posterPreview.src = e.target.result;
	            };
	            reader.readAsDataURL(file);
	        }
	    });
	}

    
    document.addEventListener('DOMContentLoaded', function() {
        const form = document.querySelector('form');
        const releaseYearInput = document.getElementById('releaseYear');
        const videoUrlInput = document.getElementById('videoUrl');

        form.addEventListener('submit', function(e) {
            const releaseYear = parseInt(releaseYearInput.value.trim());
            const videoUrl = videoUrlInput.value.trim();
            const currentYear = new Date().getFullYear();

            if (releaseYear < currentYear && videoUrl === "") {
                alert("Video URL is required for movies released before the current year.");
                e.preventDefault();
            }
        });
    });


</script>


</body>
</html>
