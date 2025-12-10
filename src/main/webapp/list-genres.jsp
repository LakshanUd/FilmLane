<%@ page import="model.Genre" %>
<%@ page import="service.GenreService" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
	User loggedUser = (User) session.getAttribute("loggedUser");
	if (loggedUser == null || !"admin".equalsIgnoreCase(loggedUser.getRole())) {
	    response.sendRedirect("home.jsp");
	    return;
	}
	
    GenreService genreService = new GenreService();
    List<Genre> genres = genreService.getAllGenres();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Genres | FilmLane</title>
    <link rel="icon" href="img/favicon.svg" type="image/png">
    <style>
        body {
            background-color: #121619 !important;
            color: #fff;
        }

        .containers {
            max-width: 900px;
            margin: 60px auto;
            background-color: #181a1f;
            padding: 50px;
            border-radius: 12px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.5);
        }

        h2 {
            color: #f5c518;
        }

        .table {
            background-color: #1e1e1e;
        }

        .table thead th {
            color: #f5c518;
            background-color: #2a2a2a;
        }

        .table td, .table th {
            color: #ddd;
        }

        .btn-add {
            background-color: #f5c518;
            color: #000;
            font-weight: 600;
        }

        .btn-add:hover {
            background-color: #d4af0c;
        }

        .btn-edit {
            color: #00bcd4;
        }

        .btn-delete {
            color: #ff4c4c;
        }

        .btn-edit:hover,
        .btn-delete:hover {
            text-decoration: underline;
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

<%@ include file="header.jsp" %>

<div class="containers">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2 class="text-warning">Genre List</h2>
        <a href="add-genre.jsp" class="btn btn-warning text-dark fw-semibold">+ Add New Genre</a>
    </div>

    <table class="table table-dark table-hover table-bordered align-middle text-white">
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Description</th>
                <th>Created At</th>
                <th>Updated At</th>
                <th class="text-center">Actions</th>
            </tr>
        </thead>
        <tbody>
        <% for (Genre g : genres) { %>
            <tr>
                <td><%= g.getGenreId() %></td>
                <td><%= g.getName() %></td>
                <td><%= g.getDescription() %></td>
                <td><%= g.getCreatedAt() %></td>
                <td><%= g.getUpdatedAt() %></td>
	            <td class="text-center">
	            	<div class="d-flex justify-content-center flex-wrap gap-5">
	                	<a href="edit-genre.jsp?id=<%= g.getGenreId() %>" class="btn btn-sm btn-outline-light">Edit</a>
	                	<a href="delete-genre?id=<%= g.getGenreId() %>" class="btn btn-sm btn-outline-danger" onclick="return confirm('Are you sure you want to delete this genre?');">Delete</a>
	            	</div>
	            </td>
            </tr>
        <% } %>
        </tbody>
    </table>
    <a href="javascript:history.back()" class="back-link" style="color:#f5c518;">&larr; Back</a>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
