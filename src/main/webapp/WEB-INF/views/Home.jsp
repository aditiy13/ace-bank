<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard | AceBank Premium</title>

    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdn.jsdelivr.net/npm/remixicon@4.2.0/fonts/remixicon.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <script>
        tailwind.config = {
            darkMode: 'class',
        }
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
        ::-webkit-scrollbar { width: 6px; }
        ::-webkit-scrollbar-track { background: transparent; }
        ::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 10px; }
        .dark ::-webkit-scrollbar-thumb { background: #3f3f46; }

        .modal-enter { animation: modalFadeIn 0.2s cubic-bezier(0.16, 1, 0.3, 1) forwards; }
        @keyframes modalFadeIn { from { opacity: 0; transform: translateY(10px) scale(0.98); } to { opacity: 1; transform: translateY(0) scale(1); } }
    </style>
</head>

<body class="bg-slate-50 text-slate-900 dark:bg-[#09090b] dark:text-zinc-200 min-h-screen selection:bg-indigo-500 selection:text-white pb-12 antialiased">

<header class="bg-white/80 dark:bg-[#09090b]/80 backdrop-blur-xl border-b border-slate-200 dark:border-zinc-800/80 sticky top-0 z-40 transition-colors">
    <div class="max-w-7xl mx-auto px-6 py-4 flex justify-between items-center">
        <div class="flex items-center gap-3">
            <div class="w-9 h-9 bg-orange-500 rounded-lg flex items-center justify-center shadow-sm">
                <i class="ri-bank-line text-lg text-white"></i>
            </div>
            <h1 class="text-xl font-bold tracking-tight text-slate-800 dark:text-white">Ace<span class="text-orange-500">Bank</span></h1>
        </div>

        <nav class="flex items-center gap-4 sm:gap-6">
            <button id="theme-toggle" type="button" class="text-slate-500 dark:text-zinc-400 hover:bg-slate-100 dark:hover:bg-zinc-800 focus:outline-none rounded-lg text-sm p-2 transition-colors">
                <i id="theme-toggle-dark-icon" class="ri-moon-fill text-xl hidden"></i>
                <i id="theme-toggle-light-icon" class="ri-sun-fill text-xl hidden"></i>
            </button>

            <div class="h-4 w-px bg-slate-300 dark:bg-zinc-800"></div>
            <a href="ChangePassword.jsp" class="text-sm font-medium text-slate-500 dark:text-zinc-400 hover:text-slate-900 dark:hover:text-white transition-colors">Security</a>
            <div class="h-4 w-px bg-slate-300 dark:bg-zinc-800 hidden sm:block"></div>
            <a href="Logout" class="hidden sm:flex items-center gap-2 text-sm font-semibold text-slate-500 dark:text-zinc-400 hover:text-red-500 dark:hover:text-red-400 transition-colors">
                <i class="ri-logout-box-r-line text-lg"></i> Sign Out
            </a>
        </nav>
    </div>
</header>

<main class="max-w-7xl mx-auto px-6 mt-10 relative z-10">

    <div class="flex flex-col md:flex-row md:items-end justify-between mb-8 gap-4 border-b border-slate-200 dark:border-zinc-800/80 pb-6 transition-colors">
        <div>
            <p class="text-slate-500 dark:text-zinc-400 text-sm font-medium mb-1 flex items-center gap-2">
                <i class="ri-shield-user-fill text-indigo-500"></i> Authenticated Session
            </p>
            <h1 class="text-3xl font-bold text-slate-900 dark:text-white tracking-tight">Welcome, ${sessionScope.firstName}</h1>
        </div>

        <div class="flex items-center gap-4">
            <div class="bg-white dark:bg-zinc-900 border border-slate-200 dark:border-zinc-800 px-4 py-2 rounded-lg flex items-center gap-3 transition-colors shadow-sm">
                <span class="text-xs text-slate-500 dark:text-zinc-500 font-medium uppercase tracking-wider">Account</span>
                <span class="text-sm text-slate-800 dark:text-zinc-200 font-mono tracking-wide">${sessionScope.accountNumber}</span>
            </div>

            <button onclick="openLoanModal()" class="bg-indigo-600 hover:bg-indigo-700 text-white px-5 py-2 rounded-lg text-sm font-semibold transition-all flex items-center gap-2 shadow-sm active:scale-95">
                <i class="ri-hand-coin-fill text-lg"></i> View Offers
            </button>
        </div>
    </div>

    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">

        <div class="lg:col-span-1 space-y-6">

            <div class="bg-gradient-to-br from-indigo-600 to-blue-700 dark:from-zinc-800 dark:to-zinc-900 p-7 rounded-2xl shadow-lg relative overflow-hidden group">
                <div class="relative z-10">
                    <p class="text-indigo-100 dark:text-zinc-400 text-xs font-semibold uppercase tracking-widest mb-4 flex justify-between items-center">
                        Available Balance <i class="ri-mastercard-fill text-2xl opacity-80"></i>
                    </p>
                    <h1 class="text-4xl font-bold text-white tracking-tight mb-2">₹${sessionScope.balance}</h1>
                    <p class="text-emerald-300 dark:text-emerald-400 text-xs font-medium flex items-center gap-1 mt-4">
                        <i class="ri-checkbox-circle-fill"></i> Ready for transactions
                    </p>
                </div>
            </div>

            <div class="bg-white dark:bg-zinc-900/50 rounded-2xl p-6 border border-slate-200 dark:border-zinc-800/80 shadow-sm transition-colors">
                <h3 class="text-sm font-semibold text-slate-800 dark:text-zinc-400 mb-5 uppercase tracking-wider">Manage Funds</h3>

                <div class="space-y-5">
                    <form action="home" method="post" class="relative group">
                        <label class="text-xs text-slate-500 dark:text-zinc-500 font-medium mb-1 block">Quick Deposit</label>
                        <div class="flex gap-2">
                            <div class="relative flex-grow">
                                <span class="absolute inset-y-0 left-0 flex items-center pl-3 text-slate-400 dark:text-zinc-500">₹</span>
                                <input type="text" name="deposit" placeholder="0.00" pattern="[0-9]*\.?[0-9]+" inputmode="decimal" required
                                       class="w-full bg-slate-50 dark:bg-zinc-950 border border-slate-300 dark:border-zinc-800 rounded-lg py-2.5 pl-8 pr-3 text-sm text-slate-900 dark:text-white focus:ring-1 focus:ring-emerald-500 focus:border-emerald-500 outline-none transition-colors placeholder:text-slate-400 dark:placeholder:text-zinc-700">
                            </div>
                            <button type="submit" class="bg-emerald-50 dark:bg-zinc-800 hover:bg-emerald-500 text-emerald-600 dark:text-zinc-300 hover:text-white dark:hover:text-emerald-400 border border-emerald-200 dark:border-zinc-700 dark:hover:border-emerald-500/50 px-4 rounded-lg text-sm font-semibold transition-all">
                                Add
                            </button>
                        </div>
                    </form>

                    <div class="h-px w-full bg-slate-100 dark:bg-zinc-800/50 transition-colors"></div>

                    <form action="home" method="post" class="relative group">
                        <label class="text-xs text-slate-500 dark:text-zinc-500 font-medium mb-1 block">ATM Withdrawal</label>
                        <div class="flex gap-2">
                            <div class="relative flex-grow">
                                <span class="absolute inset-y-0 left-0 flex items-center pl-3 text-slate-400 dark:text-zinc-500">₹</span>
                                <input type="text" name="withdraw" placeholder="0.00" pattern="[0-9]*\.?[0-9]+" inputmode="decimal" required
                                       class="w-full bg-slate-50 dark:bg-zinc-950 border border-slate-300 dark:border-zinc-800 rounded-lg py-2.5 pl-8 pr-3 text-sm text-slate-900 dark:text-white focus:ring-1 focus:ring-slate-400 dark:focus:ring-zinc-500 dark:focus:border-zinc-500 outline-none transition-colors placeholder:text-slate-400 dark:placeholder:text-zinc-700">
                            </div>
                            <button type="submit" class="bg-slate-100 dark:bg-zinc-800 hover:bg-slate-200 dark:hover:bg-zinc-700 text-slate-700 dark:text-zinc-300 border border-slate-200 dark:border-zinc-700 px-4 rounded-lg text-sm font-semibold transition-all">
                                Pull
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <div class="lg:col-span-2 space-y-6">

            <div class="bg-white dark:bg-zinc-900/50 rounded-2xl p-6 border border-slate-200 dark:border-zinc-800/80 shadow-sm transition-colors">
                <h3 class="text-sm font-semibold text-slate-800 dark:text-zinc-400 mb-5 uppercase tracking-wider">Domestic Transfer</h3>
                <form action="home" method="post" class="flex flex-col sm:flex-row gap-3">
                    <div class="flex-1">
                        <label class="text-xs text-slate-500 dark:text-zinc-500 font-medium mb-1 block">Recipient A/C</label>
                        <input type="text" name="toAccount" placeholder="Account Number" required
                               class="w-full bg-slate-50 dark:bg-zinc-950 border border-slate-300 dark:border-zinc-800 rounded-lg py-2.5 px-3 text-sm text-slate-900 dark:text-white focus:ring-1 focus:ring-indigo-500 focus:border-indigo-500 outline-none transition-colors placeholder:text-slate-400 dark:placeholder:text-zinc-700">
                    </div>
                    <div class="flex-1">
                        <label class="text-xs text-slate-500 dark:text-zinc-500 font-medium mb-1 block">Amount</label>
                        <div class="relative">
                            <span class="absolute inset-y-0 left-0 flex items-center pl-3 text-slate-400 dark:text-zinc-500">₹</span>
                            <input type="text" name="toAmount" placeholder="0.00" pattern="[0-9]*\.?[0-9]+" inputmode="decimal" required
                                   class="w-full bg-slate-50 dark:bg-zinc-950 border border-slate-300 dark:border-zinc-800 rounded-lg py-2.5 pl-8 pr-3 text-sm text-slate-900 dark:text-white focus:ring-1 focus:ring-indigo-500 focus:border-indigo-500 outline-none transition-colors placeholder:text-slate-400 dark:placeholder:text-zinc-700">
                        </div>
                    </div>
                    <div class="flex items-end">
                        <button type="submit" class="w-full sm:w-auto bg-slate-900 dark:bg-white hover:bg-slate-800 dark:hover:bg-zinc-200 text-white dark:text-black font-bold py-2.5 px-6 rounded-lg active:scale-95 transition-all text-sm h-[42px]">
                            Send Money
                        </button>
                    </div>
                </form>
            </div>

            <section class="bg-white dark:bg-zinc-900/50 rounded-2xl border border-slate-200 dark:border-zinc-800/80 shadow-sm flex flex-col h-[460px] overflow-hidden transition-colors">

                <div class="p-5 border-b border-slate-200 dark:border-zinc-800/80 flex flex-col sm:flex-row sm:justify-between sm:items-center gap-4 bg-slate-50 dark:bg-zinc-900 transition-colors">
                    <h3 class="text-sm font-semibold text-slate-800 dark:text-zinc-400 uppercase tracking-wider">Transaction History</h3>

                    <form action="DownloadCSV" method="GET" class="flex items-center gap-2 bg-white dark:bg-zinc-950 p-1 rounded-md border border-slate-300 dark:border-zinc-800 shadow-sm dark:shadow-none transition-colors">
                        <input type="date" name="fromDate" required class="bg-transparent text-xs text-slate-600 dark:text-zinc-400 outline-none px-2 focus:text-indigo-600 dark:focus:text-white">
                        <span class="text-slate-400 dark:text-zinc-600">-</span>
                        <input type="date" name="toDate" required class="bg-transparent text-xs text-slate-600 dark:text-zinc-400 outline-none px-2 focus:text-indigo-600 dark:focus:text-white">
                        <button type="submit" class="bg-slate-100 dark:bg-zinc-800 hover:bg-slate-200 dark:hover:bg-zinc-700 text-slate-700 dark:text-zinc-300 px-3 py-1 rounded text-xs font-semibold transition-all border border-slate-200 dark:border-zinc-700">
                            Export CSV
                        </button>
                    </form>
                </div>

                <div class="overflow-y-auto flex-grow px-2 py-2">
                    <div class="divide-y divide-slate-100 dark:divide-zinc-800/60">
                        <c:forEach var="tx" items="${sessionScope.transactionDetailsList}">
                            <div class="p-3 hover:bg-slate-50 dark:hover:bg-zinc-800/30 rounded-lg transition-colors flex items-center justify-between">
                                <div class="flex items-center gap-4">
                                    <div class="w-10 h-10 rounded-full flex items-center justify-center border border-slate-200 dark:border-zinc-800 bg-white dark:bg-zinc-900
                                                ${tx.txType() == 'DEPOSIT' ? 'text-emerald-500 dark:text-emerald-400' : tx.txType() == 'WITHDRAWAL' ? 'text-slate-500 dark:text-zinc-400' : 'text-indigo-500 dark:text-indigo-400'}">
                                        <i class="${tx.txType() == 'DEPOSIT' ? 'ri-download-line' : tx.txType() == 'WITHDRAWAL' ? 'ri-upload-line' : 'ri-arrow-left-right-line'}"></i>
                                    </div>
                                    <div>
                                        <h4 class="font-medium text-slate-900 dark:text-zinc-200 text-sm">
                                            <c:choose>
                                                <c:when test="${tx.txType() == 'TRANSFER'}">
                                                    ${tx.senderAccount() == sessionScope.accountNumber ? 'Transfer to' : 'Transfer from'}
                                                    <span class="font-mono text-slate-500 dark:text-zinc-400 ml-1">${tx.senderAccount() == sessionScope.accountNumber ? tx.receiverAccount() : tx.senderAccount()}</span>
                                                </c:when>
                                                <c:otherwise>${tx.remark()}</c:otherwise>
                                            </c:choose>
                                        </h4>
                                        <p class="text-xs text-slate-500 dark:text-zinc-500 mt-0.5">${tx.createdAt()}</p>
                                    </div>
                                </div>
                                <div class="text-right">
                                        <span class="text-sm font-semibold font-mono ${tx.txType() == 'DEPOSIT' || (tx.txType() == 'TRANSFER' && tx.receiverAccount() == sessionScope.accountNumber) ? 'text-emerald-600 dark:text-emerald-400' : 'text-slate-900 dark:text-zinc-200'}">
                                            ${tx.txType() == 'DEPOSIT' || (tx.txType() == 'TRANSFER' && tx.receiverAccount() == sessionScope.accountNumber) ? '+' : '-'}₹${tx.amount()}
                                        </span>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                    <c:if test="${empty sessionScope.transactionDetailsList}">
                        <div class="text-center py-16 text-slate-400 dark:text-zinc-600">
                            <i class="ri-file-list-3-line text-3xl mb-2 block"></i>
                            <p class="text-sm">No transaction history available.</p>
                        </div>
                    </c:if>
                </div>
            </section>
        </div>
    </div>
</main>

<div id="loanModal" class="hidden fixed inset-0 z-50 flex items-center justify-center bg-slate-900/60 dark:bg-black/60 backdrop-blur-sm px-4 transition-opacity">
    <div class="bg-white dark:bg-zinc-900 w-full max-w-3xl rounded-2xl border border-slate-200 dark:border-zinc-800 shadow-2xl relative modal-enter overflow-hidden transition-colors">

        <div class="border-b border-slate-200 dark:border-zinc-800 p-6 flex justify-between items-center bg-slate-50 dark:bg-zinc-950/50 transition-colors">
            <div>
                <h2 class="text-xl font-bold text-slate-900 dark:text-white flex items-center gap-2">
                    <i class="ri-hand-coin-fill text-indigo-500"></i> Lending & Mortgages
                </h2>
                <p class="text-slate-500 dark:text-zinc-400 text-xs mt-1">Select a product to initiate your application.</p>
            </div>
            <button onclick="closeLoanModal()" class="text-slate-400 dark:text-zinc-500 hover:text-slate-800 dark:hover:text-white transition-colors bg-slate-200/50 dark:bg-zinc-800 hover:bg-slate-200 dark:hover:bg-zinc-700 p-2 rounded-lg">
                <i class="ri-close-line text-xl"></i>
            </button>
        </div>

        <div class="p-6 grid grid-cols-1 md:grid-cols-3 gap-4">
            <form action="ApplyLoan" method="POST" class="bg-slate-50 dark:bg-zinc-950 p-5 rounded-xl border border-slate-200 dark:border-zinc-800 hover:border-indigo-400 dark:hover:border-indigo-500/50 transition-all text-center group">
                <input type="hidden" name="loanType" value="Auto Loan">
                <div class="w-12 h-12 mx-auto bg-white dark:bg-zinc-900 border border-slate-200 dark:border-zinc-800 rounded-full flex items-center justify-center mb-4 text-indigo-500 dark:text-indigo-400 group-hover:bg-indigo-50 dark:group-hover:bg-indigo-500/10 transition-colors shadow-sm dark:shadow-none">
                    <i class="ri-roadster-fill text-xl"></i>
                </div>
                <h4 class="text-base text-slate-900 dark:text-zinc-200 font-semibold">Auto Loan</h4>
                <p class="text-xs text-slate-500 dark:text-zinc-500 mb-5 mt-1">Up to ₹10L @ 8.5%</p>
                <button type="submit" class="w-full bg-white dark:bg-zinc-800 hover:bg-indigo-600 hover:text-white dark:text-white py-2 rounded-lg text-sm font-medium border border-slate-200 dark:border-transparent shadow-sm transition-colors">Apply</button>
            </form>

            <form action="ApplyLoan" method="POST" class="bg-slate-50 dark:bg-zinc-950 p-5 rounded-xl border border-slate-200 dark:border-zinc-800 hover:border-emerald-400 dark:hover:border-emerald-500/50 transition-all text-center group">
                <input type="hidden" name="loanType" value="Mortgage">
                <div class="w-12 h-12 mx-auto bg-white dark:bg-zinc-900 border border-slate-200 dark:border-zinc-800 rounded-full flex items-center justify-center mb-4 text-emerald-500 dark:text-emerald-400 group-hover:bg-emerald-50 dark:group-hover:bg-emerald-500/10 transition-colors shadow-sm dark:shadow-none">
                    <i class="ri-home-smile-fill text-xl"></i>
                </div>
                <h4 class="text-base text-slate-900 dark:text-zinc-200 font-semibold">Mortgage</h4>
                <p class="text-xs text-slate-500 dark:text-zinc-500 mb-5 mt-1">Up to ₹50L @ 7.2%</p>
                <button type="submit" class="w-full bg-white dark:bg-zinc-800 hover:bg-emerald-600 hover:text-white dark:text-white py-2 rounded-lg text-sm font-medium border border-slate-200 dark:border-transparent shadow-sm transition-colors">Apply</button>
            </form>

            <form action="ApplyLoan" method="POST" class="bg-slate-50 dark:bg-zinc-950 p-5 rounded-xl border border-slate-200 dark:border-zinc-800 hover:border-orange-400 dark:hover:border-orange-500/50 transition-all text-center group">
                <input type="hidden" name="loanType" value="Personal Loan">
                <div class="w-12 h-12 mx-auto bg-white dark:bg-zinc-900 border border-slate-200 dark:border-zinc-800 rounded-full flex items-center justify-center mb-4 text-orange-500 dark:text-orange-400 group-hover:bg-orange-50 dark:group-hover:bg-orange-500/10 transition-colors shadow-sm dark:shadow-none">
                    <i class="ri-wallet-3-fill text-xl"></i>
                </div>
                <h4 class="text-base text-slate-900 dark:text-zinc-200 font-semibold">Personal</h4>
                <p class="text-xs text-slate-500 dark:text-zinc-500 mb-5 mt-1">Pre-approved instantly</p>
                <button type="submit" class="w-full bg-white dark:bg-zinc-800 hover:bg-orange-600 hover:text-white dark:text-white py-2 rounded-lg text-sm font-medium border border-slate-200 dark:border-transparent shadow-sm transition-colors">Apply</button>
            </form>
        </div>
    </div>
</div>

<script>
    // Modal Logic
    function openLoanModal() { document.getElementById('loanModal').classList.remove('hidden'); }
    function closeLoanModal() { document.getElementById('loanModal').classList.add('hidden'); }

    // Theme Toggle Logic
    var themeToggleDarkIcon = document.getElementById('theme-toggle-dark-icon');
    var themeToggleLightIcon = document.getElementById('theme-toggle-light-icon');

    // Change the icons inside the button based on previous settings
    if (localStorage.getItem('color-theme') === 'dark' || (!('color-theme' in localStorage) && window.matchMedia('(prefers-color-scheme: dark)').matches)) {
        themeToggleLightIcon.classList.remove('hidden');
    } else {
        themeToggleDarkIcon.classList.remove('hidden');
    }

    var themeToggleBtn = document.getElementById('theme-toggle');

    themeToggleBtn.addEventListener('click', function() {
        // toggle icons
        themeToggleDarkIcon.classList.toggle('hidden');
        themeToggleLightIcon.classList.toggle('hidden');

        // if set via local storage previously
        if (localStorage.getItem('color-theme')) {
            if (localStorage.getItem('color-theme') === 'light') {
                document.documentElement.classList.add('dark');
                localStorage.setItem('color-theme', 'dark');
            } else {
                document.documentElement.classList.remove('dark');
                localStorage.setItem('color-theme', 'light');
            }
        } else {
            // if NOT set via local storage previously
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

<c:if test="${not empty param.loanApplied}">
    <script>
        // Determine background color based on active theme
        const isDark = document.documentElement.classList.contains('dark');

        Swal.fire({
            title: 'Application Received',
            text: 'Your ${param.loanApplied} request is securely processing. Check your email for details.',
            icon: 'success',
            background: isDark ? '#18181b' : '#ffffff',
            color: isDark ? '#f4f4f5' : '#0f172a',
            confirmButtonColor: '#4f46e5',
            confirmButtonText: 'Continue',
            customClass: { popup: 'border border-slate-200 dark:border-zinc-800 rounded-2xl shadow-xl' }
        });
    </script>
</c:if>

</body>
</html>