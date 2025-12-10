package servlet;

import service.SubscriptionService;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/cancel-subscription")
public class CancelSubscriptionServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int userId = ((model.User) request.getSession().getAttribute("loggedUser")).getUserId();

        SubscriptionService service = new SubscriptionService();
        service.cancelSubscription(userId);

        response.sendRedirect("subscription.jsp");
    }
}
