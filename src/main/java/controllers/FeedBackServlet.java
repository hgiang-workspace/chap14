package controllers;

import utils.EmailUtil;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;


@WebServlet("/sendFeedback")
public class FeedBackServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String userEmail = request.getParameter("email");
        String message = request.getParameter("message");

        try {
            EmailUtil.sendEmail("ngiang2k5@gmail.com", "Feedback from " + userEmail, message);
            request.setAttribute("msg", "Your feedback has been sent successfully!");
        } catch (Exception e) {
            request.setAttribute("msg", "Error: " + e.getMessage());
        }

        RequestDispatcher dispatcher = request.getRequestDispatcher("feedback.jsp");
        dispatcher.forward(request, response);
    }
}
