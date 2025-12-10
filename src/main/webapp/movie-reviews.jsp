<%@ page import="java.util.List" %>
<%@ page import="model.Review, model.User, service.ReviewService" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Movie, model.Subscription" %>
<%@ page import="service.MovieService, service.SubscriptionService" %>
<%@ page import="java.util.Arrays" %>

<%@ include file="header.jsp" %>

<%
    String movieIdParam = request.getParameter("movieId");
    if (movieIdParam == null) {
        out.println("<h3 class='text-danger mt-5 text-center'>Error: No movie ID provided in the URL.</h3>");
        return;
    }

    int movieId = Integer.parseInt(movieIdParam);

    MovieService movieService = new MovieService();
    Movie movie = movieService.getMovieById(movieId);

    ReviewService reviewService = new ReviewService();
    List<Review> reviews = reviewService.getReviewsByMovie(movieId);

    User user = (User) session.getAttribute("loggedUser");
    SubscriptionService subService = new SubscriptionService();
    Subscription sub = (user != null) ? subService.getActiveSubscription(user.getUserId()) : null;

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

    if (user != null && ("moderator".equalsIgnoreCase(user.getRole()) || "admin".equalsIgnoreCase(user.getRole()))) {
        hasAccess = true;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title><%= movie.getTitle() %> | Reviews - FilmLane</title>
    <style>
        body {
            background-color: #121619 !important;
            color: #fff;
        }

        .container {
            margin-top: 80px;
            max-width: 900px;
        }

        .review-form {
            background: #181a1f;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.5);
        }

        .review-box {
            background: #1e1e1e;
            padding: 20px;
            margin-bottom: 20px;
            border-radius: 8px;
        }

        .review-box small {
            color: #aaa;
        }

        .btn-action {
            font-size: 0.85rem;
            padding: 4px 10px;
            margin-left: 8px;
        }

        a.back-link {
            color: #f5c518;
            text-decoration: none;
        }

        a.back-link:hover {
            text-decoration: underline;
        }
        
        .access-denied {
            padding: 20px;
            background-color: rgba(255, 60, 60, 0.1);
            border: 1px solid #ff4c4c;
            color: #ff4c4c;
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
        
        .star-rating .stars {
		    direction: rtl;
		    display: inline-flex;
		}
		
		.star-rating input[type="radio"] {
		    display: none;
		}
		
		.star-rating label {
		    font-size: 2rem;
		    color: #555;
		    cursor: pointer;
		    padding: 0 5px;
		    transition: color 0.2s ease;
		}
		
		.star-rating input[type="radio"]:checked ~ label {
		    color: #f5c518;
		}
		
		.star-rating label:hover,
		.star-rating label:hover ~ label {
		    color: #f5c518;
		}
		        
    </style>
</head>
<body>

<div class="container">
    <h2 class="text-warning mb-4">Reviews for: <%= movie.getTitle() %></h2>

    <% if (user != null && hasAccess) { %>
        <form class="review-form mb-5" action="add-review" method="post">
            <input type="hidden" name="userId" value="<%= user.getUserId() %>">
            <input type="hidden" name="movieId" value="<%= movieId %>">
            
            <div class="star-rating">
			    <label>Rating:</label>
			    <div class="stars">
			        <% for (int i = 10; i >= 1; i--) { %>
			            <input type="radio" id="star<%= i %>" name="rating" value="<%= i %>" required>
			            <label for="star<%= i %>" title="<%= i %> stars">&#9733;</label>
			        <% } %>
			    </div>
			</div>

            <div class="mb-3">
                <label for="comment" class="form-label" style="margin-top:10px;">Comment</label>
                <textarea name="comment" class="form-control" rows="4" placeholder="Leave a comment..."></textarea>
            </div>
            <button type="submit" class="btn btn-warning fw-bold">Submit Review</button>
        </form>
    <% } else if (user == null) { %>
        <p class="text-light">Please <a href="login.jsp" class="text-warning">Login</a> to leave a review.</p>
    <% } else { %>
    	<div class="access-denied">
        	<p class="text-warning">You must upgrade to a <strong><%= movie.getRequiredPlan() %></strong> plan to review this movie.</p>
    		<a href="subscription.jsp" class="btn-upgrade">Upgrade Your Plan</a>
    	</div>
    <% } %>

    <h4 class="text-light mb-3">All Reviews</h4>
    <% for (Review r : reviews) { %>
        <div class="review-box">
            <p>
                <strong>Rating:</strong>
                <span class="text-warning">
                    <% int stars = r.getRating(); %>
                    <% for (int i = 1; i <= 10; i++) { %>
                        <%= (i <= stars) ? "&#9733;" : "&#9734;" %>
                    <% } %>
                    (<%= stars %>/10)
                </span>
            </p>

            <p><strong>Comment:</strong> <%= r.getComment() != null ? r.getComment() : "(No comment)" %></p>
            <small>Posted on: <%= r.getCreatedAt() %></small>

            <% if (user != null && (user.getUserId() == r.getUserId() || "moderator".equalsIgnoreCase(user.getRole()) || "admin".equalsIgnoreCase(user.getRole()))) { %>
                <div class="mt-2">
                    <a href="edit-review?id=<%= r.getReviewId() %>&movieId=<%= movieId %>" class="btn btn-outline-light btn-sm btn-action">Edit</a>
                    <a href="delete-review?id=<%= r.getReviewId() %>&movieId=<%= movieId %>" class="btn btn-outline-danger btn-sm btn-action" onclick="return confirm('Confirm delete?');">Delete</a>
                </div>
            <% } %>
        </div>
    <% } %>

    <div class="mt-4">
        <a href="javascript:history.back()" class="back-link">&larr; Back</a>
    </div>
</div>

<%@ include file="footer.jsp" %>
<script src="JS/bootstrap.bundle.min.js"></script>
</body>
</html>
