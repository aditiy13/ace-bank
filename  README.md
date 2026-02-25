# 🏦 AceBank Lite

A robust, full-stack enterprise banking application built with Java, Servlets, JSP, and MySQL. AceBank Lite provides a secure, responsive, and premium digital banking experience featuring encrypted authentication, real-time OTP email notifications, and comprehensive transaction management.

## ✨ Key Features

* **Secure Authentication:** User registration and login protected by **BCrypt** password hashing.
* **OTP Password Recovery:** Two-step secure password reset flow using auto-generated 6-digit OTPs sent via asynchronous email notifications.
* **Transaction Management:** Users can seamlessly perform deposits, withdrawals, and secure account-to-account transfers.
* **Account Dashboards:** View real-time account balances, daily withdrawal limits, and download comprehensive transaction statements.
* **Loan Processing:** Integrated loan application system with automated email confirmations.
* **Premium UI/UX:** Fully responsive, modern frontend styled with **Tailwind CSS**, featuring dark/light mode toggles and animated **SweetAlert2** popups.

## 🛠️ Tech Stack

* **Backend:** Java 17+, Servlets, JSP, JSTL, JDBC
* **Frontend:** HTML5, Tailwind CSS, JavaScript, SweetAlert2, RemixIcons
* **Database:** MySQL
* **Server:** Apache Tomcat 11
* **Security:** BCrypt, JavaMail API (for SMTP email routing)

## 🚀 Local Setup Instructions

Since this repository follows security best practices, database credentials and SMTP app passwords are not tracked in version control.

### 1. Clone the Repository
```bash
git clone [https://github.com/amanpatel9516/ace-bank-lite.git](https://github.com/amanpatel9516/ace-bank-lite.git)
cd ace-bank-lite