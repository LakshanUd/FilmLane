package servlet;

import model.User;
import service.AuthService;
import utils.PasswordUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final AuthService authService = new AuthService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String usernameOrEmail = request.getParameter("username");
        String password = request.getParameter("password");

        User user = authService.findUserByUsernameOrEmail(usernameOrEmail);

        if (user != null && PasswordUtil.checkPassword(password, user.getPasswordHash())) {
            // Auth success - create session
            HttpSession session = request.getSession();
            session.setAttribute("loggedUser", user);

            String redirectURL = (String) session.getAttribute("prevPage");
            session.removeAttribute("prevPage"); // Clean up

            if (redirectURL != null) {
                response.sendRedirect(redirectURL);
            } else {
                response.sendRedirect("home.jsp");
            }
            
        } else {
            // Auth failed
            request.setAttribute("errorMessage", "Invalid username or password.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
