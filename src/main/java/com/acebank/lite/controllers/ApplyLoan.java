package com.acebank.lite.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/ApplyLoan")
public class ApplyLoan extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("email") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // 1. Get User Data
        String loanType = request.getParameter("loanType");
        String email = (String) session.getAttribute("email");
        String name = (String) session.getAttribute("firstName");

        // 2. Format the Email Message
        String subject = "Congratulations! Your " + loanType + " Application Received";
        String message = "Dear " + name + ",\n\n" +
                "Congratulations! You have successfully initiated an application for a " + loanType + " with AceBank.\n\n" +
                "Our loan processing team will review your profile and contact you within 24 hours to discuss the next steps.\n\n" +
                "Thank you for choosing AceBank!\n\n" +
                "Best Regards,\nAceBank Team";

        // 3. Send the Email (Using your MailUtil)
        // Ensure MailUtil has a static method named 'sendEmail' configured!
        try {
            com.acebank.lite.util.MailUtil.sendEmail(email, subject, message);
        } catch (Exception e) {
            System.out.println("Email failed to send: " + e.getMessage());
        }

        // 4. Redirect back to Dashboard to trigger the animation
        response.sendRedirect("home?loanApplied=" + loanType);
    }
}