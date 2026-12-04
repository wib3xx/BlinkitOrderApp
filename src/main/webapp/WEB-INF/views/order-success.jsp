<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Order Confirmed | Blinkit</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #f4f6f8; margin: 0; }
        .card { max-width: 460px; margin: 60px auto; background: white; padding: 32px; border-radius: 14px; text-align: center; box-shadow: 0 4px 16px rgba(0,0,0,0.08); }
        .check { font-size: 48px; }
        .order-id { background: #fff8dc; border: 2px dashed #f8cb46; padding: 10px 18px; font-size: 20px; font-weight: bold; display: inline-block; border-radius: 8px; margin: 12px 0; }
        .btn { display: inline-block; background: #0c831f; color: white; padding: 12px 22px; border-radius: 8px; text-decoration: none; font-weight: bold; margin-top: 15px; }
    </style>
</head>
<body>
    <div class="card">
        <div class="check">⚡</div>
        <h2 style="color:#0c831f; margin-bottom:4px;">Order Placed!</h2>
        <p style="color:#555; margin-top:0;">Packing at your nearest dark store now</p>
        <div class="order-id">${orderId}</div>
        <p><b>${order.itemName}</b> (Qty: ${order.quantity})</p>
        <p style="font-size:14px; color:#666;">Delivering to: ${order.deliveryAddress}</p>
        <a class="btn" href="track-order">Track Order Status</a><br/><br/>
        <a href="place-order" style="color:#0c831f; font-size:14px;">+ Place Another Order</a>
    </div>
</body>
</html>