<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ProgrammeManagerPage.aspx.cs" Inherits="PoeP2_4._0.ProgrammeManagerPage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manager Dashboard</title>
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            background: linear-gradient(135deg, #ff6b6b 0%, #ee5a52 100%);
            min-height: 100vh;
            padding: 20px;
            display: flex;
            justify-content: center;
            align-items: flex-start;
        }

        /* Main Dashboard Container */
        .dashboard-container {
            width: 100%;
            max-width: 1200px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 25px 50px rgba(220, 53, 69, 0.15);
            overflow: hidden;
        }

        /* Header Section */
        .dashboard-header {
            background: linear-gradient(135deg, #dc3545 0%, #c82333 100%);
            color: white;
            padding: 50px 40px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .dashboard-header::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 100%;
            height: 100%;
            background: linear-gradient(45deg, transparent, rgba(255,255,255,0.1), transparent);
            transform: rotate(-45deg);
        }

        .header-content {
            position: relative;
            z-index: 2;
        }

        .dashboard-header h1 {
            font-size: 2.8em;
            font-weight: 300;
            margin-bottom: 12px;
            letter-spacing: -0.5px;
            text-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .dashboard-header p {
            font-size: 1.2em;
            opacity: 0.95;
            font-weight: 300;
            max-width: 600px;
            margin: 0 auto;
            line-height: 1.6;
        }

        .user-info {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 20px;
            margin-top: 30px;
            padding: 20px;
            background: rgba(255, 255, 255, 0.15);
            border-radius: 12px;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .user-avatar {
            width: 60px;
            height: 60px;
            background: rgba(255, 255, 255, 0.25);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8em;
            border: 2px solid rgba(255, 255, 255, 0.3);
        }

        .user-details {
            text-align: left;
        }

        .user-details strong {
            display: block;
            font-size: 1.3em;
            margin-bottom: 4px;
        }

        .user-role {
            opacity: 0.9;
            font-size: 0.95em;
        }

        .logout-btn {
            background: rgba(255, 255, 255, 0.25);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.3);
            padding: 10px 20px;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s;
            font-family: inherit;
            font-weight: 500;
            margin-left: auto;
        }

        .logout-btn:hover {
            background: rgba(255, 255, 255, 0.35);
            transform: translateY(-2px);
        }

        /* Dashboard Body */
        .dashboard-body {
            padding: 50px 40px;
        }

        /* Summary Section */
        .summary-section {
            text-align: center;
            margin-bottom: 50px;
            padding: 35px;
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 16px;
            border-left: 6px solid #dc3545;
            box-shadow: 0 8px 25px rgba(220, 53, 69, 0.08);
        }

        .summary-section p {
            font-size: 1.3em;
            color: #495057;
            line-height: 1.7;
            margin: 0;
            font-weight: 400;
        }

        /* Stats Overview */
        .stats-overview {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
            margin-bottom: 50px;
        }

        .stat-card {
            background: white;
            padding: 30px 25px;
            border-radius: 16px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
            text-align: center;
            border-top: 5px solid;
            transition: all 0.4s ease;
            position: relative;
            overflow: hidden;
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, #dc3545, #ff6b6b);
            transform: scaleX(0);
            transition: transform 0.4s ease;
        }

        .stat-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 35px rgba(220, 53, 69, 0.15);
        }

        .stat-card:hover::before {
            transform: scaleX(1);
        }

        .stat-card.pending {
            border-top-color: #dc3545;
        }

        .stat-card.approved {
            border-top-color: #28a745;
        }

        .stat-card.rejected {
            border-top-color: #6c757d;
        }

        .stat-card.amount {
            border-top-color: #ffc107;
        }

        .stat-icon {
            font-size: 3em;
            margin-bottom: 20px;
            display: block;
        }

        .stat-card h3 {
            color: #343a40;
            margin-bottom: 15px;
            font-size: 1.1em;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .stat-number {
            font-size: 3.2em;
            font-weight: 800;
            color: #dc3545;
            display: block;
            margin: 15px 0;
            text-shadow: 0 2px 4px rgba(220, 53, 69, 0.1);
        }

        .stat-card.amount .stat-number {
            color: #ffc107;
        }

        .stat-card.approved .stat-number {
            color: #28a745;
        }

        .stat-label {
            color: #6c757d;
            font-size: 0.9em;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-weight: 600;
        }

        /* Main Action Widget */
        .action-widget {
            background: linear-gradient(135deg, #ff6b6b 0%, #dc3545 100%);
            padding: 50px 40px;
            border-radius: 20px;
            text-align: center;
            margin-bottom: 40px;
            color: white;
            position: relative;
            overflow: hidden;
            box-shadow: 0 15px 35px rgba(220, 53, 69, 0.25);
        }

        .action-widget::before {
            content: '';
            position: absolute;
            top: -100%;
            left: -100%;
            width: 300%;
            height: 300%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
            animation: float 6s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translate(0, 0) rotate(0deg); }
            50% { transform: translate(-10px, -10px) rotate(180deg); }
        }

        .action-widget h3 {
            font-size: 2.2em;
            margin-bottom: 20px;
            font-weight: 300;
            position: relative;
            z-index: 2;
        }

        .pending-count {
            font-size: 5em;
            font-weight: 800;
            display: block;
            margin: 25px 0;
            text-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            position: relative;
            z-index: 2;
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.05); }
        }

        /* Action Button */
        .btn-action {
            display: inline-block;
            padding: 18px 45px;
            background: rgba(255, 255, 255, 0.2);
            color: white;
            text-decoration: none;
            border-radius: 12px;
            font-size: 1.3em;
            font-weight: 700;
            transition: all 0.4s ease;
            border: 2px solid rgba(255, 255, 255, 0.3);
            position: relative;
            z-index: 2;
            backdrop-filter: blur(10px);
            letter-spacing: 0.5px;
        }

        .btn-action:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: translateY(-4px);
            box-shadow: 0 12px 30px rgba(0, 0, 0, 0.25);
            text-decoration: none;
            color: white;
        }

        /* Quick Actions */
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 25px;
            margin-top: 50px;
        }

        .quick-action-card {
            background: white;
            padding: 35px 30px;
            border-radius: 16px;
            text-align: center;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
            transition: all 0.4s ease;
            border: 1px solid #f1f3f4;
            position: relative;
            overflow: hidden;
        }

        .quick-action-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, #dc3545, #ff6b6b);
        }

        .quick-action-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 15px 35px rgba(220, 53, 69, 0.15);
        }

        .quick-action-icon {
            font-size: 3.5em;
            margin-bottom: 20px;
            display: block;
            color: #dc3545;
        }

        .quick-action-card h4 {
            color: #343a40;
            margin-bottom: 15px;
            font-weight: 700;
            font-size: 1.3em;
        }

        .quick-action-card p {
            color: #6c757d;
            font-size: 1em;
            margin-bottom: 25px;
            line-height: 1.6;
        }

        .btn-secondary {
            display: inline-block;
            padding: 12px 28px;
            background: #dc3545;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-size: 1em;
            font-weight: 600;
            transition: all 0.3s ease;
            border: 2px solid #dc3545;
        }

        .btn-secondary:hover {
            background: transparent;
            color: #dc3545;
            text-decoration: none;
            transform: translateY(-2px);
        }

        /* Footer */
        .dashboard-footer {
            background: #f8f9fa;
            padding: 30px 40px;
            text-align: center;
            color: #6c757d;
            border-top: 1px solid #e9ecef;
        }

        .dashboard-footer a {
            color: #dc3545;
            text-decoration: none;
            font-weight: 600;
        }

        .dashboard-footer a:hover {
            text-decoration: underline;
        }

        /* Responsive Design */
        @media (max-width: 1024px) {
            .stats-overview {
                grid-template-columns: repeat(2, 1fr);
            }
            
            .quick-actions {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 768px) {
            body {
                padding: 10px;
            }

            .dashboard-container {
                border-radius: 16px;
            }

            .dashboard-header {
                padding: 40px 25px;
            }

            .dashboard-header h1 {
                font-size: 2.3em;
            }

            .user-info {
                flex-direction: column;
                text-align: center;
                gap: 15px;
            }

            .logout-btn {
                margin-left: 0;
            }

            .dashboard-body {
                padding: 40px 25px;
            }

            .stats-overview {
                grid-template-columns: 1fr;
                gap: 20px;
            }

            .action-widget {
                padding: 40px 25px;
            }

            .pending-count {
                font-size: 4em;
            }

            .quick-actions {
                grid-template-columns: 1fr;
            }

            .btn-action {
                padding: 16px 35px;
                font-size: 1.2em;
            }
        }

        @media (max-width: 480px) {
            .dashboard-header h1 {
                font-size: 2em;
            }

            .pending-count {
                font-size: 3.5em;
            }

            .stat-number {
                font-size: 2.8em;
            }

            .btn-action {
                padding: 14px 30px;
                font-size: 1.1em;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="dashboard-container">
            <!-- Header Section -->
            <div class="dashboard-header">
                <div class="header-content">
                    <h1>Academic Manager Dashboard</h1>
                    <p>Welcome to your final approval hub. Claims verified by Coordinators require your authorization before they can be settled.</p>
                    
                    <div class="user-info">
                        <div class="user-avatar">👔</div>
                        <div class="user-details">
                            <strong>Academic Manager</strong>
                            <span class="user-role">Final Approval Authority</span>
                        </div>
                        <button type="button" class="logout-btn" onclick="handleLogout()">Log Out</button>
                    </div>
                </div>
            </div>

            <!-- Dashboard Body -->
            <div class="dashboard-body">
                <!-- Summary Section -->
                <div class="summary-section">
                    <p>You have the final authority to approve or reject claims. Ensure thorough review before authorization to maintain financial integrity and compliance.</p>
                </div>

                <!-- Stats Overview -->
                <div class="stats-overview">
                    <div class="stat-card pending">
                        <span class="stat-icon">⏳</span>
                        <h3>Pending Approval</h3>
                        <span class="stat-number">
                            <asp:Label ID="lblPendingCount" runat="server" Text="8" />
                        </span>
                        <div class="stat-label">Awaiting Final Decision</div>
                    </div>

                    <div class="stat-card approved">
                        <span class="stat-icon">✅</span>
                        <h3>Approved This Month</h3>
                        <span class="stat-number">42</span>
                        <div class="stat-label">Claims Authorized</div>
                    </div>

                    <div class="stat-card rejected">
                        <span class="stat-icon">❌</span>
                        <h3>Rejected This Month</h3>
                        <span class="stat-number">5</span>
                        <div class="stat-label">Requires Revision</div>
                    </div>

                    <div class="stat-card amount">
                        <span class="stat-icon">💰</span>
                        <h3>Total Amount</h3>
                        <span class="stat-number">£12,450</span>
                        <div class="stat-label">Monthly Processing</div>
                    </div>
                </div>

                <!-- Main Action Widget -->
                <div class="action-widget">
                    <h3>Claims Awaiting Final Authorization</h3>
                    <asp:Label ID="lblUrgentCount" runat="server" Text="3" CssClass="pending-count" />
                    <p style="margin-bottom: 30px; opacity: 0.95; font-size: 1.2em; font-weight: 300;">Urgent claims requiring immediate attention</p>
                    
                    <asp:HyperLink ID="hlApproveClaims" runat="server" NavigateUrl="ApprovalPageManager.aspx" CssClass="btn-action">
                        Start Final Approval &raquo;
                    </asp:HyperLink>
                </div>

                <!-- Quick Actions -->
                <div class="quick-actions">
                    <div class="quick-action-card">
                        <span class="quick-action-icon">📊</span>
                        <h4>Financial Reports</h4>
                        <p>Access comprehensive financial reports, budget analysis, and expenditure tracking for better decision making.</p>
                        <a href="#" class="btn-secondary">View Reports</a>
                    </div>

                    <div class="quick-action-card">
                        <span class="quick-action-icon">📋</span>
                        <h4>Approval Guidelines</h4>
                        <p>Review the latest approval policies, compliance requirements, and authorization procedures.</p>
                        <a href="#" class="btn-secondary">View Guidelines</a>
                    </div>

                    <div class="quick-action-card">
                        <span class="quick-action-icon">👥</span>
                        <h4>Team Management</h4>
                        <p>Manage coordinator access, review team performance, and oversee departmental claim workflows.</p>
                        <a href="#" class="btn-secondary">Manage Team</a>
                    </div>
                </div>
            </div>

            <!-- Footer -->
            <div class="dashboard-footer">
                <p>Claim Management System &copy; 2023 | <a href="Contact.aspx">Contact Support</a> | <a href="AuditLog.aspx">View Audit Log</a></p>
            </div>
        </div>
    </form>

    <script>
        function handleLogout() {
            if (confirm('Are you sure you want to log out?')) {
                // Redirect to login page
                window.location.href = 'Login.aspx';
            }
        }

        // Add interactive animations
        document.addEventListener('DOMContentLoaded', function() {
            // Animate stat cards on load
            const statCards = document.querySelectorAll('.stat-card');
            statCards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.1}s`;
                card.style.opacity = '0';
                card.style.transform = 'translateY(20px)';
                
                setTimeout(() => {
                    card.style.transition = 'all 0.6s ease-out';
                    card.style.opacity = '1';
                    card.style.transform = 'translateY(0)';
                }, index * 100);
            });

            // Add real-time updates simulation
            setInterval(() => {
                const pendingCount = document.getElementById('<%= lblPendingCount.ClientID %>');
                if (pendingCount && Math.random() > 0.7) {
                    const current = parseInt(pendingCount.textContent);
                    const newCount = Math.max(0, current + (Math.random() > 0.5 ? 1 : -1));
                    pendingCount.textContent = newCount;
                    
                    // Add update animation
                    pendingCount.style.transform = 'scale(1.1)';
                    setTimeout(() => {
                        pendingCount.style.transform = 'scale(1)';
                    }, 300);
                }
            }, 5000);
        });
    </script>
</body>
</html>