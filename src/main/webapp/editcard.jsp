<%@ page import="model.Card" %>
<%@ include file="header.jsp" %>

<%
    User user = (User) session.getAttribute("loggedUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Card card = (Card) request.getAttribute("card");
    if (card == null || card.getUserId() != user.getUserId()) {
        out.println("<h3 style='color:red;'>Invalid or unauthorized card access.</h3>");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Card - FilmLane</title>
    <style>
        body {
            background-color: #121619;
            color: #fff;
        }

        .container {
            max-width: 600px;
            margin: 80px auto;
            background-color: #181a1f;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.5);
        }

        h2 {
            color: #f5c518;
            text-align: center;
            margin-bottom: 30px;
        }

        .form-control {
            margin-bottom: 15px;
            padding: 10px;
            width: 100%;
            border-radius: 6px;
            border: none;
        }

        .btn-submit {
            background-color: #f5c518;
            color: #000;
            font-weight: bold;
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        .btn-submit:hover {
            background-color: #d4af0c;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #f5c518;
            text-decoration: none;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Edit Card Details</h2>
    <form action="cards" method="post">
        <input type="hidden" name="id" value="<%= card.getId() %>">
        
        <label>Card Number:</label>
        <input type="text" name="cardNumber" id="cardNumber" class="form-control" maxlength="19" required pattern="(\d{4} \d{4} \d{4} \d{4})" value="<%= card.getCardNumber() %>">

        <label>Cardholder Name:</label>
        <input type="text" name="cardholderName" class="form-control" value="<%= card.getCardholderName() %>" required>

        <label>Expiry Date (MM/YYYY):</label>
		<input type="text" name="expiryDate" id="expiryDate" class="form-control" maxlength="5" required pattern="(0[1-9]|1[0-2])\/2[5-9]" value="<%= card.getExpiryDate() %>">

        <label>CVV:</label>
        <input type="text" name="cvv" id="cvv" class="form-control" maxlength="3" required pattern="\d{3}" value="<%= card.getCvv() %>">

        <button type="submit" class="btn-submit">Update Card</button>
    </form>

    <a href="javascript:history.back()" class="back-link">&larr; Back</a>
</div>

<script>
    // Format card number with spaces
    document.getElementById('cardNumber').addEventListener('input', function (e) {
        let value = e.target.value.replace(/\D/g, '');
        value = value.substring(0, 16);
        let formatted = value.match(/.{1,4}/g);
        e.target.value = formatted ? formatted.join(' ') : '';
    });

    // Auto-insert slash in expiry date
    document.getElementById('expiryDate').addEventListener('input', function (e) {
        let value = e.target.value.replace(/\D/g, '');
        if (value.length > 2) {
            value = value.substring(0, 4);
            e.target.value = value.substring(0, 2) + '/' + value.substring(2);
        } else {
            e.target.value = value;
        }
    });

    // Only digits for CVV
    document.getElementById('cvv').addEventListener('input', function (e) {
        e.target.value = e.target.value.replace(/\D/g, '').substring(0, 3);
    });
</script>

<%@ include file="footer.jsp" %>
</body>
</html>
