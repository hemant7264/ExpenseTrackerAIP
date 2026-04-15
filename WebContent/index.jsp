<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Expense Tracker - Welcome</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: { sans: ['Outfit', 'sans-serif'] },
                    colors: { primary: '#3b82f6', secondary: '#8b5cf6' },
                    animation: { 'fade-in': 'fadeIn 0.8s ease-out forwards', 'float': 'float 6s ease-in-out infinite' },
                    keyframes: {
                        fadeIn: { '0%': { opacity: '0', transform: 'translateY(20px)' }, '100%': { opacity: '1', transform: 'translateY(0)' } },
                        float: { '0%, 100%': { transform: 'translateY(0)' }, '50%': { transform: 'translateY(-20px)' } }
                    }
                }
            }
        }
    </script>
    <style>
        body { background-color: #0f172a; color: #f8fafc; background-image: radial-gradient(circle at 15% 50%, rgba(59, 130, 246, 0.15), transparent 25%), radial-gradient(circle at 85% 30%, rgba(139, 92, 246, 0.15), transparent 25%); min-height: 100vh; }
        .glass { background: rgba(30, 41, 59, 0.7); backdrop-filter: blur(20px); -webkit-backdrop-filter: blur(20px); border: 1px solid rgba(255, 255, 255, 0.05); }
        .btn-gradient { background: linear-gradient(135deg, #3b82f6, #8b5cf6); transition: all 0.3s; position: relative; z-index: 1; }
        .btn-gradient::before { content: ''; position: absolute; top:0; left:0; width:100%; height:100%; background: linear-gradient(135deg, #2563eb, #7c3aed); z-index: -1; transition: opacity 0.3s; opacity: 0; }
        .btn-gradient:hover::before { opacity: 1; }
        .btn-gradient:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(59, 130, 246, 0.4); }
    </style>
</head>
<body class="flex flex-col items-center justify-center relative overflow-hidden">
    
    <div class="absolute top-1/4 left-1/4 w-64 h-64 bg-primary/20 rounded-full blur-3xl animate-float"></div>
    <div class="absolute bottom-1/4 right-1/4 w-80 h-80 bg-secondary/20 rounded-full blur-3xl animate-float" style="animation-delay: 2s;"></div>

    <div class="container mx-auto px-4 z-10 flex flex-col items-center">
        <div class="glass rounded-3xl p-12 max-w-3xl text-center animate-fade-in shadow-2xl">
            <div class="inline-flex items-center justify-center w-20 h-20 rounded-2xl bg-gradient-to-tr from-primary to-secondary mb-8 shadow-lg shadow-primary/30">
                <i class="fa-solid fa-wallet text-4xl text-white"></i>
            </div>
            
            <h1 class="text-5xl md:text-6xl font-bold mb-6 bg-clip-text text-transparent bg-gradient-to-r from-blue-300 to-purple-400">
                Expenzo
            </h1>
            <p class="text-xl text-slate-300 mb-10 leading-relaxed max-w-2xl mx-auto">
                The most elegant way to manage your expenses efficiently, track your spending patterns, and stay on top of your financial health.
            </p>
            
            <div class="flex flex-col sm:flex-row gap-5 justify-center mt-4">
                <a href="<%= request.getContextPath() %>/register" class="btn-gradient text-white px-8 py-4 rounded-full font-semibold text-lg flex items-center justify-center gap-2">
                    <i class="fa-solid fa-user-plus"></i> Get Started Free
                </a>
                <a href="<%= request.getContextPath() %>/login" class="bg-white/5 hover:bg-white/10 border border-white/10 text-white px-8 py-4 rounded-full font-semibold text-lg transition-all flex items-center justify-center gap-2 backdrop-blur hover:-translate-y-1">
                    <i class="fa-solid fa-right-to-bracket"></i> Login to Account
                </a>
            </div>
        </div>
        
        <div class="grid grid-cols-1 md:grid-cols-3 gap-8 mt-16 max-w-5xl animate-fade-in w-full" style="animation-delay: 0.2s;">
            <div class="glass p-8 rounded-2xl hover:-translate-y-2 transition-transform duration-300">
                <i class="fa-solid fa-chart-pie text-3xl text-primary mb-4"></i>
                <h3 class="text-xl font-semibold mb-3">Beautiful Analytics</h3>
                <p class="text-slate-400">Visualize your financial data with stunning glassmorphic dashboards that make budgeting a joy.</p>
            </div>
            <div class="glass p-8 rounded-2xl hover:-translate-y-2 transition-transform duration-300">
                <i class="fa-solid fa-list-check text-3xl text-secondary mb-4"></i>
                <h3 class="text-xl font-semibold mb-3">Smart Organization</h3>
                <p class="text-slate-400">Automatically categorize your transactions and easily find what you're looking for with filters.</p>
            </div>
            <div class="glass p-8 rounded-2xl hover:-translate-y-2 transition-transform duration-300">
                <i class="fa-solid fa-shield-halved text-3xl text-emerald-400 mb-4"></i>
                <h3 class="text-xl font-semibold mb-3">Secure & Private</h3>
                <p class="text-slate-400">Your financial data is protected and kept completely private through secure authentication.</p>
            </div>
        </div>
    </div>
</body>
</html>
