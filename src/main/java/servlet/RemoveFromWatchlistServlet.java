package servlet;

import service.WatchlistService;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/remove-watchlist")
public class RemoveFromWatchlistServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        int userId = ((model.User) session.getAttribute("loggedUser")).getUserId();
        int movieId = Integer.parseInt(request.getParameter("movieId"));

        WatchlistService service = new WatchlistService();
        service.removeFromWatchlist(userId, movieId);

        response.sendRedirect("watchlist.jsp");
    }
}
