package com.acebank.lite.controllers;

import com.acebank.lite.models.Transaction;
import com.acebank.lite.service.BankService;
import com.acebank.lite.service.BankServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.io.Serial;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.List;

@WebServlet("/DownloadCSV")
public class DownloadCSV extends HttpServlet {
    @Serial
    private static final long serialVersionUID = 1L;
    private final BankService bankService = new BankServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("accountNumber") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int accountNumber = (int) session.getAttribute("accountNumber");
        String fromDateStr = request.getParameter("fromDate");
        String toDateStr = request.getParameter("toDate");

        try {
            // Parse the dates sent by your HTML form
            LocalDate fromDate = LocalDate.parse(fromDateStr);
            LocalDate toDate = LocalDate.parse(toDateStr);

            // Command the browser to download this as a CSV file
            response.setContentType("text/csv");
            response.setHeader("Content-Disposition", "attachment; filename=\"AceBank_Statement_" + fromDate + "_to_" + toDate + ".csv\"");

            // Fetch the user's transactions
            List<Transaction> allTx = bankService.getTransactionHistory(accountNumber);
            PrintWriter writer = response.getWriter();

            // Write the CSV Column Headers
            writer.println("Date,Transaction Type,Reference,Amount (INR)");

            // Loop through transactions and only write the ones inside the date range
            for (Transaction tx : allTx) {
                LocalDate txDate = tx.createdAt().toLocalDate();

                if (!txDate.isBefore(fromDate) && !txDate.isAfter(toDate)) {

                    // Format the Reference cleanly
                    String reference = tx.remark();
                    if ("TRANSFER".equals(tx.txType())) {
                        reference = (tx.senderAccount() == accountNumber)
                                ? "To Account: " + tx.receiverAccount()
                                : "From Account: " + tx.senderAccount();
                    }

                    // Write the transaction row
                    writer.println(txDate + "," + tx.txType() + ",\"" + reference + "\"," + tx.amount());
                }
            }
            writer.flush();
            writer.close();

        } catch (DateTimeParseException e) {
            response.sendRedirect("home?error=invalid_dates");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("home?error=download_failed");
        }
    }
}