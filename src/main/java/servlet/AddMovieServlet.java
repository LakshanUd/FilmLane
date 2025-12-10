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

@WebServlet("/add-movie")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 1,  // 1MB
                 maxFileSize = 1024 * 1024 * 10,       // 10MB
                 maxRequestSize = 1024 * 1024 * 15)    // 15MB
public class AddMovieServlet extends HttpServlet {

    private static final String UPLOAD_DIR = "posters";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get standard fields
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        int releaseYear = Integer.parseInt(request.getParameter("releaseYear"));
        int genreId = Integer.parseInt(request.getParameter("genreId"));
        String videoUrl = request.getParameter("videoUrl");
        String requiredPlan = request.getParameter("requiredPlan");

        // Handle file upload (poster image)
        Part filePart = request.getPart("posterImage");
        String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();

        // Determine server path to save the file
        String uploadPath = request.getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        // Save file to server
        String filePath = uploadPath + File.separator + fileName;
        filePart.write(filePath);

        // Store relative path in DB (e.g., posters/image.jpg)
        String posterUrl = UPLOAD_DIR + "/" + fileName;

        // Create movie object
        Movie movie = new Movie();
        movie.setTitle(title);
        movie.setDescription(description);
        movie.setReleaseYear(releaseYear);
        movie.setGenreId(genreId);
        movie.setPosterUrl(posterUrl);
        movie.setVideoUrl(videoUrl);
        movie.setRequiredPlan(requiredPlan);

        // Save to database
        MovieService movieService = new MovieService();
        movieService.addMovie(movie);

        // Redirect to movie list
        response.sendRedirect("profile.jsp");
    }
}
