package servlet;

import model.Movie;
import service.MovieService;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;

@WebServlet("/update-movie")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 1,  // 1MB
                 maxFileSize = 1024 * 1024 * 10,       // 10MB
                 maxRequestSize = 1024 * 1024 * 15)    // 15MB
public class UpdateMovieServlet extends HttpServlet {

    private static final String UPLOAD_DIR = "posters";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int movieId = Integer.parseInt(request.getParameter("movieId"));
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        int releaseYear = Integer.parseInt(request.getParameter("releaseYear"));
        int genreId = Integer.parseInt(request.getParameter("genreId"));
        String videoUrl = request.getParameter("videoUrl");
        String requiredPlan = request.getParameter("requiredPlan");

        String posterUrl = null;

        Part filePart = request.getPart("posterImage");
        String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();

        if (fileName != null && !fileName.isEmpty()) {
            // Save new image
            String uploadPath = request.getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();

            String filePath = uploadPath + File.separator + fileName;
            filePart.write(filePath);
            posterUrl = UPLOAD_DIR + "/" + fileName;
        } else {
            // Keep existing image
            MovieService movieService = new MovieService();
            Movie existingMovie = movieService.getMovieById(movieId);
            posterUrl = existingMovie.getPosterUrl();
        }

        Movie updatedMovie = new Movie();
        updatedMovie.setMovieId(movieId);
        updatedMovie.setTitle(title);
        updatedMovie.setDescription(description);
        updatedMovie.setReleaseYear(releaseYear);
        updatedMovie.setGenreId(genreId);
        updatedMovie.setPosterUrl(posterUrl);
        updatedMovie.setVideoUrl(videoUrl);
        updatedMovie.setRequiredPlan(requiredPlan);

        new MovieService().updateMovie(updatedMovie);

        response.sendRedirect("list-movies.jsp");
    }
}
