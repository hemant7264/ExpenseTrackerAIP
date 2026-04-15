<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register - Expenzo</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = { theme: { extend: { fontFamily: { sans: ['Outfit', 'sans-serif'] }, colors: { primary: '#3b82f6', secondary: '#8b5cf6' } } } }
    </script>
    <style>
        body { background-color: #0f172a; color: #f8fafc; background-image: radial-gradient(circle at 85% 50%, rgba(59, 130, 246, 0.15), transparent 25%), radial-gradient(circle at 15% 30%, rgba(139, 92, 246, 0.15), transparent 25%); min-height: 100vh; }
        .glass { background: rgba(30, 41, 59, 0.6); backdrop-filter: blur(24px); border: 1px solid rgba(255, 255, 255, 0.08); }
        .glass-input { background: rgba(0, 0, 0, 0.2); border: 1px solid rgba(255, 255, 255, 0.1); color: white; transition: all 0.3s; }
        .glass-input:focus { outline: none; border-color: #3b82f6; box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.3); background: rgba(0, 0, 0, 0.4); }
        .btn-gradient { background: linear-gradient(135deg, #3b82f6, #8b5cf6); transition: all 0.3s; }
        .btn-gradient:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(59, 130, 246, 0.4); }
    </style>
</head>
<body class="flex items-center justify-center p-4">
    <div class="glass w-full max-w-lg rounded-3xl p-10 shadow-2xl relative overflow-hidden my-8">
        
        <div class="absolute -top-20 -left-20 w-40 h-40 bg-secondary/30 rounded-full blur-3xl"></div>
        <div class="absolute -bottom-20 -right-20 w-40 h-40 bg-primary/30 rounded-full blur-3xl"></div>

        <div class="text-center mb-8 relative z-10">
            <h1 class="text-3xl font-bold tracking-tight">Create Account</h1>
            <p class="text-slate-400 mt-2">Join Expenzo to master your personal finances</p>
        </div>

        <% String error = (String) request.getAttribute("error"); %>
        <% if (error != null) { %> <div class="bg-red-500/10 border border-red-500/30 text-red-400 px-4 py-3 rounded-xl mb-6 flex items-center gap-3"><i class="fa-solid fa-circle-exclamation"></i> <%= error %></div> <% } %>

        <form action="<%= request.getContextPath() %>/register" method="POST" class="space-y-5 relative z-10">
            <div>
                <label class="block text-sm font-medium text-slate-300 mb-2" for="username">Username</label>
                <div class="relative">
                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none text-slate-400"><i class="fa-solid fa-user"></i></div>
                    <input type="text" id="username" name="username" required minlength="3" class="glass-input w-full pl-11 pr-4 py-3 rounded-xl">
                </div>
            </div>
            
            <div>
                <label class="block text-sm font-medium text-slate-300 mb-2" for="email">Email Address</label>
                <div class="relative">
                    <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none text-slate-400"><i class="fa-solid fa-envelope"></i></div>
                    <input type="email" id="email" name="email" required class="glass-input w-full pl-11 pr-4 py-3 rounded-xl">
                </div>
            </div>
            
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                <div>
                    <label class="block text-sm font-medium text-slate-300 mb-2" for="password">Password</label>
                    <div class="relative">
                        <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none text-slate-400"><i class="fa-solid fa-lock"></i></div>
                        <input type="password" id="password" name="password" required minlength="6" class="glass-input w-full pl-11 pr-4 py-3 rounded-xl">
                    </div>
                </div>
                <div>
                    <label class="block text-sm font-medium text-slate-300 mb-2" for="confirmPassword">Confirm</label>
                    <div class="relative">
                        <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none text-slate-400"><i class="fa-solid fa-check"></i></div>
                        <input type="password" id="confirmPassword" name="confirmPassword" required minlength="6" class="glass-input w-full pl-11 pr-4 py-3 rounded-xl">
                    </div>
                </div>
            </div>

            <button type="submit" class="btn-gradient w-full py-3.5 mt-4 rounded-xl text-white font-semibold flex justify-center items-center gap-2">
                Register Now <i class="fa-solid fa-paper-plane"></i>
            </button>
        </form>

        <p class="text-center mt-8 text-slate-400 relative z-10">
            Already have an account? <a href="<%= request.getContextPath() %>/login" class="text-secondary hover:text-purple-400 font-medium transition-colors">Sign in here</a>
        </p>
    </div>
</body>
</html>
