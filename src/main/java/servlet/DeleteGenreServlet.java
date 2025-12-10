package servlet;

import service.GenreService;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/delete-genre")
public class DeleteGenreServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));

        GenreService genreService = new GenreService();
        genreService.deleteGenre(id);

        response.sendRedirect("list-genres.jsp");
    }
}
