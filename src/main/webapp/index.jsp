<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AceBank | Secure Digital Banking</title>

    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdn.jsdelivr.net/npm/remixicon@4.2.0/fonts/remixicon.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <script>
        tailwind.config = { darkMode: 'class', }
    </script>

    <script>
        if (localStorage.getItem('color-theme') === 'dark' || (!('color-theme' in localStorage) && window.matchMedia('(prefers-color-scheme: dark)').matches)) {
            document.documentElement.classList.add('dark');
        } else {
            document.documentElement.classList.remove('dark');
        }
    </script>

    <style>
        body { font-family: 'Inter', sans-serif; transition: background-color 0.3s ease, color 0.3s ease; }

        /* Interactive Mouse Spotlight Glow Effect */
        #hero-grid:hover > .glow-card::after { opacity: 1; }
        .glow-card {
            background-color: rgba(255, 255, 255, 0.05);
            border-radius: 1.5rem;
            position: relative;
            cursor: pointer;
        }
        .dark .glow-card { background-color: rgba(255, 255, 255, 0.02); }
        .glow-card:hover::before { opacity: 1; }
        .glow-card::before, .glow-card::after {
            border-radius: inherit;
            content: "";
            height: 100%;
            left: 0px;
            opacity: 0;
            position: absolute;
            top: 0px;
            transition: opacity 500ms;
            width: 100%;
        }
        /* The glowing border */
        .glow-card::before {
            background: radial-gradient(800px circle at var(--mouse-x) var(--mouse-y), rgba(99, 102, 241, 0.4), transparent 40%);
            z-index: 3;
        }
        /* The inner glowing spotlight */
        .glow-card::after {
            background: radial-gradient(600px circle at var(--mouse-x) var(--mouse-y), rgba(99, 102, 241, 0.1), transparent 40%);
            z-index: 1;
        }
        .glow-card > .card-content {
            background-color: rgb(248, 250, 252); /* slate-50 */
            border-radius: inherit;
            margin: 1px;
            height: calc(100% - 2px);
            width: calc(100% - 2px);
            position: relative;
            z-index: 2;
        }
        .dark .glow-card > .card-content { background-color: rgb(9, 9, 11); /* zinc-950 */ }
    </style>
</head>

<body class="bg-slate-50 text-slate-900 dark:bg-[#09090b] dark:text-zinc-200 min-h-screen selection:bg-indigo-500 selection:text-white antialiased overflow-x-hidden relative">

<div class="absolute top-0 right-0 w-[500px] h-[500px] bg-indigo-500/10 blur-[150px] rounded-full pointer-events-none"></div>

<nav class="relative z-40 max-w-7xl mx-auto px-6 py-6 flex justify-between items-center">
    <div class="flex items-center gap-3">
        <div class="w-10 h-10 bg-indigo-600 rounded-xl flex items-center justify-center shadow-lg">
            <i class="ri-bank-line text-xl text-white"></i>
        </div>
        <h1 class="text-2xl font-extrabold tracking-tight text-slate-900 dark:text-white">Ace<span class="text-indigo-600">Bank</span></h1>
    </div>

    <div class="flex items-center gap-4 sm:gap-6">
        <button id="theme-toggle" type="button" class="text-slate-500 dark:text-zinc-400 hover:bg-slate-200 dark:hover:bg-zinc-800 focus:outline-none rounded-full p-2.5 transition-colors">
            <i id="theme-toggle-dark-icon" class="ri-moon-fill text-lg hidden"></i>
            <i id="theme-toggle-light-icon" class="ri-sun-fill text-lg hidden"></i>
        </button>
        <a href="login.jsp" class="text-sm font-semibold text-slate-600 dark:text-zinc-300 hover:text-indigo-600 dark:hover:text-white transition-colors">Sign In</a>
        <a href="sign-up.jsp" class="bg-slate-900 dark:bg-white text-white dark:text-slate-900 hover:bg-slate-800 dark:hover:bg-zinc-200 px-5 py-2.5 rounded-xl text-sm font-bold transition-all shadow-lg active:scale-95">
            Open Account
        </a>
    </div>
</nav>

