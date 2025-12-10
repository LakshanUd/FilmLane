package servlet;

import model.Genre;
import service.GenreService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/update-genre")
public class UpdateGenreServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int genreId = Integer.parseInt(request.getParameter("genreId"));
        String name = request.getParameter("name");
        String description = request.getParameter("description");

        Genre genre = new Genre();
        genre.setGenreId(genreId);
        genre.setName(name);
        genre.setDescription(description);

        GenreService genreService = new GenreService();
        boolean success = genreService.updateGenre(genre);

        if (success) {
            response.sendRedirect("list-genres.jsp");
        } else {
            request.setAttribute("error", "Failed to update genre.");
            request.getRequestDispatcher("edit-genre.jsp?id=" + genreId).forward(request, response);
        }
    }
}
