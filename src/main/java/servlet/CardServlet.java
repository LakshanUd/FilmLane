package servlet;

import model.Card;
import model.User;
import service.CardService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/cards")
public class CardServlet extends HttpServlet {
    private CardService cardService;

    @Override
    public void init() {
        cardService = new CardService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        User user = (User) request.getSession().getAttribute("loggedUser");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            switch (action == null ? "list" : action) {
                case "new":
                    request.getRequestDispatcher("addcard.jsp").forward(request, response);
                    break;
                case "edit":
                    int id = Integer.parseInt(request.getParameter("id"));
                    Card existingCard = cardService.getCardById(id);
                    if (existingCard != null && existingCard.getUserId() == user.getUserId()) {
                        request.setAttribute("card", existingCard);
                        request.getRequestDispatcher("editcard.jsp").forward(request, response);
                    } else {
                        response.sendRedirect("cards");
                    }
                    break;
                case "delete":
                	int deleteId = Integer.parseInt(request.getParameter("id"));
                	cardService.deleteCard(deleteId, user.getUserId());
                    response.sendRedirect("cards");
                    break;
                case "list":
                default:
                    List<Card> cards = cardService.getCardsByUserId(user.getUserId());
                    request.setAttribute("cards", cards);
                    request.getRequestDispatcher("viewcard.jsp").forward(request, response);
                    break;
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("loggedUser");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String idParam = request.getParameter("id");
        String cardNumber = request.getParameter("cardNumber");
        String cardholderName = request.getParameter("cardholderName");
        String expiryDate = request.getParameter("expiryDate");
        String cvv = request.getParameter("cvv");

        Card card = new Card();
        card.setUserId(user.getUserId());
        card.setCardNumber(cardNumber);
        card.setCardholderName(cardholderName);
        card.setExpiryDate(expiryDate);
        card.setCvv(cvv);

        try {
            if (idParam == null || idParam.isEmpty()) {
                cardService.addCard(card);
            } else {
                card.setId(Integer.parseInt(idParam));
                cardService.updateCard(card);
            }
            response.sendRedirect("cards");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
