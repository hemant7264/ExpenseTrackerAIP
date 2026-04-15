<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.tracker.model.Expense" %>
<% 
    if (session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return; // Important: return to prevent further rendering
    }
    String username = (String) session.getAttribute("username");
    String initial = username != null && !username.isEmpty() ? username.substring(0, 1).toUpperCase() : "U";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Expense Tracker</title>
    <!-- Modern Fonts & Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- CSS with Cache Buster -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css?v=<%= System.currentTimeMillis() %>">
</head>
<body>

    <!-- Sidebar Navigation -->
    <aside class="sidebar">
        <div class="brand">
            <i class="fa-solid fa-wallet"></i>
            <span>Expenzo</span>
        </div>
        
        <nav class="nav-links">
            <a href="<%= request.getContextPath() %>/dashboard" class="nav-link active">
                <i class="fa-solid fa-chart-pie"></i> Dashboard
            </a>
            <a href="<%= request.getContextPath() %>/expense?action=view" class="nav-link">
                <i class="fa-solid fa-list-ul"></i> All Expenses
            </a>
            <a href="<%= request.getContextPath() %>/expense?action=add" class="nav-link add-btn">
                <i class="fa-solid fa-plus"></i> New Expense
            </a>
            
            <a href="<%= request.getContextPath() %>/logout" class="nav-link logout">
                <i class="fa-solid fa-arrow-right-from-bracket"></i> Logout
            </a>
        </nav>
    </aside>

    <!-- Main Content Area -->
    <main class="main-content">
        
        <header class="header">
            <div class="welcome-text">
                <h1>Welcome back, <%= username %>! 👋</h1>
                <p>Here's a summary of your financial activity.</p>
            </div>
            <div class="user-profile">
                <div class="avatar"><%= initial %></div>
                <span><%= username %></span>
            </div>
        </header>

        <div class="stats-grid">
            <div class="stat-card total">
                <div class="stat-icon"><i class="fa-solid fa-dollar-sign"></i></div>
                <div class="stat-info">
                    <h3>Total Expenses</h3>
                    <h2>$<%= String.format("%.2f", request.getAttribute("totalExpenses")) %></h2>
                </div>
            </div>
            <div class="stat-card count">
                <div class="stat-icon"><i class="fa-solid fa-receipt"></i></div>
                <div class="stat-info">
                    <h3>Transactions</h3>
                    <h2><%= request.getAttribute("expenseCount") %></h2>
                </div>
            </div>
        </div>
        
        <!-- Interactive Analytics Charts Feature -->
        <section class="grid grid-cols-1 lg:grid-cols-2 gap-6 lg:gap-10 mb-10">
            <div class="table-section" style="height: 360px; display: flex; flex-direction: column;">
                <div style="display:flex; align-items:center; margin-bottom:10px;">
                    <i class="fa-solid fa-chart-pie" style="color:var(--primary); margin-right:10px; font-size: 20px;"></i>
                    <h3 style="font-size: 18px; font-weight: 600;">Spending Allocation</h3>
                </div>
                <div style="flex:1; position: relative;">
                    <canvas id="categoryChart"></canvas>
                </div>
            </div>
            <div class="table-section" style="height: 360px; display: flex; flex-direction: column;">
                <div style="display:flex; align-items:center; margin-bottom:10px;">
                    <i class="fa-solid fa-chart-line" style="color:var(--secondary); margin-right:10px; font-size: 20px;"></i>
                    <h3 style="font-size: 18px; font-weight: 600;">Expense Trends</h3>
                </div>
                <div style="flex:1; position: relative;">
                    <canvas id="trendChart"></canvas>
                </div>
            </div>
        </section>

        <section class="table-section">
            <div class="table-header">
                <h2>Recent Activity</h2>
                <a href="<%= request.getContextPath() %>/expense?action=view" style="color:var(--primary); text-decoration:none;">View All</a>
            </div>

            <%
                List<Expense> expenses = (List<Expense>) request.getAttribute("expenses");
                if (expenses != null && !expenses.isEmpty()) {
                    int count = Math.min(5, expenses.size());
            %>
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
                        <% for (int i = 0; i < count; i++) { Expense expense = expenses.get(i); %>
                            <tr>
                                <td><i class="fa-regular fa-calendar" style="color:var(--text-muted); margin-right:8px;"></i> <%= expense.getExpenseDate() %></td>
                                <td><span class="badge"><%= expense.getCategoryName() %></span></td>
                                <td style="color: var(--text-muted);"><%= expense.getDescription() %></td>
                                <td class="amount-text">$<%= String.format("%.2f", expense.getAmount()) %></td>
                                <td>
                                    <a href="<%= request.getContextPath() %>/expense?action=edit&expenseId=<%= expense.getExpenseId() %>" class="action-btn"><i class="fa-solid fa-pen"></i></a>
                                    <a href="<%= request.getContextPath() %>/expense?action=delete&expenseId=<%= expense.getExpenseId() %>" class="action-btn delete" onclick="return confirm('Delete this expense?');"><i class="fa-solid fa-trash"></i></a>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } else { %>
                <div class="empty-state">
                    <i class="fa-solid fa-box-open"></i>
                    <h3>No expenses found</h3>
                    <p>You haven't recorded any expenses yet.</p>
                </div>
            <% } %>
        </section>

    </main>

    <!-- Chart.js Setup for Advanced Analytics Feature -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script>
        // Use Java backend variables to build javascript datasets instantly
        const catData = {};
        const trendData = {};
        <% 
           List<Expense> chartExpenses = (List<Expense>) request.getAttribute("expenses");
           if (chartExpenses != null) {
               for (Expense e : chartExpenses) { 
        %>
            catData['<%= e.getCategoryName() %>'] = (catData['<%= e.getCategoryName() %>'] || 0) + <%= e.getAmount() %>;
            trendData['<%= e.getExpenseDate() %>'] = (trendData['<%= e.getExpenseDate() %>'] || 0) + <%= e.getAmount() %>;
        <%     } 
           } 
        %>

        // Configure Global Chart.js aesthetic to match Tailwind dark theme
        Chart.defaults.color = '#94a3b8';
        Chart.defaults.borderColor = 'rgba(255,255,255,0.05)';
        Chart.defaults.font.family = "'Outfit', sans-serif";

        // 1. Doughnut Chart (Categories)
        const ctxCat = document.getElementById('categoryChart').getContext('2d');
        if(Object.keys(catData).length > 0) {
            new Chart(ctxCat, {
                type: 'doughnut',
                data: {
                    labels: Object.keys(catData),
                    datasets: [{
                        data: Object.values(catData),
                        backgroundColor: ['#3b82f6', '#8b5cf6', '#10b981', '#f59e0b', '#ec4899', '#06b6d4'],
                        borderWidth: 2,
                        borderColor: '#1e293b',
                        hoverOffset: 5
                    }]
                },
                options: { 
                    responsive: true, 
                    maintainAspectRatio: false, 
                    plugins: { 
                        legend: { position: 'right', labels: { boxWidth: 12, usePointStyle: true, padding: 20 } } 
                    }, 
                    cutout: '75%' 
                }
            });
        }

        // 2. Line/Bar Chart (Trends)
        const ctxTrend = document.getElementById('trendChart').getContext('2d');
        
        let gradient = ctxTrend.createLinearGradient(0, 0, 0, 400);
        gradient.addColorStop(0, 'rgba(59, 130, 246, 0.8)');   // primary
        gradient.addColorStop(1, 'rgba(139, 92, 246, 0.8)'); // secondary

        if(Object.keys(trendData).length > 0) {
            // Sort dates
            const sortedDates = Object.keys(trendData).sort();
            const sortedAmounts = sortedDates.map(date => trendData[date]);
            
            new Chart(ctxTrend, {
                type: 'bar',
                data: {
                    labels: sortedDates,
                    datasets: [{
                        label: 'Prepared Amount ($)',
                        data: sortedAmounts,
                        backgroundColor: gradient,
                        borderRadius: 6,
                        maxBarThickness: 45 // Prevents huge bars when data is sparse
                    }]
                },
                options: { 
                    responsive: true, 
                    maintainAspectRatio: false, 
                    plugins: { legend: { display: false }, tooltip: { padding: 12, cornerRadius: 8, titleFont: {size:14}, bodyFont: {size:15, weight:'bold'} } },
                    scales: {
                        y: { beginAtZero: true, grid: { color: 'rgba(255,255,255,0.03)' } },
                        x: { grid: { display: false } }
                    }
                }
            });
        }
    </script>
</body>
</html>
