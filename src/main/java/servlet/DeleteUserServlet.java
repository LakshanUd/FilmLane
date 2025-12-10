package servlet;

import service.UserService;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import model.User;

import java.io.IOException;

@WebServlet("/delete-user")
public class DeleteUserServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        User loggedUser = (User) request.getSession().getAttribute("loggedUser");
        if (loggedUser == null || !"admin".equalsIgnoreCase(loggedUser.getRole())) {
            response.sendRedirect("home.jsp");
            return;
        }

        int userId = Integer.parseInt(request.getParameter("id"));
        new UserService().deleteUser(userId);
        response.sendRedirect("list-users.jsp");
    }
}
