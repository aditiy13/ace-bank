<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account | AceBank</title>

    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdn.jsdelivr.net/npm/remixicon@4.2.0/fonts/remixicon.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        body { font-family: 'Inter', sans-serif; }
    </style>
</head>

<body class="bg-[#0f172a] text-slate-200 min-h-screen flex flex-col selection:bg-orange-500 selection:text-white pb-10">

<header class="w-full p-6 absolute top-0">
    <div class="max-w-7xl mx-auto flex justify-between items-center">
        <a href="index.jsp" class="flex items-center gap-3 hover:opacity-80 transition-opacity">
            <div class="w-10 h-10 bg-orange-500 rounded-xl flex items-center justify-center shadow-lg shadow-orange-500/20">
                <i class="ri-bank-line text-xl text-white"></i>
            </div>
            <h1 class="text-2xl font-extrabold tracking-tight text-white">Ace<span class="text-orange-500">Bank</span></h1>
        </a>
        <a href="login.jsp" class="text-sm font-semibold text-slate-400 hover:text-white transition-colors">Log In Instead</a>
    </div>
</header>

<main class="flex-grow flex items-center justify-center p-6 mt-20">
    <div class="w-full max-w-xl bg-[#1e293b] rounded-[2.5rem] p-8 md:p-12 shadow-2xl border border-white/5 relative overflow-hidden">

        <div class="absolute top-0 right-0 w-64 h-64 bg-orange-500/10 blur-[80px] rounded-full pointer-events-none"></div>

        <div class="mb-10 relative z-10">
            <h2 class="text-3xl font-extrabold text-white mb-2">Join AceBank</h2>
            <p class="text-slate-400 text-sm">Create your account in less than 2 minutes and start managing your money smarter.</p>
        </div>

        <form action="sign-up" method="POST" id="signup-form" class="space-y-6 relative z-10">

            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div class="space-y-2">
                    <label for="firstName" class="text-xs font-bold text-slate-400 uppercase tracking-wider ml-1">First Name</label>
                    <input type="text" id="firstName" name="firstName" required placeholder="FirstName"
                           class="w-full bg-[#0f172a] border border-slate-700/50 rounded-2xl py-3.5 px-5 text-white focus:ring-2 focus:ring-orange-500 outline-none transition-all placeholder:text-slate-600">
                </div>
                <div class="space-y-2">
                    <label for="lastName" class="text-xs font-bold text-slate-400 uppercase tracking-wider ml-1">Last Name</label>
                    <input type="text" id="lastName" name="lastName" required placeholder="LastName"
                           class="w-full bg-[#0f172a] border border-slate-700/50 rounded-2xl py-3.5 px-5 text-white focus:ring-2 focus:ring-orange-500 outline-none transition-all placeholder:text-slate-600">
                </div>
            </div>

            <div class="space-y-2">
                <label for="aadharNumber" class="text-xs font-bold text-slate-400 uppercase tracking-wider ml-1">Aadhar Number (12 Digits)</label>
                <div class="relative">
                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none text-slate-500">
                        <i class="ri-id-card-line text-lg"></i>
                    </div>
                    <input type="text" id="aadharNumber" name="aadharNumber" required placeholder="0000 0000 0000" pattern="\d{12}" title="Please enter exactly 12 digits"
                           class="w-full bg-[#0f172a] border border-slate-700/50 rounded-2xl py-3.5 pl-12 pr-5 text-white focus:ring-2 focus:ring-orange-500 outline-none transition-all placeholder:text-slate-600">
                </div>
            </div>

            <div class="space-y-2">
                <label for="email" class="text-xs font-bold text-slate-400 uppercase tracking-wider ml-1">Email Address</label>
                <div class="relative">
                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none text-slate-500">
                        <i class="ri-mail-line text-lg"></i>
                    </div>
                    <input type="email" id="email" name="email" required placeholder="student@university.edu"
                           class="w-full bg-[#0f172a] border border-slate-700/50 rounded-2xl py-3.5 pl-12 pr-5 text-white focus:ring-2 focus:ring-orange-500 outline-none transition-all placeholder:text-slate-600">
                </div>
            </div>

            <div class="space-y-2">
                <label for="password" class="text-xs font-bold text-slate-400 uppercase tracking-wider ml-1">Secure Password</label>
                <div class="relative">
                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none text-slate-500">
                        <i class="ri-lock-password-line text-lg"></i>
                    </div>
                    <input type="password" id="password" name="password" required placeholder="Min. 8 characters" minlength="8"
                           class="w-full bg-[#0f172a] border border-slate-700/50 rounded-2xl py-3.5 pl-12 pr-5 text-white focus:ring-2 focus:ring-orange-500 outline-none transition-all placeholder:text-slate-600">
                </div>
            </div>

            <button type="submit" id="submit-btn" class="w-full mt-4 bg-orange-500 py-4 rounded-2xl font-bold text-lg text-white shadow-xl shadow-orange-500/20 hover:bg-orange-600 hover:-translate-y-0.5 active:scale-95 transition-all flex justify-center items-center gap-2">
                Create Account <i class="ri-arrow-right-line"></i>
            </button>
        </form>

        <p class="mt-8 text-center text-slate-400 text-sm">
            By creating an account, you agree to our <a href="#" class="text-orange-500 hover:text-orange-400">Terms of Service</a>.
        </p>
    </div>
</main>

</body>
</html>