package com.acebank.lite.controllers;

import com.acebank.lite.util.MailUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.Random;

@WebServlet("/SendOTP")
public class SendOTP extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");

        // 1. Generate a secure 6-digit OTP
        String otp = String.format("%06d", new Random().nextInt(999999));

        // 2. Create the Masked Email Hint (e.g., st••••t@university.edu)
        String maskedEmail = email;
        if (email != null && email.contains("@")) {
            int atIndex = email.indexOf("@");
            if (atIndex > 2) {
                // Takes the first 2 letters, adds stars, and takes the last letter before the @ symbol
                maskedEmail = email.substring(0, 2) + "••••" + email.substring(atIndex - 1);
            }
        }

        // 3. Save Email, OTP, and Masked Email in a temporary session
        HttpSession session = request.getSession(true);
        session.setAttribute("resetEmail", email);
        session.setAttribute("resetOtp", otp);
        session.setAttribute("maskedEmail", maskedEmail); // <-- Saves the hint for the JSP!

        // 4. Send the Email using your Async MailUtil
        String subject = "AceBank Security: Password Reset OTP";
        String message = "Dear Customer,\n\n" +
                "We received a request to reset your AceBank password.\n\n" +
                "Your Secure OTP is: " + otp + "\n\n" +
                "This code is valid for 10 minutes. Please do not share this code with anyone.\n\n" +
                "If you did not request this, please contact our support immediately.\n\n" +
                "Securely,\nAceBank Fraud Protection Team";

        try {
            MailUtil.sendMailAsync(email, subject, message);
        } catch (Exception e) {
            e.printStackTrace();
        }

        // 5. Send the user to Step 2 of the UI
        response.sendRedirect("ChangePassword.jsp?step=2");
    }
}