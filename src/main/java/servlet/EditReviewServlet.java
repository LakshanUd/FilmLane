package servlet;

import model.Review;
import service.ReviewService;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/edit-review")
public class EditReviewServlet extends HttpServlet {
    private ReviewService reviewService = new ReviewService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int reviewId = Integer.parseInt(request.getParameter("id"));
        Review review = reviewService.getReviewById(reviewId);

        if (review != null) {
            request.setAttribute("review", review);
            RequestDispatcher dispatcher = request.getRequestDispatcher("edit-review.jsp");
            dispatcher.forward(request, response);
        } else {
            response.sendRedirect("movie-reviews.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int reviewId = Integer.parseInt(request.getParameter("reviewId"));
        String comment = request.getParameter("comment");
        int rating = Integer.parseInt(request.getParameter("rating"));

        Review review = new Review();
        review.setReviewId(reviewId);
        review.setComment(comment);
        review.setRating(rating);

        boolean updated = reviewService.updateReview(review);

        if (updated) {
            response.sendRedirect("movie-reviews.jsp?movieId=" + request.getParameter("movieId"));
        } else {
            request.setAttribute("errorMessage", "Failed to update review.");
            request.setAttribute("review", review);
            request.getRequestDispatcher("edit-review.jsp").forward(request, response);
        }
    }
}
