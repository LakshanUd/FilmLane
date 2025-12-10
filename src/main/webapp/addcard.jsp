<%@ page import="model.User" %>
<%@ include file="header.jsp" %>
<%
    User user = (User) session.getAttribute("loggedUser");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Add New Card</title>
    <style>
        body {
            background-color: #121619;
            color: #fff;
        }

        .container {
            max-width: 600px;
            margin: 80px auto;
            background-color: #181a1f;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.5);
        }

        h2 {
            text-align: center;
            color: #f5c518;
            margin-bottom: 30px;
        }

        label {
            font-weight: 600;
            margin-bottom: 5px;
        }

        .form-control {
            background-color: #2c2c2c;
            border: 1px solid #444;
            color: #fff;
            padding: 10px;
            border-radius: 6px;
        }

        .form-control:focus {
            border-color: #f5c518;
            box-shadow: 0 0 5px #f5c518;
        }

        .btn-warning {
            width: 100%;
            font-weight: bold;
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
    <h2>Add New Card</h2>
    <form action="cards" method="post">
        <div class="mb-3">
            <label>Card Number:</label>
            <input type="text" name="cardNumber" id="cardNumber" class="form-control" maxlength="19" required pattern="(\d{4} \d{4} \d{4} \d{4})" placeholder="1234 5678 9012 3456">
        </div>
        <div class="mb-3">
            <label>Cardholder Name:</label>
            <input type="text" name="cardholderName" class="form-control" required>
        </div>
        <div class="mb-3">
            <label>Expiry Date (MM/YY):</label>
            <input type="text" name="expiryDate" id="expiryDate" class="form-control" maxlength="5" required pattern="(0[1-9]|1[0-2])\/2[5-9]" placeholder="MM/YY">
        </div>
        <div class="mb-3">
            <label>CVV:</label>
            <input type="text" name="cvv" id="cvv" class="form-control" maxlength="3" required pattern="\d{3}" placeholder="123">
        </div>
        <button type="submit" class="btn btn-warning">Save</button>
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
