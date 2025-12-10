package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import service.SubscriptionService;

@WebServlet("/update-subscription")
public class UpdateSubscriptionServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int userId = Integer.parseInt(request.getParameter("userId"));
        String newPlan = request.getParameter("planName");
        int duration = Integer.parseInt(request.getParameter("duration"));

        SubscriptionService service = new SubscriptionService();
        service.updateUserSubscription(userId, newPlan, duration);

        response.sendRedirect("subscription.jsp");
    }
}
