<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reset Security Credentials | AceBank Premium</title>

    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdn.jsdelivr.net/npm/remixicon@4.2.0/fonts/remixicon.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <script>tailwind.config = { darkMode: 'class', }</script>
    <script>
        if (localStorage.getItem('color-theme') === 'dark' || (!('color-theme' in localStorage) && window.matchMedia('(prefers-color-scheme: dark)').matches)) {
            document.documentElement.classList.add('dark');
        } else {
            document.documentElement.classList.remove('dark');
        }
    </script>
    <style>body { font-family: 'Inter', sans-serif; transition: background-color 0.3s ease, color 0.3s ease; }</style>
</head>

<body class="bg-slate-50 text-slate-900 dark:bg-[#09090b] dark:text-zinc-200 min-h-screen selection:bg-indigo-500 selection:text-white flex items-center justify-center p-6">

<div class="absolute top-6 right-6 z-50">
    <button id="theme-toggle" type="button" class="text-slate-500 dark:text-zinc-400 hover:bg-slate-200 dark:hover:bg-zinc-800 focus:outline-none rounded-full p-2.5 transition-colors shadow-sm dark:shadow-none bg-white dark:bg-zinc-900 border border-slate-200 dark:border-zinc-800">
        <i id="theme-toggle-dark-icon" class="ri-moon-fill text-lg hidden"></i>
        <i id="theme-toggle-light-icon" class="ri-sun-fill text-lg hidden"></i>
    </button>
</div>

<div class="w-full max-w-md bg-white dark:bg-zinc-900 rounded-2xl border border-slate-200 dark:border-zinc-800 shadow-xl p-8 relative overflow-hidden">

    <div class="text-center mb-8">
        <div class="w-12 h-12 bg-indigo-100 dark:bg-indigo-500/10 text-indigo-600 dark:text-indigo-400 rounded-full flex items-center justify-center mx-auto mb-4">
            <i class="ri-shield-keyhole-line text-2xl"></i>
        </div>
        <h2 class="text-2xl font-extrabold tracking-tight text-slate-900 dark:text-white">Account Recovery</h2>
        <p class="text-sm text-slate-500 dark:text-zinc-400 mt-2">Securely reset your banking credentials.</p>
    </div>

    <c:if test="${empty param.step}">
        <form action="SendOTP" method="POST" class="space-y-5">
            <div class="space-y-1.5">
                <label class="text-xs font-bold text-slate-600 dark:text-zinc-400 uppercase tracking-wider ml-1">Registered Email</label>
                <div class="relative">
                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none text-slate-400 dark:text-zinc-500"><i class="ri-mail-line"></i></div>
                    <input type="email" name="email" required placeholder="Enter your email address"
                           class="w-full bg-slate-50 dark:bg-zinc-950 border border-slate-300 dark:border-zinc-800 rounded-xl py-3 pl-11 pr-4 text-sm text-slate-900 dark:text-white focus:ring-2 focus:ring-indigo-500 outline-none transition-all">
                </div>
            </div>
            <button type="submit" class="w-full bg-indigo-600 hover:bg-indigo-700 text-white py-3 rounded-xl font-bold shadow-lg shadow-indigo-600/20 active:scale-95 transition-all flex justify-center items-center gap-2">
                Send Secure OTP <i class="ri-send-plane-fill"></i>
            </button>
        </form>
    </c:if>

    <c:if test="${param.step == '2'}">
        <div class="bg-emerald-50 dark:bg-emerald-500/10 border border-emerald-200 dark:border-emerald-500/20 text-emerald-600 dark:text-emerald-400 p-4 rounded-xl text-sm font-medium mb-6 text-center">
            <div class="flex items-center justify-center gap-2 font-bold mb-1">
                <i class="ri-mail-check-fill text-lg"></i> OTP Sent Successfully
            </div>
            <p class="text-xs text-emerald-700 dark:text-emerald-300">
                Check your inbox at <br>
                <span class="font-bold tracking-widest text-sm mt-1 block text-emerald-800 dark:text-emerald-200">${sessionScope.maskedEmail}</span>
            </p>
        </div>


        <form action="ResetPassword" method="POST" class="space-y-5">
            <div class="space-y-1.5">
                <label class="text-xs font-bold text-slate-600 dark:text-zinc-400 uppercase tracking-wider ml-1">6-Digit OTP</label>
                <div class="relative">
                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none text-slate-400 dark:text-zinc-500"><i class="ri-message-3-line"></i></div>
                    <input type="text" name="otp" required placeholder="XXXXXX" maxlength="6" pattern="\d{6}"
                           class="w-full bg-slate-50 dark:bg-zinc-950 border border-slate-300 dark:border-zinc-800 rounded-xl py-3 pl-11 pr-4 text-sm tracking-widest font-mono text-slate-900 dark:text-white focus:ring-2 focus:ring-indigo-500 outline-none transition-all text-center">
                </div>
            </div>

            <div class="space-y-1.5">
                <label class="text-xs font-bold text-slate-600 dark:text-zinc-400 uppercase tracking-wider ml-1">New Password</label>
                <div class="relative">
                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none text-slate-400 dark:text-zinc-500"><i class="ri-lock-password-line"></i></div>
                    <input type="password" name="newPassword" required placeholder="Min. 8 characters" minlength="8"
                           class="w-full bg-slate-50 dark:bg-zinc-950 border border-slate-300 dark:border-zinc-800 rounded-xl py-3 pl-11 pr-4 text-sm text-slate-900 dark:text-white focus:ring-2 focus:ring-indigo-500 outline-none transition-all">
                </div>
            </div>

            <div class="space-y-1.5">
                <label class="text-xs font-bold text-slate-600 dark:text-zinc-400 uppercase tracking-wider ml-1">Confirm Password</label>
                <div class="relative">
                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none text-slate-400 dark:text-zinc-500"><i class="ri-lock-password-fill"></i></div>
                    <input type="password" name="confirmPassword" required placeholder="Re-enter new password" minlength="8"
                           class="w-full bg-slate-50 dark:bg-zinc-950 border border-slate-300 dark:border-zinc-800 rounded-xl py-3 pl-11 pr-4 text-sm text-slate-900 dark:text-white focus:ring-2 focus:ring-indigo-500 outline-none transition-all">
                </div>
            </div>

            <button type="submit" class="w-full bg-emerald-600 hover:bg-emerald-700 text-white py-3 rounded-xl font-bold shadow-lg shadow-emerald-600/20 active:scale-95 transition-all flex justify-center items-center gap-2">
                Confirm & Reset <i class="ri-check-line"></i>
            </button>
        </form>
    </c:if>

    <div class="mt-6 text-center">
        <a href="login.jsp" class="text-sm font-semibold text-slate-500 hover:text-indigo-600 dark:hover:text-indigo-400 transition-colors"><i class="ri-arrow-left-line"></i> Back to Login</a>
    </div>
