<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.*, service.*" %>
<%@ include file="header.jsp" %>

<%
    User user = (User) session.getAttribute("loggedUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String reviewIdParam = request.getParameter("id");
    if (reviewIdParam == null || reviewIdParam.isEmpty()) {
        out.println("<h3 style='color:red;'>Error: Review ID is missing from the URL.</h3>");
        return;
    }

    int reviewId = Integer.parseInt(reviewIdParam);
    ReviewService reviewService = new ReviewService();
    Review review = reviewService.getReviewById(reviewId);

    if (review == null) {
        out.println("<h3 style='color:red;'>Error: Review not found for ID " + reviewId + ".</h3>");
        return;
    }

    if (user.getUserId() != review.getUserId() && 
        !"moderator".equalsIgnoreCase(user.getRole()) && 
        !"admin".equalsIgnoreCase(user.getRole())) {
        out.println("<h3 style='color:red;'>You do not have permission to edit this review.</h3>");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Review</title>
    <style>
        body {
            background-color: #121619 !important;
            color: #fff;
        }

        .container {
            max-width: 600px;
            margin: 100px auto;
            background-color: #181a1f;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 0 12px rgba(0,0,0,0.5);
        }

        h2 {
            color: #f5c518;
            text-align: center;
            margin-bottom: 30px;
        }

        label {
            font-weight: 500;
            margin-bottom: 5px;
            display: block;
        }

        .form-control {
            background-color: #2c2c2c;
            border: 1px solid #444;
            color: #fff;
            padding: 10px;
            border-radius: 6px;
            width: 100%;
        }

        .form-control:focus {
            border-color: #f5c518;
            box-shadow: 0 0 5px #f5c518;
        }

        .btn-submit {
            background-color: #f5c518;
            color: #000;
            font-weight: bold;
            border: none;
            padding: 10px;
            border-radius: 6px;
            width: 100%;
            cursor: pointer;
        }

        .btn-submit:hover {
            background-color: #d4af0c;
        }

        .back-link {
            margin-top: 20px;
            display: block;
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

<div class="container">
    <h2>Edit Your Review</h2>
    <form action="edit-review" method="post">
        <input type="hidden" name="reviewId" value="<%= review.getReviewId() %>">
        <input type="hidden" name="movieId" value="<%= review.getMovieId() %>">

        <div class="mb-3">
            <label>Comment:</label>
            <textarea name="comment" class="form-control" required><%= review.getComment() %></textarea>
        </div>

        <div class="mb-3">
            <label>Rating (1 to 10):</label>
            <input type="number" name="rating" class="form-control" min="1" max="10" value="<%= review.getRating() %>" required>
        </div>

        <button type="submit" class="btn-submit">Update Review</button>
    </form>

    <% if (request.getAttribute("errorMessage") != null) { %>
        <p class="text-danger mt-3"><%= request.getAttribute("errorMessage") %></p>
    <% } %>

    <a href="javascript:history.back()" class="back-link">&larr; Back</a>
</div>

<%@ include file="footer.jsp" %>
</body>
</html>
