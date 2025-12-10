package servlet;

import model.Subscription;
import service.SubscriptionService;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.time.LocalDate;

@WebServlet("/create-subscription")
public class CreateSubscriptionServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        int userId = ((model.User) session.getAttribute("loggedUser")).getUserId();

        String plan = request.getParameter("planName");
        int duration = Integer.parseInt(request.getParameter("duration"));

        double price = switch (plan) {
            case "Standard" -> 14.99;
            case "Premium" -> 19.99;
            default -> 9.99;
        };

        LocalDate start = LocalDate.now();
        LocalDate end = start.plusDays(duration);

        Subscription sub = new Subscription();
        sub.setUserId(userId);
        sub.setPlanName(plan);
        sub.setPrice(price);
        sub.setStartDate(Date.valueOf(start));
        sub.setEndDate(Date.valueOf(end));

        SubscriptionService service = new SubscriptionService();
        service.createSubscription(sub);

        response.sendRedirect("subscription.jsp");
    }
}
