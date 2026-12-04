<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Blinkit | 10-Minute Delivery</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #f4f6f8; margin: 0; }
        .navbar { background: #f8cb46; padding: 16px 32px; display: flex; justify-content: space-between; align-items: center; }
        .brand { font-size: 26px; font-weight: 900; color: #1c1c1c; }
        .brand span { color: #0c831f; }
        .badge { background: #0c831f; color: white; padding: 6px 12px; border-radius: 20px; font-size: 13px; font-weight: bold; }
        .card { max-width: 480px; margin: 35px auto; background: white; padding: 28px; border-radius: 14px; box-shadow: 0 4px 16px rgba(0,0,0,0.08); }
        label { font-weight: 600; font-size: 14px; display: block; margin-top: 14px; color: #333; }
        input, textarea { width: 100%; padding: 10px; margin-top: 6px; border: 1px solid #ccc; border-radius: 8px; box-sizing: border-box; }
        .chips { margin-top: 8px; display: flex; gap: 6px; flex-wrap: wrap; }
        .chip { background: #eef9f0; border: 1px solid #0c831f; color: #0c831f; padding: 4px 10px; border-radius: 16px; font-size: 12px; cursor: pointer; }
        .btn { width: 100%; background: #0c831f; color: white; border: none; padding: 13px; font-size: 16px; font-weight: bold; border-radius: 10px; margin-top: 20px; cursor: pointer; }
        .btn:hover { background: #096918; }
        .error { background: #ffeaea; color: #c62828; padding: 10px; border-radius: 8px; font-size: 14px; }
        .link { display: block; text-align: center; margin-top: 16px; color: #0c831f; font-weight: 600; text-decoration: none; }
    </style>
    <script>
        function pickItem(name) { document.getElementById('itemInput').value = name; }
    </script>
</head>
<body>
    <div class="navbar">
        <div class="brand">blink<span>it</span></div>
        <div class="badge">⚡ Delivery in 10 mins</div>
    </div>

    <div class="card">
        <h2 style="margin-top:0;">Instant Checkout</h2>

        <c:if test="${not empty errorMessage}">
            <div class="error">${errorMessage}</div>
        </c:if>

        <form action="place-order" method="post">
            <label>Customer Name</label>
            <input type="text" name="customerName" value="${order.customerName}" placeholder="e.g., Sarvagya" />

            <label>Mobile Number (10 digits)</label>
            <input type="text" name="mobileNumber" value="${order.mobileNumber}" placeholder="e.g., 9876543210" />

            <label>Grocery / Essential Item</label>
            <input id="itemInput" type="text" name="itemName" value="${order.itemName}" placeholder="Type or tap a quick item below" />
            <div class="chips">
                <span class="chip" onclick="pickItem('Amul Taaza Milk 1L')">+ Milk 1L</span>
                <span class="chip" onclick="pickItem('Brown Bread Pack')">+ Bread</span>
                <span class="chip" onclick="pickItem('Farm Fresh Eggs (6 pcs)')">+ Eggs (6)</span>
                <span class="chip" onclick="pickItem('Cold Coffee & Chips Combo')">+ Snacks</span>
            </div>

            <label>Quantity</label>
            <input type="number" name="quantity" value="${order.quantity == 0 ? 1 : order.quantity}" min="1" />

            <label>Drop Address</label>
            <textarea name="deliveryAddress" rows="2" placeholder="PG / Flat No, Area, Bengaluru">${order.deliveryAddress}</textarea>

            <button type="submit" class="btn">Place Order • 10 Mins ⚡</button>
        </form>
        <a class="link" href="track-order">Already ordered? Track Live Delivery →</a>
    </div>
</body>
</html>