<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login - Expenzo</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = { theme: { extend: { fontFamily: { sans: ['Outfit', 'sans-serif'] }, colors: { primary: '#3b82f6', secondary: '#8b5cf6' } } } }
    </script>
    <style>
        body { background-color: #0f172a; color: #f8fafc; background-image: radial-gradient(circle at 15% 50%, rgba(59, 130, 246, 0.15), transparent 25%), radial-gradient(circle at 85% 30%, rgba(139, 92, 246, 0.15), transparent 25%); min-height: 100vh; }
        .glass { background: rgba(30, 41, 59, 0.6); backdrop-filter: blur(24px); border: 1px solid rgba(255, 255, 255, 0.08); }
        .glass-input { background: rgba(0, 0, 0, 0.2); border: 1px solid rgba(255, 255, 255, 0.1); color: white; transition: all 0.3s; }
        .glass-input:focus { outline: none; border-color: #3b82f6; box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.3); background: rgba(0, 0, 0, 0.4); }
        .btn-gradient { background: linear-gradient(135deg, #3b82f6, #8b5cf6); transition: all 0.3s; }
        .btn-gradient:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(59, 130, 246, 0.4); }
    </style>
</head>
<body class="flex items-center justify-center p-4">
    <div class="glass w-full max-w-md rounded-3xl p-10 shadow-2xl relative overflow-hidden">
        
        <!-- Decorative Glow -->
        <div class="absolute -top-20 -right-20 w-40 h-40 bg-primary/30 rounded-full blur-3xl"></div>
        <div class="absolute -bottom-20 -left-20 w-40 h-40 bg-secondary/30 rounded-full blur-3xl"></div>

        <div class="text-center mb-10 relative z-10">
            <div class="inline-flex items-center justify-center w-16 h-16 rounded-xl bg-gradient-to-tr from-primary to-secondary mb-4 shadow-lg shadow-primary/30">
                <i class="fa-solid fa-wallet text-2xl text-white"></i>
            </div>
            <h1 class="text-3xl font-bold tracking-tight">Welcome Back</h1>
            <p class="text-slate-400 mt-2">Enter your credentials to access your account</p>
        </div>

        <% String error = (String) request.getAttribute("error"); String success = (String) request.getAttribute("success"); %>
        <% if (error != null) { %> <div class="bg-red-500/10 border border-red-500/30 text-red-400 px-4 py-3 rounded-xl mb-6 flex items-center gap-3"><i class="fa-solid fa-circle-exclamation"></i> <%= error %></div> <% } %>
        <% if (success != null) { %> <div class="bg-emerald-500/10 border border-emerald-500/30 text-emerald-400 px-4 py-3 rounded-xl mb-6 flex items-center gap-3"><i class="fa-solid fa-circle-check"></i> <%= success %></div> <% } %>

        <form action="<%= request.getContextPath() %>/login" method="POST" class="space-y-6 relative z-10">
            <div>
                <label class="block text-sm font-medium text-slate-300 mb-2" for="username">Username</label>
                <div class="relative">
                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none text-slate-400">
                        <i class="fa-solid fa-user"></i>
                    </div>
                    <input type="text" id="username" name="username" required class="glass-input w-full pl-11 pr-4 py-3 rounded-xl">
                </div>
            </div>
            
            <div>
                <label class="block text-sm font-medium text-slate-300 mb-2" for="password">Password</label>
                <div class="relative">
                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none text-slate-400">
                        <i class="fa-solid fa-lock"></i>
                    </div>
                    <input type="password" id="password" name="password" required class="glass-input w-full pl-11 pr-4 py-3 rounded-xl">
                </div>
            </div>

            <button type="submit" class="btn-gradient w-full py-3.5 rounded-xl text-white font-semibold flex justify-center items-center gap-2">
                Sign In <i class="fa-solid fa-arrow-right"></i>
            </button>
        </form>

        <p class="text-center mt-8 text-slate-400 relative z-10">
            Don't have an account? <a href="<%= request.getContextPath() %>/register" class="text-primary hover:text-blue-400 font-medium transition-colors">Create one now</a>
        </p>
    </div>
</body>
</html>
