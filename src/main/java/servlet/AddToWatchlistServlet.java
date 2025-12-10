package servlet;

import service.WatchlistService;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import model.User;

import java.io.IOException;

@WebServlet("/add-watchlist")
public class AddToWatchlistServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("loggedUser");
        
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        int userId = ((model.User) session.getAttribute("loggedUser")).getUserId();
        int movieId = Integer.parseInt(request.getParameter("movieId"));

        WatchlistService service = new WatchlistService();
        service.addToWatchlist(userId, movieId);
        
        String referrer = request.getHeader("referer");
        if (referrer != null) {
            response.sendRedirect(referrer);
        } else {
            response.sendRedirect("list-movies.jsp");
        }

    }
}
