<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AceBank | Elite Digital Banking</title>

    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdn.jsdelivr.net/npm/remixicon@4.2.0/fonts/remixicon.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;700;800&family=Outfit:wght@500;800;900&display=swap" rel="stylesheet">

    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        royalNavy: '#001A33',
                        electricBlue: '#007BFF'
                    }
                }
            }
        }
    </script>

    <style>
        html, body { height: 100%; margin: 0; overflow: hidden; background-color: #001A33; color: white; }
        body { font-family: 'Plus Jakarta Sans', sans-serif; display: flex; flex-direction: column; }

        /* Metallic Heading */
        .hero-heading {
            font-family: 'Outfit', sans-serif;
            letter-spacing: -0.04em;
            line-height: 0.85;
            background: linear-gradient(180deg, #FFFFFF 40%, #007BFF 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        /* Hover Effect for Titan & Flow Cards */
        .glass-card {
            background: rgba(255, 255, 255, 0.03);
            border: 1px solid rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(12px);
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }
        .glass-card:hover {
            transform: scale(1.05) translateX(10px);
            background: rgba(0, 123, 255, 0.1);
            border-color: #007BFF;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.4), 0 0 20px rgba(0, 123, 255, 0.2);
        }

        /* Subscriber/User Group Hover */
        .user-group-hover:hover .avatar-stack { margin-right: 0.5rem; }
        .user-group-hover:hover .badge-rotate { transform: rotate(360deg); }
        .avatar-stack { transition: all 0.3s ease; }

        /* General Button Hover */
        .btn-hover { transition: all 0.3s ease; }
        .btn-hover:hover { transform: translateY(-3px); filter: brightness(1.2); }

        /* Sign In Box Style */
        .signin-box {
            border: 1.5px solid rgba(0, 123, 255, 0.5);
            transition: all 0.3s ease;
        }
        .signin-box:hover { background: #007BFF; color: white !important; box-shadow: 0 0 15px rgba(0, 123, 255, 0.5); }
    </style>
</head>

<body class="antialiased">

<div class="absolute top-0 right-0 w-[600px] h-[600px] bg-electricBlue/5 blur-[150px] rounded-full pointer-events-none"></div>

<nav class="relative z-50 max-w-7xl w-full mx-auto px-8 py-6 flex justify-between items-center">
    <div class="flex items-center gap-3 group cursor-pointer">
        <div class="w-10 h-10 bg-electricBlue rounded-xl flex items-center justify-center shadow-lg transition-transform group-hover:rotate-12">
            <i class="ri-bank-line text-xl text-white"></i>
        </div>
        <h1 class="text-2xl font-[900] tracking-tighter text-white">Ace<span class="text-electricBlue">Bank.</span></h1>
    </div>

    <div class="flex items-center gap-6">
        <a href="login.jsp" class="signin-box px-6 py-2 rounded-xl text-[10px] font-black text-electricBlue tracking-widest uppercase">
            Client Login
        </a>
        <a href="sign-up.jsp" class="bg-white text-royalNavy px-6 py-2.5 rounded-xl text-[10px] font-black btn-hover tracking-widest uppercase shadow-xl">
            Open Account
        </a>
    </div>
</nav>

<main class="flex-grow flex items-center justify-center px-8 pb-10">
    <div class="max-w-7xl w-full grid grid-cols-1 lg:grid-cols-12 gap-12 items-center">

        <div class="lg:col-span-7 space-y-8">
            <div class="inline-flex items-center gap-3 px-4 py-1.5 rounded-full bg-electricBlue/10 border border-electricBlue/20">
                <span class="w-2 h-2 rounded-full bg-electricBlue animate-pulse"></span>
                <span class="text-[10px] font-black uppercase tracking-[0.2em] text-electricBlue">Future of Global Finance</span>
            </div>

            <h1 class="hero-heading text-7xl lg:text-[100px] font-[900]">
                Modern <br/> Wealth.
            </h1>

            <p class="text-xl text-slate-400 max-w-lg leading-relaxed font-medium">
                Elite digital banking for the modern visionary. <br/>
                <span class="text-white font-bold">Secure. Fast. Borderless.</span>
            </p>

            <div class="flex items-center gap-8 pt-4">
                <a href="sign-up.jsp" class="bg-electricBlue text-white px-12 py-5 rounded-[2rem] font-black text-lg btn-hover flex items-center justify-center gap-3 group">
                    Get Started <i class="ri-arrow-right-line transition-transform group-hover:translate-x-1 text-2xl"></i>
                </a>

                <div class="hidden sm:block border-l border-slate-700 pl-8 user-group-hover cursor-pointer group">
                    <div class="flex -space-x-3 mb-1">
                        <img class="avatar-stack w-10 h-10 rounded-full border-2 border-royalNavy group-hover:-translate-x-2" src="https://api.dicebear.com/7.x/avataaars/svg?seed=Felix" alt="user">
                        <img class="avatar-stack w-10 h-10 rounded-full border-2 border-royalNavy group-hover:translate-x-0" src="https://api.dicebear.com/7.x/avataaars/svg?seed=Aneka" alt="user">
                        <div class="badge-rotate w-10 h-10 rounded-full bg-electricBlue flex items-center justify-center text-[10px] font-black border-2 border-royalNavy transition-transform duration-700">+5k</div>
                    </div>
                    <p class="text-[10px] font-bold text-slate-500 tracking-widest uppercase group-hover:text-electricBlue transition-colors">Elite Members</p>
                </div>
            </div>
        </div>

        <div class="lg:col-span-5 flex flex-col gap-6">
            <div class="glass-card p-8 rounded-[2.5rem] cursor-pointer group">
                <div class="w-12 h-12 bg-electricBlue/20 text-electricBlue rounded-2xl flex items-center justify-center mb-4 border border-electricBlue/30 group-hover:bg-electricBlue group-hover:text-white transition-colors duration-300">
                    <i class="ri-shield-flash-fill text-2xl"></i>
                </div>
                <h3 class="text-2xl font-[800] text-white mb-2 tracking-tight">Titan Security</h3>
                <p class="text-sm text-slate-400 leading-relaxed">Advanced AES-256 encryption protecting your assets with multi-layer biometrics.</p>
            </div>

            <div class="glass-card p-8 rounded-[2.5rem] border-l-4 border-l-electricBlue cursor-pointer group">
                <div class="w-12 h-12 bg-white/10 text-white rounded-2xl flex items-center justify-center mb-4 group-hover:bg-white group-hover:text-royalNavy transition-colors duration-300">
                    <i class="ri-pulse-fill text-2xl"></i>
                </div>
                <h3 class="text-2xl font-[800] text-white mb-2 tracking-tight">Instant Sync</h3>
                <p class="text-sm text-slate-400 leading-relaxed">Experience global settlements in milliseconds. No borders, no delays, pure speed.</p>
            </div>
        </div>
    </div>
</main>

<footer class="p-8 text-center text-[10px] font-bold text-slate-600 uppercase tracking-[0.5em]">
    &copy; 2026 AceBank International &bull; Premium Member Services
</footer>

</body>
</html>