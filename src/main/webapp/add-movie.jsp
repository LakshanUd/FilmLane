<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="service.GenreService, model.Genre, java.util.List" %>
<%@ include file="header.jsp" %>

<%
	User user = (User) session.getAttribute("loggedUser");
	if (user == null || !"moderator".equalsIgnoreCase(user.getRole())) {
	    response.sendRedirect("home.jsp");
	    return;
	}
	
    GenreService genreService = new GenreService();
    List<Genre> genreList = genreService.getAllGenres();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Add Movie | FilmLane</title>
    <style>
        body {
            background-color: #121619 !important;
            color: #fff;
        }

        .form-container {
            max-width: 600px;
            margin: 60px auto;
            background: rgba(24, 26, 31, 0.9);
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.6);
        }

        h2 {
            color: #f5c518;
            text-align: center;
            margin-bottom: 30px;
        }

        label {
            font-weight: 500;
            margin-top: 15px;
            display: block;
        }

        input[type="text"],
        input[type="number"],
        textarea,
        select,
        input[type="file"] {
            width: 100%;
            padding: 10px 12px;
            border-radius: 6px;
            background-color: #1e1e1e;
            border: 1px solid #444;
            color: #fff;
            margin-top: 8px;
        }

        input[type="text"]:focus,
        input[type="number"]:focus,
        textarea:focus,
        select:focus {
            border-color: #f5c518;
            box-shadow: 0 0 5px #f5c518;
            outline: none;
        }

        input[type="submit"] {
            background-color: #f5c518;
            color: #000;
            font-weight: 600;
            padding: 12px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            margin-top: 25px;
            width: 100%;
        }

        input[type="submit"]:hover {
            background-color: #d4af0c;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #f5c518;
            text-decoration: none;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<div class="form-container">
    <h2>Add New Movie</h2>
    <form action="add-movie" method="post" enctype="multipart/form-data">
        <label>Title:</label>
        <input type="text" name="title" required>

        <label>Description:</label>
        <textarea name="description" required></textarea>

        <label>Release Year:</label>
        <input type="number" name="releaseYear" min="1800" required>

        <label>Genre:</label>
        <select name="genreId" required>
            <option value="">-- Select Genre --</option>
            <% for (Genre g : genreList) { %>
                <option value="<%= g.getGenreId() %>"><%= g.getName() %></option>
            <% } %>
        </select>

        <label>Poster Image:</label>
        <input type="file" name="posterImage" accept="image/*" required>

        <label>Video URL:</label>
        <input type="text" name="videoUrl">

        <label>Required Plan:</label>
        <select name="requiredPlan">
            <option value="Basic">Basic</option>
            <option value="Standard">Standard</option>
            <option value="Premium">Premium</option>
        </select>

        <input type="submit" value="Add Movie">
    </form>

    <a href="javascript:history.back()" class="back-link">&larr; Back</a>
</div>

<%@ include file="footer.jsp" %>

<script>
    document.querySelector('form').addEventListener('submit', function(e) {
        const releaseYear = parseInt(document.querySelector('input[name="releaseYear"]').value);
        const videoUrl = document.querySelector('input[name="videoUrl"]').value.trim();
        const currentYear = new Date().getFullYear();

        if (releaseYear < currentYear && videoUrl === "") {
            alert("Video URL is required for movies released before the current year.");
            e.preventDefault(); // prevent form submission
        }
    });
</script>


</body>
</html>