</div>

<script>
    var themeToggleBtn = document.getElementById('theme-toggle');
    var themeToggleDarkIcon = document.getElementById('theme-toggle-dark-icon');
    var themeToggleLightIcon = document.getElementById('theme-toggle-light-icon');

    if (document.documentElement.classList.contains('dark')) { themeToggleLightIcon.classList.remove('hidden'); }
    else { themeToggleDarkIcon.classList.remove('hidden'); }

    themeToggleBtn.addEventListener('click', function() {
        themeToggleDarkIcon.classList.toggle('hidden');
        themeToggleLightIcon.classList.toggle('hidden');
        if (document.documentElement.classList.contains('dark')) {
            document.documentElement.classList.remove('dark');
            localStorage.setItem('color-theme', 'light');
        } else {
            document.documentElement.classList.add('dark');
            localStorage.setItem('color-theme', 'dark');
        }
    });
</script>

<c:if test="${not empty param.error}">
    <script>
        const isDark = document.documentElement.classList.contains('dark');
        let errorMsg = "Something went wrong.";
        if ('${param.error}' === 'invalid_otp') errorMsg = "The OTP you entered is incorrect or expired.";
        if ('${param.error}' === 'password_mismatch') errorMsg = "Your new passwords do not match.";
        if ('${param.error}' === 'user_not_found') errorMsg = "We couldn't find an account with that email.";

        Swal.fire({
            title: 'Reset Failed', text: errorMsg, icon: 'error',
            background: isDark ? '#09090b' : '#ffffff', color: isDark ? '#f4f4f5' : '#0f172a',
            confirmButtonColor: '#4f46e5', customClass: { popup: 'border border-slate-200 dark:border-zinc-800 rounded-2xl shadow-xl' }
        });
    </script>
</c:if>
</body>
</html>