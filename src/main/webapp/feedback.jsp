<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html>
<head>
    <meta charset="utf-8">
    <title>Send Feedback</title>
    <link rel="stylesheet" href="styles/feedback.css">
</head>
<body>
<div class="page-card" role="main">
    <h2>Send Feedback</h2>
    <p class="lead">Chia sẻ phản hồi của bạn — mình luôn lắng nghe.</p>

    <form action="sendFeedback" method="post" class="form-grid" novalidate>
        <div>
            <label for="email" style="display:none">Your Email</label>
            <input id="email" type="email" name="email" placeholder="Your email" required>
        </div>

        <div>
            <label for="message" style="display:none">Message</label>
            <textarea id="message" name="message" placeholder="Write your message..." required></textarea>
        </div>

        <div class="form-row">
            <button type="submit" class="btn">Send</button>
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