<main class="relative z-10 max-w-7xl mx-auto px-6 pt-12 lg:pt-20 pb-20">
    <div class="grid grid-cols-1 lg:grid-cols-2 gap-16 items-center">

        <div class="space-y-8">
            <div class="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-indigo-100 dark:bg-indigo-500/10 text-indigo-700 dark:text-indigo-400 text-xs font-bold uppercase tracking-wider border border-indigo-200 dark:border-indigo-500/20">
                <i class="ri-lock-2-fill"></i> Enterprise-Grade Security
            </div>

            <h1 class="text-5xl lg:text-7xl font-extrabold tracking-tight text-slate-900 dark:text-white leading-[1.1]">
                The new standard in <span class="text-transparent bg-clip-text bg-gradient-to-r from-indigo-600 to-blue-500 dark:from-indigo-400 dark:to-blue-400">digital banking.</span>
            </h1>

            <p class="text-lg text-slate-600 dark:text-zinc-400 max-w-lg leading-relaxed">
                Protecting your privacy and growing your wealth. Experience seamless transfers, real-time analytics, and zero hidden fees with an account built for the modern economy.
            </p>

            <div class="flex flex-col sm:flex-row gap-4 pt-4">
                <a href="sign-up.jsp" class="bg-indigo-600 hover:bg-indigo-700 text-white px-8 py-4 rounded-xl font-bold text-center transition-all shadow-xl shadow-indigo-600/20 active:scale-95 flex items-center justify-center gap-2">
                    Get Started <i class="ri-arrow-right-line"></i>
                </a>
            </div>
        </div>

        <div id="hero-grid" class="grid grid-cols-1 sm:grid-cols-2 gap-4 relative w-full group">

            <div class="glow-card sm:col-span-2 p-[1px]">
                <div class="card-content p-8 flex flex-col justify-between">
                    <div class="w-12 h-12 rounded-full bg-emerald-100 dark:bg-emerald-500/10 text-emerald-600 dark:text-emerald-400 flex items-center justify-center mb-6">
                        <i class="ri-shield-keyhole-line text-2xl"></i>
                    </div>
                    <h3 class="text-xl font-bold text-slate-900 dark:text-white mb-2">Absolute Privacy</h3>
                    <p class="text-sm text-slate-500 dark:text-zinc-400">Your financial data is protected by AES-256 encryption. We never share your personal information or transaction history.</p>
                </div>
            </div>

            <div class="glow-card p-[1px]">
                <div class="card-content p-8 flex flex-col justify-between h-full">
                    <div class="w-12 h-12 rounded-full bg-orange-100 dark:bg-orange-500/10 text-orange-600 dark:text-orange-400 flex items-center justify-center mb-6">
                        <i class="ri-flashlight-line text-2xl"></i>
                    </div>
                    <h3 class="text-lg font-bold text-slate-900 dark:text-white mb-2">Instant Transfers</h3>
                    <p class="text-sm text-slate-500 dark:text-zinc-400">Send and receive funds globally in milliseconds with zero latency.</p>
                </div>
            </div>

            <div class="glow-card p-[1px]">
                <div class="card-content p-8 flex flex-col justify-between h-full">
                    <div class="w-12 h-12 rounded-full bg-blue-100 dark:bg-blue-500/10 text-blue-600 dark:text-blue-400 flex items-center justify-center mb-6">
                        <i class="ri-bar-chart-box-line text-2xl"></i>
                    </div>
                    <h3 class="text-lg font-bold text-slate-900 dark:text-white mb-2">Smart Insights</h3>
                    <p class="text-sm text-slate-500 dark:text-zinc-400">Track your spending patterns with built-in statement generation and CSV exports.</p>
                </div>
            </div>

        </div>
    </div>
</main>

<script>
    // 1. Mouse Spotlight Tracker Logic
    document.getElementById("hero-grid").onmousemove = e => {
        for(const card of document.getElementsByClassName("glow-card")) {
            const rect = card.getBoundingClientRect(),
                x = e.clientX - rect.left,
                y = e.clientY - rect.top;
            card.style.setProperty("--mouse-x", `${x}px`);
            card.style.setProperty("--mouse-y", `${y}px`);
        }
    }

    // 2. Theme Toggle Logic
    var themeToggleDarkIcon = document.getElementById('theme-toggle-dark-icon');
    var themeToggleLightIcon = document.getElementById('theme-toggle-light-icon');

    if (localStorage.getItem('color-theme') === 'dark' || (!('color-theme' in localStorage) && window.matchMedia('(prefers-color-scheme: dark)').matches)) {
        themeToggleLightIcon.classList.remove('hidden');
    } else {
        themeToggleDarkIcon.classList.remove('hidden');
    }

    var themeToggleBtn = document.getElementById('theme-toggle');
    themeToggleBtn.addEventListener('click', function() {
        themeToggleDarkIcon.classList.toggle('hidden');
        themeToggleLightIcon.classList.toggle('hidden');

        if (localStorage.getItem('color-theme')) {
            if (localStorage.getItem('color-theme') === 'light') {
                document.documentElement.classList.add('dark');
                localStorage.setItem('color-theme', 'dark');
            } else {
                document.documentElement.classList.remove('dark');
                localStorage.setItem('color-theme', 'light');
            }
        } else {
            if (document.documentElement.classList.contains('dark')) {
                document.documentElement.classList.remove('dark');
                localStorage.setItem('color-theme', 'light');
            } else {
                document.documentElement.classList.add('dark');
                localStorage.setItem('color-theme', 'dark');
            }
        }
    });
</script>

<c:if test="${param.msg == 'logged_out' || param.logout == 'true'}">
    <script>
        const isDark = document.documentElement.classList.contains('dark');
        Swal.fire({
            title: 'Signed Out',
            text: 'You have been securely logged out of your AceBank account.',
            icon: 'success',
            toast: true,
            position: 'top-end',
            showConfirmButton: false,
            timer: 3000,
            timerProgressBar: true,
            background: isDark ? '#09090b' : '#ffffff',
            color: isDark ? '#f4f4f5' : '#0f172a',
            iconColor: '#10b981',
            customClass: { popup: 'border border-slate-200 dark:border-zinc-800 shadow-xl mt-16 mr-6' }
        });
    </script>
</c:if>

</body>
</html>