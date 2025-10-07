<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html>
<head>
    <meta charset="utf-8">
    <title>User Registration</title>
    <link rel="stylesheet" href="styles/register.css">
</head>
<body>
<div class="page-card" role="main">
    <h2>User Registration</h2>
    <p class="lead">Đăng ký tài khoản để nhận email xác nhận từ hệ thống.</p>

    <form action="register" method="post" class="form-grid" novalidate>
        <div>
            <label for="name" style="display:none">Name</label>
            <input id="name" type="text" name="name" placeholder="Your name" required>
        </div>

        <div>
            <label for="email" style="display:none">Email</label>
            <input id="email" type="email" name="email" placeholder="Your email" required>
        </div>

        <div class="form-row">
            <button type="submit" class="btn">Register</button>

            <% String msg = (String) request.getAttribute("msg");
                if (msg != null && !msg.isEmpty()) { %>
            <div class="msg <%= msg.toLowerCase().contains("error") ? "error" : "success" %>">
                <%= msg %>
            </div>
            <% } %>
        </div>
    </form>
</div>
</body>
</html>
