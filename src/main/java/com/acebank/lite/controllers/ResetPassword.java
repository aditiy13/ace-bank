package com.acebank.lite.controllers;

import com.acebank.lite.service.BankService;
import com.acebank.lite.service.BankServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/ResetPassword")
public class ResetPassword extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final BankService bankService = new BankServiceImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("resetEmail") == null || session.getAttribute("resetOtp") == null) {
            response.sendRedirect("ChangePassword.jsp?error=invalid_otp");
            return;
        }

        String sessionOtp = (String) session.getAttribute("resetOtp");
        String email = (String) session.getAttribute("resetEmail");

        String userOtp = request.getParameter("otp");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        // 1. Verify Passwords Match
        if (!newPassword.equals(confirmPassword)) {
            response.sendRedirect("ChangePassword.jsp?step=2&error=password_mismatch");
            return;
        }

        // 2. Verify OTP Match
        if (!sessionOtp.equals(userOtp)) {
            response.sendRedirect("ChangePassword.jsp?step=2&error=invalid_otp");
            return;
        }

        try {
            // 3. Update the Database (You must add this method to your BankService/DAO!)
            boolean isUpdated = bankService.updatePassword(email, newPassword);

            if (isUpdated) {
                // Clear the temporary security session
                session.removeAttribute("resetEmail");
                session.removeAttribute("resetOtp");

                // Redirect to login with a success message!
                response.sendRedirect("login.jsp?msg=password_reset");
            } else {
                response.sendRedirect("ChangePassword.jsp?error=user_not_found");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("ChangePassword.jsp?error=system_error");
        }
    }
}