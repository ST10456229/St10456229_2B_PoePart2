<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ApprovalPageManager.aspx.cs" Inherits="PoeP2_4._0.ApprovalPageManager" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manager Claim Final Approval</title>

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

        /* Main Container */
        .approval-container {
            width: 100%;
            max-width: 1400px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 25px 50px rgba(220, 53, 69, 0.15);
            overflow: hidden;
        }

        /* Header Section */
        .page-header {
            background: linear-gradient(135deg, #dc3545 0%, #c82333 100%);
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

        .page-header h1 {
            font-size: 2.3em;
            font-weight: 300;
            margin-bottom: 8px;
            letter-spacing: -0.5px;
        }

        .page-header p {
            font-size: 1.1em;
            opacity: 0.9;
            font-weight: 300;
        }

        .back-btn {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.3);
            padding: 12px 24px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            white-space: nowrap;
            flex-shrink: 0;
        }

        .back-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: translateX(-3px);
            text-decoration: none;
            color: white;
        }

        /* Stats Overview */
        .stats-overview {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin: 30px 40px;
        }

        .stat-card {
            background: white;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            text-align: center;
            border-top: 4px solid #dc3545;
            transition: transform 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-3px);
        }

        .stat-number {
            font-size: 2.5em;
            font-weight: 700;
            color: #dc3545;
            display: block;
            margin: 10px 0;
        }

        .stat-label {
            color: #6c757d;
            font-size: 0.9em;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        /* Content Section */
        .content-section {
            padding: 0 40px 40px;
        }

        /* Status Messages */
        .status-message {
            padding: 16px 20px;
            border-radius: 8px;
            margin-bottom: 24px;
            font-weight: 500;
            text-align: center;
            display: none;
        }

        .status-success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .status-error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        /* Table Container */
        .table-container {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
            margin-top: 20px;
        }

        /* Table Styling */
        .table {
            width: 100%;
            border-collapse: collapse;
            font-size: 0.95em;
        }

        /* Table Header */
        .table thead th {
            background: #2c3e50;
            color: white;
            padding: 18px 20px;
            font-weight: 600;
            text-align: left;
            border: none;
            font-size: 0.9em;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        /* Table Body */
        .table tbody td {
            padding: 18px 20px;
            border-bottom: 1px solid #e9ecef;
            vertical-align: middle;
            transition: background-color 0.2s ease;
        }

        .table tbody tr:last-child td {
            border-bottom: none;
        }

        .table tbody tr:hover td {
            background-color: #f8f9fa;
        }

        /* Striped Rows */
        .table-striped tbody tr:nth-child(odd) {
            background-color: #fcfcfc;
        }

        /* Amount Column */
        .amount-cell {
            font-weight: 700;
            color: #28a745;
            font-size: 1.05em;
        }

        /* Notes Column */
        .notes-cell {
            max-width: 200px;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }

        .notes-cell:hover {
            white-space: normal;
            overflow: visible;
        }

        /* Action Buttons */
        .btn {
            padding: 10px 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 0.9em;
            font-weight: 600;
            transition: all 0.3s ease;
            margin: 2px;
        }

        /* Approve Button - Manager Blue */
        .btn-success {
            background: linear-gradient(135deg, #007bff 0%, #0056b3 100%);
            color: white;
            box-shadow: 0 2px 8px rgba(0, 123, 255, 0.3);
        }

        .btn-success:hover {
            background: linear-gradient(135deg, #0056b3 0%, #004085 100%);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0, 123, 255, 0.4);
        }

        /* Reject Button */
        .btn-danger {
            background: linear-gradient(135deg, #dc3545 0%, #c82333 100%);
            color: white;
            box-shadow: 0 2px 8px rgba(220, 53, 69, 0.3);
        }

        .btn-danger:hover {
            background: linear-gradient(135deg, #c82333 0%, #a71e2a 100%);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(220, 53, 69, 0.4);
        }

        /* Document Link */
        .doc-link {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 16px;
            background: linear-gradient(135deg, #6c757d 0%, #5a6268 100%);
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .doc-link:hover {
            background: linear-gradient(135deg, #5a6268 0%, #495057 100%);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(108, 117, 125, 0.3);
            text-decoration: none;
            color: white;
        }

        /* Status Badges */
        .status-badge {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.8em;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .status-verified {
            background: #d1ecf1;
            color: #0c5460;
            border: 1px solid #bee5eb;
        }

        .status-pending {
            background: #fff3cd;
            color: #856404;
            border: 1px solid #ffeaa7;
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 60px 40px;
            color: #6c757d;
        }

        .empty-icon {
            font-size: 4em;
            margin-bottom: 20px;
            opacity: 0.5;
        }

        .empty-state h3 {
            color: #2c3e50;
            margin-bottom: 12px;
            font-weight: 500;
        }

        .empty-state p {
            margin: 0 0 20px;
        }

        /* Footer */
        .page-footer {
            background: #f8f9fa;
            padding: 24px 40px;
            text-align: center;
            color: #6c757d;
            border-top: 1px solid #e9ecef;
        }

        .page-footer a {
            color: #dc3545;
            text-decoration: none;
        }

        .page-footer a:hover {
            text-decoration: underline;
        }

        /* Responsive Design */
        @media (max-width: 1024px) {
            .table-container {
                overflow-x: auto;
            }
            
            .table {
                min-width: 1000px;
            }
        }

        @media (max-width: 768px) {
            body {
                padding: 10px;
            }

            .approval-container {
                border-radius: 16px;
            }

            .page-header {
                padding: 30px 20px;
            }

            .header-content {
                flex-direction: column;
                text-align: center;
            }

            .page-header h1 {
                font-size: 2em;
            }

            .stats-overview {
                margin: 20px;
                grid-template-columns: 1fr 1fr;
            }

            .content-section {
                padding: 0 20px 30px;
            }

            .back-btn {
                margin-top: 16px;
            }
        }

        @media (max-width: 480px) {
            .stats-overview {
                grid-template-columns: 1fr;
            }

            .page-header h1 {
                font-size: 1.8em;
            }

            .stat-number {
                font-size: 2em;
            }

            .btn {
                padding: 8px 12px;
                font-size: 0.8em;
            }
        }

        /* Animation for actions */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .table tbody tr {
            animation: fadeIn 0.5s ease-out;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="approval-container">
            <!-- Header -->
            <div class="page-header">
                <div class="header-content">
                    <div class="header-text">
                        <h1>Final Claim Approval</h1>
                        <p>Authorize claims verified by coordinators for final settlement</p>
                    </div>
                    <a href="ProgrammeCoordinatorPage.aspx" class="back-btn">
                        ← Back to Dashboard
                    </a>
                </div>
            </div>

            <!-- Stats Overview -->
            <div class="stats-overview">
                <div class="stat-card">
                    <span class="stat-number">
                        <asp:Label ID="lblTotalPending" runat="server" Text="6" />
                    </span>
                    <div class="stat-label">Pending Approval</div>
                </div>
                <div class="stat-card">
                    <span class="stat-number">
                        <asp:Label ID="lblHighValue" runat="server" Text="3" />
                    </span>
                    <div class="stat-label">High Value Claims</div>
                </div>
                <div class="stat-card">
                    <span class="stat-number">
                        <asp:Label ID="lblApprovedToday" runat="server" Text="15" />
                    </span>
                    <div class="stat-label">Approved Today</div>
                </div>
                <div class="stat-card">
                    <span class="stat-number">
                        <asp:Label ID="lblTotalAmount" runat="server" Text="£8,250" />
                    </span>
                    <div class="stat-label">Pending Amount</div>
                </div>
            </div>

            <!-- Content Section -->
            <div class="content-section">
                <!-- Status Message -->
                <asp:Label ID="lblStatusMessage" runat="server" EnableViewState="false" 
                    CssClass="status-message status-success" style="display: none;" />

                <!-- Claims Table -->
                <div class="table-container">
                    <asp:GridView ID="gvVerifiedClaims" runat="server" AutoGenerateColumns="False" 
                        CssClass="table table-striped" DataKeyNames="ClaimID" 
                        OnRowCommand="gvVerifiedClaims_RowCommand" ShowHeaderWhenEmpty="true"
                        EmptyDataText="No verified claims found for final approval">
                        <Columns>
                            <asp:BoundField DataField="ClaimID" HeaderText="Claim ID" />
                            <asp:BoundField DataField="LecturerName" HeaderText="Lecturer" />
                            <asp:BoundField DataField="DateSubmitted" HeaderText="Submitted" 
                                DataFormatString="{0:MMM dd, yyyy}" />
                            <asp:BoundField DataField="HoursWorked" HeaderText="Hours" />
                            <asp:BoundField DataField="TotalAmount" HeaderText="Amount" 
                                DataFormatString="{0:C}" ItemStyle-CssClass="amount-cell" />
                            <asp:BoundField DataField="CoordinatorName" HeaderText="Verified By" />
                            
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class="status-badge status-verified">✓ Verified</span>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:BoundField DataField="Notes" HeaderText="Notes" 
                                ItemStyle-CssClass="notes-cell" />
                            
                            <asp:TemplateField HeaderText="Documents">
                                <ItemTemplate>
                                    <asp:HyperLink ID="hlDoc" runat="server" Text="📎 View Documents" 
                                        NavigateUrl='<%# "Download.ashx?file=" + Eval("FilePath") %>' 
                                        Target="_blank" CssClass="doc-link" />
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Final Action">
                                <ItemTemplate>
                                    <div style="display: flex; flex-direction: column; gap: 8px;">
                                        <asp:Button ID="btnApprove" runat="server" Text="✅ Final Approve" 
                                            CommandName="Approve" CommandArgument='<%# Eval("ClaimID") %>' 
                                            CssClass="btn btn-success" 
                                            OnClientClick="return confirm('Are you sure you want to give final approval for this claim? 
                                            This action cannot be undone.');" />
                                        
                                        <asp:Button ID="btnReject" runat="server" Text="❌ Reject Claim" 
                                            CommandName="Reject" CommandArgument='<%# Eval("ClaimID") %>' 
                                            CssClass="btn btn-danger" 
                                            OnClientClick="return confirm('Are you sure you want to reject this verified claim? 
                                            Please provide a reason for rejection.');" />
                                    </div>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>

                <!-- Empty State -->
                <div id="emptyState" class="empty-state" style="display: none;">
                    <div class="empty-icon">📋</div>
                    <h3>No Claims Pending Final Approval</h3>
                    <p>All verified claims have been processed. New claims will appear here after coordinator verification.</p>
                </div>
            </div>

            <!-- Footer -->
            <div class="page-footer">
                <p>Claim Management System &copy; 2023 | <a href="Contact.aspx">Contact Support</a></p>
            </div>
        </div>
    </form>

    <script>
        // Handle empty state and interactions
        document.addEventListener('DOMContentLoaded', function() {
            const table = document.getElementById('<%= gvVerifiedClaims.ClientID %>');
            const emptyState = document.getElementById('emptyState');
            const statusMessage = document.getElementById('<%= lblStatusMessage.ClientID %>');
            
            // Check if table has data
            if (table) {
                const rows = table.getElementsByTagName('tr');
                if (rows.length <= 1) { // Only header row or no rows
                    table.style.display = 'none';
                    if (emptyState) emptyState.style.display = 'block';
                }
            }

            // Show status message if it has content
            if (statusMessage && statusMessage.textContent.trim() !== '') {
                statusMessage.style.display = 'block';
                setTimeout(() => {
                    statusMessage.style.display = 'none';
                }, 5000);
            }

            // Add confirmation for actions with manager-specific messaging
            const approveButtons = document.querySelectorAll('[id*="btnApprove"]');
            const rejectButtons = document.querySelectorAll('[id*="btnReject"]');

            approveButtons.forEach(button => {
                button.addEventListener('click', function(e) {
                    if (!confirm('FINAL APPROVAL: Are you sure you want to authorize payment for this claim? This is the final approval step and cannot be reversed.')) {
                        e.preventDefault();
                    }
                });
            });

            rejectButtons.forEach(button => {
                button.addEventListener('click', function(e) {
                    if (!confirm('REJECTION NOTICE: Are you sure you want to reject this coordinator-verified claim? This will require the claim to be resubmitted through the entire process.')) {
                        e.preventDefault();
                    }
                });
            });

            // Add loading states
            const form = document.getElementById('form1');
            form.addEventListener('submit', function() {
                const buttons = form.querySelectorAll('.btn');
                buttons.forEach(button => {
                    if (button.disabled) return;
                    const originalText = button.textContent;
                    button.innerHTML = '⏳ Processing...';
                    button.disabled = true;
                    
                    // Revert after 3 seconds if still on page
                    setTimeout(() => {
                        if (button.disabled) {
                            button.innerHTML = originalText;
                            button.disabled = false;
                        }
                    }, 3000);
                });
            });
        });
    </script>
</body>
</html>