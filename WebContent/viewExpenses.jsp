<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.tracker.model.Expense" %>
<% 
    if (session.getAttribute("userId") == null) { response.sendRedirect(request.getContextPath() + "/login"); return; }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>All Expenses - Expenzo</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css?v=<%= System.currentTimeMillis() %>">
</head>
<body>
    <aside class="sidebar">
        <div class="brand"><i class="fa-solid fa-wallet"></i><span>Expenzo</span></div>
        <nav class="nav-links">
            <a href="<%= request.getContextPath() %>/dashboard" class="nav-link"><i class="fa-solid fa-chart-pie"></i> Dashboard</a>
            <a href="<%= request.getContextPath() %>/expense?action=view" class="nav-link active"><i class="fa-solid fa-list-ul"></i> All Expenses</a>
            <a href="<%= request.getContextPath() %>/expense?action=add" class="nav-link add-btn"><i class="fa-solid fa-plus"></i> New Expense</a>
            <a href="<%= request.getContextPath() %>/logout" class="nav-link logout"><i class="fa-solid fa-arrow-right-from-bracket"></i> Logout</a>
        </nav>
    </aside>

    <main class="main-content">
        <header class="header" style="margin-bottom: 30px;">
            <div class="welcome-text">
                <h1>Transaction Ledger 📚</h1>
                <p>View, edit, or remove your past transactions.</p>
            </div>
        </header>

        <% String success = request.getParameter("success"); String error = request.getParameter("error"); %>
        <% if (success != null) { %> <div class="bg-emerald-500/10 border border-emerald-500/30 text-emerald-400 px-4 py-3 rounded-xl mb-6 flex items-center gap-3"><i class="fa-solid fa-circle-check"></i> <%= success %></div> <% } %>
        <% if (error != null) { %> <div class="bg-red-500/10 border border-red-500/30 text-red-400 px-4 py-3 rounded-xl mb-6 flex items-center gap-3"><i class="fa-solid fa-circle-exclamation"></i> <%= error %></div> <% } %>

        <section class="table-section">
            <% List<Expense> expenses = (List<Expense>) request.getAttribute("expenses");
               if (expenses != null && !expenses.isEmpty()) { %>
                <table class="table">
                    <thead>
                        <tr>
                            <th>Date</th>
                            <th>Category</th>
                            <th>Description</th>
                            <th>Amount</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% double totalAmount = 0; for (Expense expense : expenses) { totalAmount += expense.getAmount(); %>
                            <tr>
                                <td><i class="fa-regular fa-calendar" style="color:var(--text-muted); margin-right:8px;"></i> <%= expense.getExpenseDate() %></td>
                                <td><span class="badge"><%= expense.getCategoryName() %></span></td>
                                <td style="color: var(--text-muted);"><%= expense.getDescription() %></td>
                                <td class="amount-text">$<%= String.format("%.2f", expense.getAmount()) %></td>
                                <td>
                                    <a href="<%= request.getContextPath() %>/expense?action=edit&expenseId=<%= expense.getExpenseId() %>" class="action-btn"><i class="fa-solid fa-pen"></i></a>
                                    <a href="<%= request.getContextPath() %>/expense?action=delete&expenseId=<%= expense.getExpenseId() %>" class="action-btn delete" onclick="return confirm('Are you sure you want to permanently delete this expense?');"><i class="fa-solid fa-trash"></i></a>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                    <tfoot style="border-top: 2px solid var(--glass-border);">
                        <tr>
                            <td colspan="3" style="text-align: right; font-weight: 500; color: var(--text-muted);">Total Expenditure:</td>
                            <td class="amount-text" style="color: var(--primary); font-size: 18px;">$<%= String.format("%.2f", totalAmount) %></td>
                            <td></td>
                        </tr>
                    </tfoot>
                </table>
            <% } else { %>
                <div class="empty-state">
                    <i class="fa-solid fa-box-open"></i>
                    <h3>No expenses found</h3>
                    <p>It's quiet in here. Start tracking your spending by adding a new expense.</p>
                    <a href="<%= request.getContextPath() %>/expense?action=add" style="display:inline-block; margin-top:20px; padding:10px 20px; background:var(--primary); color:white; border-radius:12px; text-decoration:none;">Record First Expense</a>
                </div>
            <% } %>
        </section>
    </main>
</body>
</html>
