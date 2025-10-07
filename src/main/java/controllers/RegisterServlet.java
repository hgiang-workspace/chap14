package controllers;

import utils.EmailUtil;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;


@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        String name = request.getParameter("name");

        try {
            String subject = "Welcome to JavaMail Demo";
            String content = "Hello " + name + ",\n\nThank you for registering!";
            EmailUtil.sendEmail(email, subject, content);
            request.setAttribute("msg", "Registration successful! Confirmation email sent.");
        } catch (Exception e) {
            request.setAttribute("msg", "Error sending confirmation: " + e.getMessage());
        }

        RequestDispatcher dispatcher = request.getRequestDispatcher("register.jsp");
        dispatcher.forward(request, response);
    }
}
