package servlet;

import model.User;
import service.UserService;
import utils.PasswordUtil;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/add-user")
public class AddUserServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        User loggedUser = (User) request.getSession().getAttribute("loggedUser");
        if (loggedUser == null || !"admin".equalsIgnoreCase(loggedUser.getRole())) {
            response.sendRedirect("home.jsp");
            return;
        }

        User newUser = new User();
        newUser.setFullName(request.getParameter("fullName"));
        newUser.setUsername(request.getParameter("username"));
        newUser.setEmail(request.getParameter("email"));
        newUser.setRole(request.getParameter("role"));

        // Use BCrypt for hashing
        String password = request.getParameter("password");
        newUser.setPasswordHash(PasswordUtil.hashPassword(password));

        new UserService().registerUser(newUser);
        response.sendRedirect("list-users.jsp");
    }
}
