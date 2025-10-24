<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LecturerPage.aspx.cs" Inherits="PoeP2_4._0.LecturerPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Lecturer Dashboard</title>
    
    <style>
        :root {
            --primary: #007bff;
            --success: #28a745;
            --info: #17a2b8;
            --warning: #ffc107;
            --danger: #dc3545;
            --light: #f8f9fa;
            --dark: #343a40;
            --gray: #6c757d;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #e4edf5 100%);
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            min-height: 100vh;
            color: #333;
        }

        /* Main container for the dashboard */
        .dashboard-container {
            width: 100%;
            max-width: 1200px;
            margin: 40px 20px;
            padding: 0;
            background-color: white;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            overflow: hidden;
        }

        /* Header section */
        .dashboard-header {
            background: linear-gradient(135deg, var(--primary) 0%, #0056b3 100%);
            color: white;
            padding: 30px 40px;
            text-align: center;
        }

        .dashboard-header h1 {
            margin: 0;
            font-weight: 600;
            font-size: 2.2em;
        }

        .dashboard-header p {
            margin: 10px 0 0;
            opacity: 0.9;
            font-size: 1.1em;
        }

        .user-info {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 20px;
            padding: 15px 20px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 8px;
        }

        .welcome-text {
            font-size: 1.1em;
        }

        .logout-btn {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.3);
            padding: 8px 16px;
            border-radius: 4px;
            cursor: pointer;
            transition: all 0.3s;
            font-family: inherit;
            font-size: 0.95em;
        }

        .logout-btn:hover {
            background: rgba(255, 255, 255, 0.3);
        }

        /* Dashboard body */
        .dashboard-body {
            padding: 40px;
        }

        /* Stats section */
        .stats-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 40px;
        }

        .stat-card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            text-align: center;
            border-left: 4px solid var(--primary);
            transition: transform 0.3s;
        }

        .stat-card:hover {
            transform: translateY(-5px);
        }

        .stat-card.approved {
            border-left-color: var(--success);
        }

        .stat-card.pending {
            border-left-color: var(--warning);
        }

        .stat-card.rejected {
            border-left-color: var(--danger);
        }

        .stat-number {
            font-size: 2.5em;
            font-weight: 700;
            margin: 10px 0;
        }

        .stat-label {
            color: var(--gray);
            font-size: 0.9em;
        }

        /* Quick actions section */
        .section-title {
            color: var(--dark);
            margin-bottom: 25px;
            font-size: 1.5em;
            font-weight: 600;
            padding-bottom: 10px;
            border-bottom: 2px solid var(--light);
        }

        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 25px;
            margin-bottom: 40px;
        }

        /* Base Button Styles */
        .action-card {
            text-decoration: none;
            color: white;
            padding: 30px 25px;
            border-radius: 12px;
            text-align: center;
            font-weight: 600;
            transition: all 0.3s ease;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            position: relative;
            overflow: hidden;
        }

        .action-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: rgba(255, 255, 255, 0.5);
        }

        .action-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
            text-decoration: none;
            color: white;
        }

        .action-icon {
            font-size: 2.5em;
            margin-bottom: 15px;
        }

        .action-title {
            font-size: 1.3em;
            margin-bottom: 10px;
        }

        .action-desc {
            font-size: 0.9em;
            opacity: 0.9;
            line-height: 1.4;
        }

        /* Primary Action: Submit Claim */
        .btn-success {
            background: linear-gradient(135deg, var(--success) 0%, #1e7e34 100%);
        }

        /* Secondary Action: Track Claims */
        .btn-info {
            background: linear-gradient(135deg, var(--info) 0%, #138496 100%);
        }

        /* Tertiary Action: Update Info */
        .btn-secondary {
            background: linear-gradient(135deg, var(--gray) 0%, #5a6268 100%);
            padding: 20px 25px;
        }

        /* Recent activity section */
        .recent-activity {
            background: var(--light);
            padding: 25px;
            border-radius: 10px;
            margin-top: 30px;
        }

        .activity-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .activity-item {
            padding: 15px 0;
            border-bottom: 1px solid #dee2e6;
            display: flex;
            align-items: center;
        }

        .activity-item:last-child {
            border-bottom: none;
        }

        .activity-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            flex-shrink: 0;
        }

        .activity-icon.submitted {
            background: rgba(40, 167, 69, 0.1);
            color: var(--success);
        }

        .activity-icon.approved {
            background: rgba(23, 162, 184, 0.1);
            color: var(--info);
        }

        .activity-icon.pending {
            background: rgba(255, 193, 7, 0.1);
            color: var(--warning);
        }

        .activity-details {
            flex-grow: 1;
        }

        .activity-title {
            font-weight: 600;
            margin-bottom: 5px;
        }

        .activity-date {
            color: var(--gray);
            font-size: 0.85em;
        }

        .activity-status {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.8em;
            font-weight: 600;
        }

        .status-approved {
            background: rgba(40, 167, 69, 0.1);
            color: var(--success);
        }

        .status-pending {
            background: rgba(255, 193, 7, 0.1);
            color: var(--warning);
        }

        .status-rejected {
            background: rgba(220, 53, 69, 0.1);
            color: var(--danger);
        }

        /* Footer section */
        .dashboard-footer {
            background: var(--light);
            padding: 20px 40px;
            text-align: center;
            color: var(--gray);
            font-size: 0.9em;
            border-top: 1px solid #dee2e6;
        }

        /* Responsive adjustments */
        @media (max-width: 768px) {
            .dashboard-container {
                margin: 20px 10px;
            }
            
            .dashboard-header {
                padding: 20px;
            }
            
            .dashboard-body {
                padding: 25px 20px;
            }
            
            .user-info {
                flex-direction: column;
                gap: 15px;
                text-align: center;
            }
            
            .quick-actions {
                grid-template-columns: 1fr;
            }
            
            .stats-container {
                grid-template-columns: 1fr 1fr;
            }
        }

        @media (max-width: 480px) {
            .stats-container {
                grid-template-columns: 1fr;
            }
            
            .dashboard-header h1 {
                font-size: 1.8em;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="dashboard-container">
            <!-- Header Section -->
            <div class="dashboard-header">
                <h1>Lecturer Dashboard</h1>
                <p>Manage your claims and track their status</p>
                
                <div class="user-info">
                    <div class="welcome-text">
                        Welcome, <asp:Label ID="lblUserName" runat="server" Text="Dr. John Smith"></asp:Label>
                    </div>
                    <button type="button" class="logout-btn" onclick="handleLogout()">Log Out</button>
                </div>
            </div>
            
            <!-- Dashboard Body -->
            <div class="dashboard-body">
                <!-- Stats Section -->
                <div class="stats-container">
                    <div class="stat-card">
                        <div class="stat-number">12</div>
                        <div class="stat-label">Total Claims</div>
                    </div>
                    <div class="stat-card approved">
                        <div class="stat-number">8</div>
                        <div class="stat-label">Approved</div>
                    </div>
                    <div class="stat-card pending">
                        <div class="stat-number">3</div>
                        <div class="stat-label">Pending</div>
                    </div>
                    <div class="stat-card rejected">
                        <div class="stat-number">1</div>
                        <div class="stat-label">Rejected</div>
                    </div>
                </div>
                
                <!-- Quick Actions Section -->
                <h3 class="section-title">Quick Actions</h3>
                <div class="quick-actions">
                    <asp:HyperLink ID="hlSubmitClaim" runat="server" NavigateUrl="ClaimPage.aspx" CssClass="action-card btn-success">
                        <div class="action-icon">📝</div>
                        <div class="action-title">Submit New Claim</div>
                        <div class="action-desc">Create and submit a new expense claim with supporting documents</div>
                    </asp:HyperLink>
                    
                    <asp:HyperLink ID="hlTrackClaim" runat="server" NavigateUrl="TrackClaim.aspx" CssClass="action-card btn-info">
                        <div class="action-icon">📊</div>
                        <div class="action-title">Track Claim Status</div>
                        <div class="action-desc">Monitor the progress of your submitted claims in real-time</div>
                    </asp:HyperLink>
                    
                    <asp:HyperLink ID="hlInfo" runat="server" NavigateUrl="LecturerInfoPage.aspx" CssClass="action-card btn-secondary">
                        <div class="action-icon">👤</div>
                        <div class="action-title">Update Personal Info</div>
                        <div class="action-desc">Manage your account details and contact information</div>
                    </asp:HyperLink>
                </div>
                
                <!-- Recent Activity Section -->
                <h3 class="section-title">Recent Activity</h3>
                <div class="recent-activity">
                    <ul class="activity-list">
                        <li class="activity-item">
                            <div class="activity-icon submitted">📋</div>
                            <div class="activity-details">
                                <div class="activity-title">Conference Travel Expenses</div>
                                <div class="activity-date">Submitted on October 15, 2023</div>
                            </div>
                            <div class="activity-status status-approved">Approved</div>
                        </li>
                        <li class="activity-item">
                            <div class="activity-icon pending">⏳</div>
                            <div class="activity-details">
                                <div class="activity-title">Research Materials</div>
                                <div class="activity-date">Submitted on October 10, 2023</div>
                            </div>
                            <div class="activity-status status-pending">Pending</div>
                        </li>
                        <li class="activity-item">
                            <div class="activity-icon approved">✅</div>
                            <div class="activity-details">
                                <div class="activity-title">Book Purchase</div>
                                <div class="activity-date">Submitted on October 5, 2023</div>
                            </div>
                            <div class="activity-status status-approved">Approved</div>
                        </li>
                    </ul>
                </div>
            </div>
            
            <!-- Footer Section -->
            <div class="dashboard-footer">
                <p>Claim Management System &copy; 2023 | Need help? <a href="Contact.aspx" style="color: var(--primary);">Contact Support</a></p>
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
    </script>
</body>
</html>