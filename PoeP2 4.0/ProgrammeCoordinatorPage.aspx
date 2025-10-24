<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ProgrammeCoordinatorPage.aspx.cs" Inherits="PoeP2_4._0.ProgrammeCoordinatorPage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Coordinator Dashboard</title>
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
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
            border-radius: 16px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }

        /* Header Section */
        .dashboard-header {
            background: linear-gradient(135deg, #17a2b8 0%, #138496 100%);
            color: white;
            padding: 40px;
            text-align: center;
            position: relative;
        }

        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
        }

        .header-text {
            flex: 1;
        }

        .dashboard-header h1 {
            font-size: 2.5em;
            font-weight: 300;
            margin-bottom: 8px;
            letter-spacing: -0.5px;
        }

        .dashboard-header p {
            font-size: 1.1em;
            opacity: 0.9;
            font-weight: 300;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-top: 20px;
            padding: 15px 20px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 8px;
            justify-content: center;
        }

        .user-avatar {
            width: 50px;
            height: 50px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5em;
        }

        .logout-btn {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.3);
            padding: 8px 16px;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s;
            font-family: inherit;
        }

        .logout-btn:hover {
            background: rgba(255, 255, 255, 0.3);
        }

        /* Dashboard Body */
        .dashboard-body {
            padding: 40px;
        }

        /* Summary Section */
        .summary-section {
            text-align: center;
            margin-bottom: 40px;
            padding: 30px;
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 12px;
            border-left: 4px solid #17a2b8;
        }

        .summary-section p {
            font-size: 1.2em;
            color: #495057;
            line-height: 1.6;
            margin: 0;
        }

        /* Stats Overview */
        .stats-overview {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            margin-bottom: 40px;
        }

        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            text-align: center;
            border-top: 4px solid;
            transition: transform 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-5px);
        }

        .stat-card.pending {
            border-top-color: #ffc107;
        }

        .stat-card.approved {
            border-top-color: #28a745;
        }

        .stat-card.rejected {
            border-top-color: #dc3545;
        }

        .stat-card.processed {
            border-top-color: #17a2b8;
        }

        .stat-icon {
            font-size: 2.5em;
            margin-bottom: 15px;
        }

        .stat-card h3 {
            color: #343a40;
            margin-bottom: 10px;
            font-size: 1.1em;
            font-weight: 600;
        }

        .stat-number {
            font-size: 2.8em;
            font-weight: 700;
            color: #17a2b8;
            display: block;
            margin: 10px 0;
        }

        .stat-label {
            color: #6c757d;
            font-size: 0.9em;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        /* Main Action Widget */
        .action-widget {
            background: linear-gradient(135deg, #20c997 0%, #199477 100%);
            padding: 40px;
            border-radius: 16px;
            text-align: center;
            margin-bottom: 30px;
            color: white;
            position: relative;
            overflow: hidden;
        }

        .action-widget::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -50%;
            width: 100%;
            height: 100%;
            background: rgba(255, 255, 255, 0.1);
            transform: rotate(30deg);
        }

        .action-widget h3 {
            font-size: 1.8em;
            margin-bottom: 15px;
            font-weight: 300;
            position: relative;
            z-index: 1;
        }

        .pending-count {
            font-size: 4em;
            font-weight: 700;
            display: block;
            margin: 20px 0;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.2);
            position: relative;
            z-index: 1;
        }

        /* Action Button */
        .btn-action {
            display: inline-block;
            padding: 16px 40px;
            background: rgba(255, 255, 255, 0.2);
            color: white;
            text-decoration: none;
            border-radius: 10px;
            font-size: 1.2em;
            font-weight: 600;
            transition: all 0.3s ease;
            border: 2px solid rgba(255, 255, 255, 0.3);
            position: relative;
            z-index: 1;
            backdrop-filter: blur(10px);
        }

        .btn-action:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
            text-decoration: none;
            color: white;
        }

        /* Quick Actions */
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-top: 40px;
        }

        .quick-action-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            text-align: center;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            transition: all 0.3s ease;
            border: 1px solid #e9ecef;
        }

        .quick-action-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
        }

        .quick-action-icon {
            font-size: 2.5em;
            margin-bottom: 15px;
            display: block;
        }

        .quick-action-card h4 {
            color: #343a40;
            margin-bottom: 10px;
            font-weight: 600;
        }

        .quick-action-card p {
            color: #6c757d;
            font-size: 0.9em;
            margin-bottom: 15px;
            line-height: 1.4;
        }

        .btn-secondary {
            display: inline-block;
            padding: 10px 20px;
            background: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-size: 0.9em;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .btn-secondary:hover {
            background: #5a6268;
            text-decoration: none;
            color: white;
        }

        /* Footer */
        .dashboard-footer {
            background: #f8f9fa;
            padding: 24px 40px;
            text-align: center;
            color: #6c757d;
            border-top: 1px solid #e9ecef;
        }

        .dashboard-footer a {
            color: #17a2b8;
            text-decoration: none;
        }

        .dashboard-footer a:hover {
            text-decoration: underline;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            body {
                padding: 10px;
            }

            .dashboard-container {
                border-radius: 12px;
            }

            .dashboard-header {
                padding: 30px 20px;
            }

            .header-content {
                flex-direction: column;
                text-align: center;
            }

            .dashboard-header h1 {
                font-size: 2em;
            }

            .dashboard-body {
                padding: 25px 20px;
            }

            .stats-overview {
                grid-template-columns: 1fr 1fr;
            }

            .action-widget {
                padding: 30px 20px;
            }

            .pending-count {
                font-size: 3em;
            }

            .quick-actions {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 480px) {
            .stats-overview {
                grid-template-columns: 1fr;
            }

            .dashboard-header h1 {
                font-size: 1.8em;
            }

            .pending-count {
                font-size: 2.5em;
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
                    <div class="header-text">
                        <h1>Programme Coordinator Dashboard</h1>
                        <p>Welcome to your verification hub</p>
                    </div>
                </div>
                
                <div class="user-info">
                    <div class="user-avatar">👨‍💼</div>
                    <div>
                        <strong>Coordinator Access</strong>
                        <div style="font-size: 0.9em; opacity: 0.8;">Claims Verification Portal</div>
                    </div>
                    <button type="button" class="logout-btn" onclick="handleLogout()">Log Out</button>
                </div>
            </div>

            <!-- Dashboard Body -->
            <div class="dashboard-body">
                <!-- Summary Section -->
                <div class="summary-section">
                    <p>Claims submitted by lecturers require your review before advancing to the Academic Manager. Ensure timely verification to maintain efficient claim processing.</p>
                </div>

                <!-- Stats Overview -->
                <div class="stats-overview">
                    <div class="stat-card pending">
                        <div class="stat-icon">⏳</div>
                        <h3>Pending Verification</h3>
                        <span class="stat-number">
                            <asp:Label ID="lblPendingCount" runat="server" Text="12" />
                        </span>
                        <div class="stat-label">Awaiting Review</div>
                    </div>

                    <div class="stat-card approved">
                        <div class="stat-icon">✅</div>
                        <h3>Approved This Month</h3>
                        <span class="stat-number">28</span>
                        <div class="stat-label">Verified Claims</div>
                    </div>

                    <div class="stat-card rejected">
                        <div class="stat-icon">❌</div>
                        <h3>Rejected This Month</h3>
                        <span class="stat-number">3</span>
                        <div class="stat-label">Requires Revision</div>
                    </div>

                    <div class="stat-card processed">
                        <div class="stat-icon">📊</div>
                        <h3>Total Processed</h3>
                        <span class="stat-number">43</span>
                        <div class="stat-label">All Time</div>
                    </div>
                </div>

                <!-- Main Action Widget -->
                <div class="action-widget">
                    <h3>Claims Awaiting Your Verification</h3>
                    <asp:Label ID="lblUrgentCount" runat="server" Text="5" CssClass="pending-count" />
                    <p style="margin-bottom: 25px; opacity: 0.9; font-size: 1.1em;">Urgent claims requiring immediate attention</p>
                    
                    <asp:HyperLink ID="hlVerifyClaims" runat="server" NavigateUrl="ApprovalPageCoordinator.aspx" CssClass="btn-action">
                        Start Verification &raquo;
                    </asp:HyperLink>
                </div>

                <!-- Quick Actions -->
                <div class="quick-actions">
                    <div class="quick-action-card">
                        <span class="quick-action-icon">📋</span>
                        <h4>Review Guidelines</h4>
                        <p>Access the latest verification guidelines and policy documents</p>
                        <a href="#" class="btn-secondary">View Guidelines</a>
                    </div>

                    <div class="quick-action-card">
                        <span class="quick-action-icon">📈</span>
                        <h4>View Reports</h4>
                        <p>Generate and analyze claim verification reports and statistics</p>
                        <a href="#" class="btn-secondary">View Reports</a>
                    </div>

                    <div class="quick-action-card">
                        <span class="quick-action-icon">⚙️</span>
                        <h4>Settings</h4>
                        <p>Manage your notification preferences and account settings</p>
                        <a href="#" class="btn-secondary">Settings</a>
                    </div>
                </div>
            </div>

            <!-- Footer -->
            <div class="dashboard-footer">
                <p>Claim Management System &copy; 2023 | <a href="Contact.aspx">Contact Support</a></p>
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

        // Add some interactive animations
        document.addEventListener('DOMContentLoaded', function() {
            const statCards = document.querySelectorAll('.stat-card');
            statCards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.1}s`;
                card.style.animation = 'fadeInUp 0.6s ease-out forwards';
            });

            const actionWidget = document.querySelector('.action-widget');
            if (actionWidget) {
                actionWidget.style.animation = 'pulse 2s infinite';
            }
        });
    </script>
</body>
</html>