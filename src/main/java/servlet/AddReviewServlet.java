package servlet;

import model.Review;
import service.ReviewService;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/add-review")
public class AddReviewServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Review review = new Review();
        review.setUserId(Integer.parseInt(request.getParameter("userId")));
        review.setMovieId(Integer.parseInt(request.getParameter("movieId")));
        review.setRating(Integer.parseInt(request.getParameter("rating")));
        review.setComment(request.getParameter("comment"));

        ReviewService reviewService = new ReviewService();
        reviewService.addReview(review);

        response.sendRedirect("movie-reviews.jsp?movieId=" + review.getMovieId());
    }
}
