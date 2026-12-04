<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Track Delivery | Blinkit</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #f4f6f8; margin: 0; }
        .navbar { background: #f8cb46; padding: 16px 32px; font-size: 26px; font-weight: 900; }
        .navbar span { color: #0c831f; }
        .card { max-width: 500px; margin: 40px auto; background: white; padding: 28px; border-radius: 14px; box-shadow: 0 4px 16px rgba(0,0,0,0.08); }
        .row { display: flex; gap: 8px; }
        input { flex: 1; padding: 10px; border: 1px solid #ccc; border-radius: 8px; }
        button { background: #0c831f; color: white; border: none; padding: 10px 18px; border-radius: 8px; font-weight: bold; cursor: pointer; }
        .status-pill { background: #eef9f0; color: #0c831f; border: 1px solid #0c831f; padding: 6px 14px; border-radius: 20px; font-weight: bold; display: inline-block; margin: 12px 0; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { text-align: left; padding: 10px; border-bottom: 1px solid #eee; font-size: 14px; }
    </style>
</head>
<body>
    <div class="navbar">blink<span>it</span></div>
    <div class="card">
        <h2 style="margin-top:0;">Track Your 10-Min Order</h2>
        <form action="track-order" method="post" class="row">
            <input type="text" name="orderId" placeholder="Enter Order ID (e.g., BLK4821)" required />
            <button type="submit">Track</button>
        </form>

        <c:if test="${not empty notFoundMessage}">
            <p style="color:#c62828; font-weight:600;">${notFoundMessage}</p>
        </c:if>

        <c:if test="${not empty order}">
            <div class="status-pill">Status: ${order.orderStatus}</div>
            <table>
                <tr><th>Order ID</th><td><b>${order.orderId}</b></td></tr>
                <tr><th>Customer</th><td>${order.customerName} (${order.mobileNumber})</td></tr>
                <tr><th>Item</th><td>${order.itemName} × ${order.quantity}</td></tr>
                <tr><th>Address</th><td>${order.deliveryAddress}</td></tr>
                <tr><th>Order Date</th><td>${order.orderDate}</td></tr>
            </table>
        </c:if>
        <br/>
        <a href="place-order" style="color:#0c831f; font-weight:600; text-decoration:none;">← Back to Order Page</a>
    </div>
</body>
</html>