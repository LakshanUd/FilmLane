package servlet;

import service.ReviewService;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/delete-review")
public class DeleteReviewServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int reviewId = Integer.parseInt(request.getParameter("id"));
        int movieId = Integer.parseInt(request.getParameter("movieId"));

        ReviewService reviewService = new ReviewService();
        reviewService.deleteReview(reviewId);

        response.sendRedirect("movie-reviews.jsp?movieId=" + movieId);
    }
}
