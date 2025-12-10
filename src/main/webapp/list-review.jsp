<%@ page import="model.*, service.*, java.util.*" %>

<%
    User user = (User) session.getAttribute("loggedUser");
    if (user == null || !"moderator".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("home.jsp");
        return;
    }

    ReviewService reviewService = new ReviewService();
    List<Review> reviews = reviewService.getAllReviews();
%>

<!DOCTYPE html>
<html>
<head>
    <title>All Reviews | FilmLane</title>
    <link rel="icon" href="img/favicon.svg" type="image/png">
    
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <style>
        body {
            background-color: #121619 !important;
            color: #fff;
        }

        .container-box {
            max-width: 1100px;
            margin: 80px auto;
            background-color: #181a1f;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.5);
        }

        .table th, .table td {
            vertical-align: middle;
            color: #fff;
        }

        .table th {
            background-color: #212529;
            color: #f5c518;
        }

        .table tr {
            background-color: #2a2f36;
            border-bottom: 1px solid #333;
        }

        .table tr:hover {
            background-color: #33393f;
        }

        .btn-sm {
            padding: 4px 10px;
            font-size: 0.85rem;
        }

        .btn-edit {
            background-color: #00bcd4;
            color: #fff;
        }

        .btn-edit:hover {
            background-color: #00a3ba;
        }

        .btn-delete {
            background-color: #ff4c4c;
            color: #fff;
        }

        .btn-delete:hover {
            background-color: #e64545;
        }

        .back-link {
            color: #f5c518;
            text-decoration: none;
            margin-top: 20px;
            display: inline-block;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<%@ include file="header.jsp" %>

<div class="container container-box">
    <h2 class="text-center text-warning mb-4">All Reviews</h2>

    <% if (reviews.isEmpty()) { %>
        <p class="text-light">No reviews available.</p>
    <% } else { %>
        <div class="table-responsive">
            <table class="table table-dark table-hover table-bordered align-middle text-white">
                <thead>
                    <tr>
                        <th>Reviewer</th>
                        <th>Movie</th>
                        <th>Rating</th>
                        <th>Comment</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Review r : reviews) { %>
                        <tr>
                            <td><%= r.getUserFullName() %></td>
                            <td><%= r.getMovieTitle() %></td>
                            <td><%= r.getRating() %>/10</td>
                            <td><%= r.getComment() %></td>
                            <td>
                                <% if (user.getUserId() == r.getUserId() || "moderator".equalsIgnoreCase(user.getRole()) || "admin".equalsIgnoreCase(user.getRole())) { %>
                                    <div class="d-flex justify-content-center flex-wrap gap-5">
	                                    
	                                    <a href="delete-review?id=<%= r.getReviewId() %>&movieId=<%= r.getMovieId() %>"
	                                       class="btn btn-sm btn-outline-danger"
	                                       onclick="return confirm('Are you sure you want to delete this review?');">Delete</a>
	                                </div>
                                <% } else { %>
                                    <span class="text-muted">N/A</span>
                                <% } %>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    <% } %>

    <a href="javascript:history.back()" class="back-link">&larr; Back</a>
</div>

<%@ include file="footer.jsp" %>
<script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>
