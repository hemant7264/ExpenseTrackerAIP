<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.tracker.model.Category" %>
<% 
    if (session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return; 
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Expense - Expenzo</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css?v=<%= System.currentTimeMillis() %>">
    <style>
        .form-group label { display: block; font-weight: 500; margin-bottom: 8px; color: var(--text-muted); }
        .form-input { width: 100%; padding: 14px 18px; background: rgba(0, 0, 0, 0.2); border: 1px solid var(--glass-border); border-radius: 12px; color: white; font-family: inherit; transition: all 0.3s ease; }
        .form-input:focus { outline: none; border-color: var(--primary); box-shadow: 0 0 0 2px rgba(59, 130, 246, 0.3); background: rgba(0, 0, 0, 0.4); }
        .form-btn { background: linear-gradient(135deg, var(--primary), var(--secondary)); border: none; border-radius: 12px; color: white; padding: 14px 24px; font-weight: 600; cursor: pointer; transition: transform 0.2s, box-shadow 0.2s; display: inline-flex; align-items: center; justify-content: center; gap: 8px; }
        .form-btn:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(59, 130, 246, 0.4); }
    </style>
</head>
<body>
    <aside class="sidebar">
        <div class="brand"><i class="fa-solid fa-wallet"></i><span>Expenzo</span></div>
        <nav class="nav-links">
            <a href="<%= request.getContextPath() %>/dashboard" class="nav-link"><i class="fa-solid fa-chart-pie"></i> Dashboard</a>
            <a href="<%= request.getContextPath() %>/expense?action=view" class="nav-link"><i class="fa-solid fa-list-ul"></i> All Expenses</a>
            <a href="<%= request.getContextPath() %>/expense?action=add" class="nav-link active add-btn"><i class="fa-solid fa-plus"></i> New Expense</a>
            <a href="<%= request.getContextPath() %>/logout" class="nav-link logout"><i class="fa-solid fa-arrow-right-from-bracket"></i> Logout</a>
        </nav>
    </aside>

    <main class="main-content">
        <header class="header" style="margin-bottom: 20px;">
            <div class="welcome-text">
                <h1>Record New Expense 📝</h1>
                <p>Keep track of every penny.</p>
            </div>
        </header>

        <section class="table-section" style="max-width: 600px;">
            <% String error = (String) request.getAttribute("error"); %>
            <% if (error != null) { %> <div class="bg-red-500/10 border border-red-500/30 text-red-400 px-4 py-3 rounded-xl mb-6"><i class="fa-solid fa-circle-exclamation"></i> <%= error %></div> <% } %>

            <form action="<%= request.getContextPath() %>/expense" method="POST">
                <input type="hidden" name="action" value="add">
                
                <div class="form-group" style="margin-bottom: 20px;">
                    <label for="categoryId">Category</label>
                    <select id="categoryId" name="categoryId" required class="form-input" style="appearance: none;">
                        <option value="" disabled selected>-- Select an aesthetic category --</option>
                        <% List<Category> categories = (List<Category>) request.getAttribute("categories");
                           if (categories != null) { for (Category category : categories) { %>
                            <option value="<%= category.getCategoryId() %>" style="color: black;"><%= category.getCategoryName() %></option>
                        <% } } %>
                    </select>
                </div>
                
                <div class="form-group" style="margin-bottom: 20px;">
                    <label for="amount">Amount ($)</label>
                    <input type="number" id="amount" name="amount" step="0.01" min="0" required class="form-input" placeholder="0.00">
                </div>
                
                <div class="form-group" style="margin-bottom: 20px;">
                    <label for="expenseDate">Date</label>
                    <input type="date" id="expenseDate" name="expenseDate" required class="form-input" style="color-scheme: dark;">
                </div>

                <div class="form-group" style="margin-bottom: 30px;">
                    <label for="description">Note / Description</label>
                    <textarea id="description" name="description" rows="3" class="form-input" placeholder="What was this for?"></textarea>
                </div>
                
                <div style="display:flex; justify-content:space-between; align-items:center;">
                    <button type="submit" class="form-btn w-full"><i class="fa-solid fa-check"></i> Save Expense</button>
                    <a href="<%= request.getContextPath() %>/dashboard" style="color:var(--text-muted); text-decoration:none; margin-left:20px; font-weight:500;">Cancel</a>
                </div>
            </form>
        </section>
    </main>
</body>
</html>
