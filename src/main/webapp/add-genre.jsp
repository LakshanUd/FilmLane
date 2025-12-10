<%@ include file="header.jsp" %>

<%
	User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"admin".equalsIgnoreCase(loggedUser.getRole())) {
        response.sendRedirect("home.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Genre | FilmLane</title>
    <style>
        body {
            background-color: #121619 !important;
            color: #fff;
        }

        .form-container {
            max-width: 500px;
            margin: 100px auto;
            background: #181a1f;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.5);
        }

        .form-container h2 {
            text-align: center;
            color: #f5c518;
            margin-bottom: 30px;
        }

        label {
            font-weight: 500;
            margin-bottom: 8px;
        }

        .form-control {
            background-color: #2c2c2c;
            color: #fff;
            border: 1px solid #444;
        }

        .form-control:focus {
            border-color: #f5c518;
            box-shadow: 0 0 5px #f5c518;
        }

        .btn-submit {
            background-color: #f5c518;
            color: #000;
            font-weight: 600;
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

<div class="form-container">
    <h2>Add Genre</h2>
    <form action="add-genre" method="post">
        <div class="mb-3">
            <label for="genreName" class="form-label">Genre Name:</label>
            <input type="text" name="name" class="form-control" id="genreName" required>
            <label for="genreDes" class="form-label">Description:</label>
            <textarea type="text" name="description" class="form-control" id="genreDes" required></textarea>
        </div>

        <button type="submit" class="btn btn-submit">Add Genre</button>
    </form>

    <a href="javascript:history.back()" class="back-link">&larr; Back</a>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
