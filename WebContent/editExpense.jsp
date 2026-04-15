<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.tracker.model.Category" %>
<%@ page import="com.tracker.model.Expense" %>
<%@ page import="java.text.SimpleDateFormat" %>
<% 
    if (session.getAttribute("userId") == null) { response.sendRedirect(request.getContextPath() + "/login"); return; }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Expense - Expenzo</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css?v=<%= System.currentTimeMillis() %>">
    <style>
        .form-group label { display: block; font-weight: 500; margin-bottom: 8px; color: var(--text-muted); }
        .form-input { width: 100%; padding: 14px 18px; background: rgba(0, 0, 0, 0.2); border: 1px solid var(--glass-border); border-radius: 12px; color: white; font-family: inherit; transition: all 0.3s ease; }
        .form-input:focus { outline: none; border-color: var(--secondary); box-shadow: 0 0 0 2px rgba(139, 92, 246, 0.3); background: rgba(0, 0, 0, 0.4); }
        .form-btn { background: linear-gradient(135deg, var(--secondary), #d946ef); border: none; border-radius: 12px; color: white; padding: 14px 24px; font-weight: 600; cursor: pointer; transition: transform 0.2s, box-shadow 0.2s; display: inline-flex; align-items: center; justify-content: center; gap: 8px; }
        .form-btn:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(139, 92, 246, 0.4); }
    </style>
</head>
<body>
    <aside class="sidebar">
        <div class="brand"><i class="fa-solid fa-wallet"></i><span>Expenzo</span></div>
        <nav class="nav-links">
            <a href="<%= request.getContextPath() %>/dashboard" class="nav-link"><i class="fa-solid fa-chart-pie"></i> Dashboard</a>
            <a href="<%= request.getContextPath() %>/expense?action=view" class="nav-link"><i class="fa-solid fa-list-ul"></i> All Expenses</a>
            <a href="<%= request.getContextPath() %>/expense?action=add" class="nav-link add-btn"><i class="fa-solid fa-plus"></i> New Expense</a>
            <a href="<%= request.getContextPath() %>/logout" class="nav-link logout"><i class="fa-solid fa-arrow-right-from-bracket"></i> Logout</a>
        </nav>
    </aside>

    <main class="main-content">
        <header class="header" style="margin-bottom: 20px;">
            <div class="welcome-text">
                <h1>Edit Transaction ✍️</h1>
                <p>Made a mistake? No problem.</p>
            </div>
        </header>

        <section class="table-section" style="max-width: 600px;">
            <% String error = (String) request.getAttribute("error"); %>
            <% if (error != null) { %> <div class="bg-red-500/10 border border-red-500/30 text-red-400 px-4 py-3 rounded-xl mb-6"><i class="fa-solid fa-circle-exclamation"></i> <%= error %></div> <% } %>

            <% Expense expense = (Expense) request.getAttribute("expense");
               if (expense != null) {
                   SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                   String dateStr = sdf.format(expense.getExpenseDate());
            %>
            <form action="<%= request.getContextPath() %>/expense" method="POST">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="expenseId" value="<%= expense.getExpenseId() %>">
                
                <div class="form-group" style="margin-bottom: 20px;">
                    <label for="categoryId">Category</label>
                    <select id="categoryId" name="categoryId" required class="form-input" style="appearance: none;">
                        <% List<Category> categories = (List<Category>) request.getAttribute("categories");
                           if (categories != null) { for (Category category : categories) { %>
                            <option value="<%= category.getCategoryId() %>" style="color: black;" <%= category.getCategoryId() == expense.getCategoryId() ? "selected" : "" %>><%= category.getCategoryName() %></option>
                        <% } } %>
                    </select>
                </div>
                
                <div class="form-group" style="margin-bottom: 20px;">
                    <label for="amount">Amount ($)</label>
                    <input type="number" id="amount" name="amount" step="0.01" min="0" required class="form-input" value="<%= expense.getAmount() %>">
                </div>
                
                <div class="form-group" style="margin-bottom: 20px;">
                    <label for="expenseDate">Date</label>
                    <input type="date" id="expenseDate" name="expenseDate" required class="form-input" style="color-scheme: dark;" value="<%= dateStr %>">
                </div>

                <div class="form-group" style="margin-bottom: 30px;">
                    <label for="description">Note / Description</label>
                    <textarea id="description" name="description" rows="3" class="form-input"><%= expense.getDescription() %></textarea>
                </div>
                
                <div style="display:flex; justify-content:space-between; align-items:center;">
                    <button type="submit" class="form-btn"><i class="fa-solid fa-floppy-disk"></i> Save Changes</button>
                    <a href="<%= request.getContextPath() %>/expense?action=view" style="color:var(--text-muted); text-decoration:none; margin-left:20px; font-weight:500;">Cancel</a>
                </div>
            </form>
            <% } else { %>
                <div style="text-align: center; padding: 40px; color: var(--text-muted);">
                    <i class="fa-solid fa-circle-question" style="font-size: 40px; margin-bottom: 15px;"></i>
                    <p>Transaction not found.</p>
                </div>
            <% } %>
        </section>
    </main>
</body>
</html>
