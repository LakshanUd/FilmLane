package servlet;

import model.Genre;
import service.GenreService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/add-genre")
public class AddGenreServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String description = request.getParameter("description");

        Genre genre = new Genre();
        genre.setName(name);
        genre.setDescription(description);

        GenreService genreService = new GenreService();
        boolean success = genreService.addGenre(genre);

        if (success) {
            response.sendRedirect("list-genres.jsp");
        } else {
            request.setAttribute("error", "Failed to add genre.");
            request.getRequestDispatcher("add-genre.jsp").forward(request, response);
        }
    }
}
