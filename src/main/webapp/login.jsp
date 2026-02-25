<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | AceBank</title>

    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdn.jsdelivr.net/npm/remixicon@4.2.0/fonts/remixicon.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        body { font-family: 'Inter', sans-serif; }
    </style>
</head>

<body class="bg-[#0f172a] text-slate-200 min-h-screen flex flex-col selection:bg-orange-500 selection:text-white">

<header class="w-full p-6 absolute top-0">
    <div class="max-w-7xl mx-auto flex justify-between items-center">
        <a href="index.jsp" class="flex items-center gap-3 hover:opacity-80 transition-opacity">
            <div class="w-10 h-10 bg-orange-500 rounded-xl flex items-center justify-center shadow-lg shadow-orange-500/20">
                <i class="ri-bank-line text-xl text-white"></i>
            </div>
            <h1 class="text-2xl font-extrabold tracking-tight text-white">Ace<span class="text-orange-500">Bank</span></h1>
        </a>
        <a href="sign-up.jsp" class="text-sm font-semibold text-slate-400 hover:text-white transition-colors">Join Now</a>
    </div>
</header>

<main class="flex-grow flex items-center justify-center p-6 mt-12">
    <div class="w-full max-w-md bg-[#1e293b] rounded-[2.5rem] p-10 shadow-2xl border border-white/5 relative overflow-hidden">

        <div class="absolute top-0 left-1/2 -translate-x-1/2 w-48 h-48 bg-orange-500/10 blur-[60px] rounded-full pointer-events-none"></div>

        <div class="text-center mb-10 relative z-10">
            <h2 class="text-3xl font-extrabold text-white mb-2">Welcome Back</h2>
            <p class="text-slate-400 text-sm">Enter your credentials to access your account.</p>
        </div>

        <form action="Login" method="POST" class="space-y-6 relative z-10">

            <c:if test="${param.error != null}">
                <div class="bg-red-500/10 border border-red-500/20 text-red-400 p-4 rounded-2xl text-sm flex items-center gap-3">
                    <i class="ri-error-warning-fill text-lg"></i> Invalid credentials. Please try again.
                </div>
            </c:if>

            <div class="space-y-2">
                <label for="accNo" class="text-xs font-bold text-slate-400 uppercase tracking-wider ml-1">Account Number</label>
                <div class="relative">
                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none text-slate-500">
                        <i class="ri-user-6-line text-lg"></i>
                    </div>
                    <input type="text" id="accNo" name="accountNumber" required placeholder="0000 0000 0000"
                           class="w-full bg-[#0f172a] border border-slate-700/50 rounded-2xl py-4 pl-12 pr-4 text-white focus:ring-2 focus:ring-orange-500 focus:border-orange-500 outline-none transition-all placeholder:text-slate-600">
                </div>
            </div>

            <div class="space-y-2">
                <label for="pass" class="text-xs font-bold text-slate-400 uppercase tracking-wider ml-1">Password</label>
                <div class="relative">
                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none text-slate-500">
                        <i class="ri-lock-password-line text-lg"></i>
                    </div>
                    <input type="password" id="pass" name="password" required placeholder="••••••••"
                           class="w-full bg-[#0f172a] border border-slate-700/50 rounded-2xl py-4 pl-12 pr-4 text-white focus:ring-2 focus:ring-orange-500 focus:border-orange-500 outline-none transition-all placeholder:text-slate-600">
                </div>
            </div>

            <div class="flex items-center justify-between text-sm">
                <label for="remember" class="flex items-center gap-2 cursor-pointer text-slate-400 hover:text-slate-200 transition-colors">
                    <input type="checkbox" name="rememberMe" id="remember" class="w-4 h-4 rounded border-slate-700 bg-[#0f172a] text-orange-500 focus:ring-orange-500 focus:ring-offset-[#1e293b]">
                    Remember Me
                </label>
                <a href="ForgotPassword.jsp" class="text-orange-500 font-semibold hover:text-orange-400 transition-colors">Forgot Password?</a>
            </div>

            <button type="submit" class="w-full bg-orange-500 py-4 rounded-2xl font-bold text-lg text-white shadow-xl shadow-orange-500/20 hover:bg-orange-600 hover:-translate-y-0.5 active:scale-95 transition-all">
                Login to Account
            </button>
        </form>

        <p class="mt-8 text-center text-slate-400 text-sm">
            New to Ace Bank? <a href="sign-up.jsp" class="text-orange-500 font-bold hover:text-orange-400 transition-colors">Create an account</a>
        </p>
    </div>
</main>
<c:if test="${param.msg == 'registered'}">
    <script>
        const isDarkTheme = document.documentElement.classList.contains('dark');
        Swal.fire({
            title: 'Welcome to AceBank!',
            text: 'Your account has been successfully created. Please log in to continue.',
            icon: 'success',
            toast: true,
            position: 'top-end',
            showConfirmButton: false,
            timer: 4000,
            timerProgressBar: true,
            background: isDarkTheme ? '#09090b' : '#ffffff',
            color: isDarkTheme ? '#f4f4f5' : '#0f172a',
            iconColor: '#10b981',
            customClass: { popup: 'border border-slate-200 dark:border-zinc-800 shadow-xl mt-16 mr-6' }
        });
    </script>
</c:if>
</body>
</html>