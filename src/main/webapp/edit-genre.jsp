<%@ page import="model.User" %>
<%@ page import="model.Genre" %>
<%@ page import="service.GenreService" %>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"admin".equalsIgnoreCase(loggedUser.getRole())) {
        response.sendRedirect("home.jsp");
        return;
    }

    int genreId = Integer.parseInt(request.getParameter("id"));
    GenreService genreService = new GenreService();
    Genre genre = genreService.getGenreById(genreId);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Genre | FilmLane</title>
    <link rel="icon" href="img/favicon.svg" type="image/png">
    <style>
        body {
            background-color: #121619 !important;
            color: #fff;
        }

        .edit-genre-container {
            max-width: 600px;
            margin: 80px auto;
            background-color: #181a1f;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.5);
        }

        .edit-genre-container h2 {
            color: #f5c518;
            margin-bottom: 30px;
            text-align: center;
        }

        label {
            font-weight: 600;
            margin-bottom: 5px;
        }

        .form-control {
            background-color: #2c2c2c;
            border: 1px solid #444;
            color: #fff;
            padding: 10px;
            border-radius: 6px;
        }

        .form-control:focus {
            border-color: #f5c518;
            box-shadow: 0 0 5px #f5c518;
        }

        .btn-submit {
            background-color: #f5c518;
            color: #000;
            font-weight: 600;
            border: none;
            padding: 10px;
            border-radius: 6px;
            width: 100%;
        }

        .btn-submit:hover {
            background-color: #d4af0c;
        }

        .back-link {
            display: block;
            margin-top: 20px;
            text-align: center;
            color: #f5c518;
            text-decoration: none;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<%@ include file="header.jsp" %>

<div class="edit-genre-container">
    <h2>Edit Genre</h2>
    <form action="update-genre" method="post">
        <input type="hidden" name="genreId" value="<%= genre.getGenreId() %>">

        <div class="mb-3">
            <label for="name">Genre Name:</label>
            <input type="text" name="name" class="form-control" value="<%= genre.getName() %>" required>
        </div>

        <div class="mb-3">
            <label for="description">Description:</label>
            <textarea name="description" class="form-control" rows="4" required><%= genre.getDescription() != null ? genre.getDescription() : "" %></textarea>
        </div>

        <button type="submit" class="btn-submit">Update Genre</button>
    </form>

    <a href="javascript:history.back()" class="back-link">&larr; Back</a>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
