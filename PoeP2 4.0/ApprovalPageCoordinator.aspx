<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ApprovalPageCoordinator.aspx.cs" Inherits="PoeP2_4._0.ApprovalPageCoordinator" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Coordinator Claim Verification</title>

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

        /* Main Container */
        .approval-container {
            width: 100%;
            max-width: 1400px;
            background: white;
            border-radius: 16px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }

        /* Header Section */
        .page-header {
            background: linear-gradient(135deg, #20c997 0%, #199477 100%);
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
            border-top: 4px solid #20c997;
            transition: transform 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-3px);
        }

        .stat-number {
            font-size: 2.5em;
            font-weight: 700;
            color: #20c997;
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

        /* Claims Grid */
        .claims-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(400px, 1fr));
            gap: 25px;
            margin-top: 30px;
        }

        .claim-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
            border: 1px solid #e9ecef;
            transition: all 0.3s ease;
            overflow: hidden;
        }

        .claim-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.12);
        }

        .claim-header {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            padding: 20px;
            border-bottom: 1px solid #dee2e6;
        }

        .claim-id {
            font-size: 0.9em;
            color: #6c757d;
            margin-bottom: 5px;
        }

        .claim-title {
            font-size: 1.3em;
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 8px;
        }

        .lecturer-info {
            display: flex;
            align-items: center;
            gap: 10px;
            color: #6c757d;
            font-size: 0.9em;
        }

        .lecturer-avatar {
            width: 32px;
            height: 32px;
            background: #20c997;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 0.8em;
        }

        .claim-body {
            padding: 20px;
        }

        .claim-details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            margin-bottom: 20px;
        }

        .detail-item {
            display: flex;
            flex-direction: column;
            gap: 5px;
        }

        .detail-label {
            font-size: 0.8em;
            color: #6c757d;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            font-weight: 600;
        }

        .detail-value {
            font-size: 1.1em;
            font-weight: 600;
            color: #2c3e50;
        }

        .amount-value {
            color: #28a745;
            font-size: 1.3em;
        }

        .claim-notes {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
            margin: 15px 0;
            border-left: 4px solid #20c997;
        }

        .notes-label {
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 8px;
            display: block;
        }

        .notes-content {
            color: #495057;
            line-height: 1.5;
            font-size: 0.95em;
        }

        /* Documents Section */
        .documents-section {
            margin: 20px 0;
        }

        .documents-label {
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 10px;
            display: block;
        }

        .document-list {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .document-item {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 10px;
            background: #f8f9fa;
            border-radius: 6px;
            transition: background-color 0.2s ease;
        }

        .document-item:hover {
            background: #e9ecef;
        }

        .document-icon {
            color: #20c997;
            font-size: 1.2em;
        }

        .document-name {
            flex: 1;
            color: #495057;
            font-weight: 500;
        }

        .document-link {
            color: #007bff;
            text-decoration: none;
            font-size: 0.9em;
            font-weight: 500;
            padding: 4px 8px;
            border-radius: 4px;
            transition: all 0.2s ease;
        }

        .document-link:hover {
            background: #007bff;
            color: white;
            text-decoration: none;
        }

        /* Action Buttons */
        .claim-actions {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            margin-top: 20px;
        }

        .btn {
            padding: 12px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 0.95em;
            font-weight: 600;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        /* Accept/Verify Button */
        .btn-success {
            background: linear-gradient(135deg, #28a745 0%, #1e7e34 100%);
            color: white;
            box-shadow: 0 2px 8px rgba(40, 167, 69, 0.3);
        }

        .btn-success:hover {
            background: linear-gradient(135deg, #218838 0%, #1c7430 100%);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(40, 167, 69, 0.4);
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

        /* Status Badge */
        .status-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 6px 12px;
            background: #fff3cd;
            color: #856404;
            border: 1px solid #ffeaa7;
            border-radius: 20px;
            font-size: 0.8em;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 60px 40px;
            color: #6c757d;
            grid-column: 1 / -1;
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

        /* Footer */
        .page-footer {
            background: #f8f9fa;
            padding: 24px 40px;
            text-align: center;
            color: #6c757d;
            border-top: 1px solid #e9ecef;
        }

        .page-footer a {
            color: #20c997;
            text-decoration: none;
        }

        .page-footer a:hover {
            text-decoration: underline;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            body {
                padding: 10px;
            }

            .approval-container {
                border-radius: 12px;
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

            .claims-grid {
                grid-template-columns: 1fr;
            }

            .claim-details {
                grid-template-columns: 1fr;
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

            .claim-actions {
                grid-template-columns: 1fr;
            }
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
                        <h1>Claim Verification</h1>
                        <p>Review and verify claims submitted by lecturers</p>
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
                        <asp:Label ID="lblTotalPending" runat="server" Text="5" />
                    </span>
                    <div class="stat-label">Pending Claims</div>
                </div>
                <div class="stat-card">
                    <span class="stat-number">
                        <asp:Label ID="lblUrgentClaims" runat="server" Text="2" />
                    </span>
                    <div class="stat-label">Urgent Review</div>
                </div>
                <div class="stat-card">
                    <span class="stat-number">
                        <asp:Label ID="lblProcessedToday" runat="server" Text="8" />
                    </span>
                    <div class="stat-label">Processed Today</div>
                </div>
                <div class="stat-card">
                    <span class="stat-number">
                        <asp:Label ID="lblAvgProcessingTime" runat="server" Text="1.5h" />
                    </span>
                    <div class="stat-label">Avg. Processing Time</div>
                </div>
            </div>

            <!-- Content Section -->
            <div class="content-section">
                <div class="claims-grid">
                    <!-- Claim Card 1 -->
                    <div class="claim-card">
                        <div class="claim-header">
                            <div class="claim-id">CLM-2023-001</div>
                            <div class="claim-title">Conference Travel Expenses</div>
                            <div class="lecturer-info">
                                <div class="lecturer-avatar">DR</div>
                                <span>Dr. Sarah Johnson - Computer Science</span>
                            </div>
                        </div>
                        <div class="claim-body">
                            <div class="claim-details">
                                <div class="detail-item">
                                    <span class="detail-label">Submitted</span>
                                    <span class="detail-value">Oct 15, 2023</span>
                                </div>
                                <div class="detail-item">
                                    <span class="detail-label">Hours Worked</span>
                                    <span class="detail-value">12 hours</span>
                                </div>
                                <div class="detail-item">
                                    <span class="detail-label">Amount</span>
                                    <span class="detail-value amount-value">£300.00</span>
                                </div>
                                <div class="detail-item">
                                    <span class="detail-label">Status</span>
                                    <span class="status-badge">⏳ Pending Review</span>
                                </div>
                            </div>
                            
                            <div class="claim-notes">
                                <span class="notes-label">Additional Notes:</span>
                                <div class="notes-content">
                                    International conference on AI research. Included flight, accommodation, and conference fees. Receipts attached.
                                </div>
                            </div>

                            <div class="documents-section">
                                <span class="documents-label">Supporting Documents:</span>
                                <div class="document-list">
                                    <div class="document-item">
                                        <span class="document-icon">📄</span>
                                        <span class="document-name">conference_receipts.pdf</span>
                                        <a href="#" class="document-link">View</a>
                                    </div>
                                    <div class="document-item">
                                        <span class="document-icon">📄</span>
                                        <span class="document-name">flight_tickets.pdf</span>
                                        <a href="#" class="document-link">View</a>
                                    </div>
                                    <div class="document-item">
                                        <span class="document-icon">📄</span>
                                        <span class="document-name">conference_program.pdf</span>
                                        <a href="#" class="document-link">View</a>
                                    </div>
                                </div>
                            </div>

                            <div class="claim-actions">
                                <asp:Button ID="btnAccept1" runat="server" Text="✓ Verify Claim" 
                                    CommandName="Verify" CommandArgument="CLM-2023-001" 
                                    CssClass="btn btn-success" 
                                    OnClientClick="return confirm('Are you sure you want to verify this claim?');" />
                                
                                <asp:Button ID="btnReject1" runat="server" Text="✗ Reject Claim" 
                                    CommandName="Reject" CommandArgument="CLM-2023-001" 
                                    CssClass="btn btn-danger" 
                                    OnClientClick="return confirm('Are you sure you want to reject this claim?');" />
                            </div>
                        </div>
                    </div>

                    <!-- Claim Card 2 -->
                    <div class="claim-card">
                        <div class="claim-header">
                            <div class="claim-id">CLM-2023-002</div>
                            <div class="claim-title">Research Materials Purchase</div>
                            <div class="lecturer-info">
                                <div class="lecturer-avatar">PR</div>
                                <span>Prof. Michael Chen - Engineering</span>
                            </div>
                        </div>
                        <div class="claim-body">
                            <div class="claim-details">
                                <div class="detail-item">
                                    <span class="detail-label">Submitted</span>
                                    <span class="detail-value">Oct 12, 2023</span>
                                </div>
                                <div class="detail-item">
                                    <span class="detail-label">Hours Worked</span>
                                    <span class="detail-value">8 hours</span>
                                </div>
                                <div class="detail-item">
                                    <span class="detail-label">Amount</span>
                                    <span class="detail-value amount-value">£150.50</span>
                                </div>
                                <div class="detail-item">
                                    <span class="detail-label">Status</span>
                                    <span class="status-badge">⏳ Pending Review</span>
                                </div>
                            </div>
                            
                            <div class="claim-notes">
                                <span class="notes-label">Additional Notes:</span>
                                <div class="notes-content">
                                    Purchase of electronic components for robotics research project. Required for student lab work.
                                </div>
                            </div>

                            <div class="documents-section">
                                <span class="documents-label">Supporting Documents:</span>
                                <div class="document-list">
                                    <div class="document-item">
                                        <span class="document-icon">📄</span>
                                        <span class="document-name">purchase_invoice.pdf</span>
                                        <a href="#" class="document-link">View</a>
                                    </div>
                                    <div class="document-item">
                                        <span class="document-icon">📄</span>
                                        <span class="document-name">component_specs.pdf</span>
                                        <a href="#" class="document-link">View</a>
                                    </div>
                                </div>
                            </div>

                            <div class="claim-actions">
                                <asp:Button ID="btnAccept2" runat="server" Text="✓ Verify Claim" 
                                    CommandName="Verify" CommandArgument="CLM-2023-002" 
                                    CssClass="btn btn-success" 
                                    OnClientClick="return confirm('Are you sure you want to verify this claim?');" />
                                
                                <asp:Button ID="btnReject2" runat="server" Text="✗ Reject Claim" 
                                    CommandName="Reject" CommandArgument="CLM-2023-002" 
                                    CssClass="btn btn-danger" 
                                    OnClientClick="return confirm('Are you sure you want to reject this claim?');" />
                            </div>
                        </div>
                    </div>

                    <!-- Claim Card 3 -->
                    <div class="claim-card">
                        <div class="claim-header">
                            <div class="claim-id">CLM-2023-003</div>
                            <div class="claim-title">Book Acquisition for Library</div>
                            <div class="lecturer-info">
                                <div class="lecturer-avatar">DR</div>
                                <span>Dr. Emily Watson - Literature</span>
                            </div>
                        </div>
                        <div class="claim-body">
                            <div class="claim-details">
                                <div class="detail-item">
                                    <span class="detail-label">Submitted</span>
                                    <span class="detail-value">Oct 10, 2023</span>
                                </div>
                                <div class="detail-item">
                                    <span class="detail-label">Hours Worked</span>
                                    <span class="detail-value">6 hours</span>
                                </div>
                                <div class="detail-item">
                                    <span class="detail-label">Amount</span>
                                    <span class="detail-value amount-value">£85.00</span>
                                </div>
                                <div class="detail-item">
                                    <span class="detail-label">Status</span>
                                    <span class="status-badge">⏳ Pending Review</span>
                                </div>
                            </div>
                            
                            <div class="claim-notes">
                                <span class="notes-label">Additional Notes:</span>
                                <div class="notes-content">
                                    Required textbooks for upcoming semester. Books will be added to department library for student use.
                                </div>
                            </div>

                            <div class="documents-section">
                                <span class="documents-label">Supporting Documents:</span>
                                <div class="document-list">
                                    <div class="document-item">
                                        <span class="document-icon">📄</span>
                                        <span class="document-name">bookstore_receipt.pdf</span>
                                        <a href="#" class="document-link">View</a>
                                    </div>
                                    <div class="document-item">
                                        <span class="document-icon">📄</span>
                                        <span class="document-name">book_list.pdf</span>
                                        <a href="#" class="document-link">View</a>
                                    </div>
                                </div>
                            </div>

                            <div class="claim-actions">
                                <asp:Button ID="btnAccept3" runat="server" Text="✓ Verify Claim" 
                                    CommandName="Verify" CommandArgument="CLM-2023-003" 
                                    CssClass="btn btn-success" 
                                    OnClientClick="return confirm('Are you sure you want to verify this claim?');" />
                                
                                <asp:Button ID="btnReject3" runat="server" Text="✗ Reject Claim" 
                                    CommandName="Reject" CommandArgument="CLM-2023-003" 
                                    CssClass="btn btn-danger" 
                                    OnClientClick="return confirm('Are you sure you want to reject this claim?');" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Footer -->
            <div class="page-footer">
                <p>Claim Management System &copy; 2023 | <a href="Contact.aspx">Contact Support</a></p>
            </div>
        </div>
    </form>

    <script>
        // Handle document viewing and claim actions
        document.addEventListener('DOMContentLoaded', function () {
            // Document view functionality
            const documentLinks = document.querySelectorAll('.document-link');
            documentLinks.forEach(link => {
                link.addEventListener('click', function (e) {
                    e.preventDefault();
                    const documentName = this.closest('.document-item').querySelector('.document-name').textContent;
                    alert(`Opening document: ${documentName}\n\nThis would typically open the actual document file in a new window or preview.`);
                });
            });

            // Add loading states for action buttons
            const actionButtons = document.querySelectorAll('.btn');
            actionButtons.forEach(button => {
                button.addEventListener('click', function (e) {
                    if (this.disabled) return;

                    const originalText = this.textContent;
                    this.innerHTML = '⏳ Processing...';
                    this.disabled = true;

                    // Simulate API call delay
                    setTimeout(() => {
                        if (this.disabled) {
                            this.innerHTML = originalText;
                            this.disabled = false;
                        }
                    }, 2000);
                });
            });

            // Add claim card animations
            const claimCards = document.querySelectorAll('.claim-card');
            claimCards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.1}s`;
                card.style.animation = 'fadeInUp 0.6s ease-out forwards';
            });
        });

        // CSS Animation
        const style = document.createElement('style');
        style.textContent = `
            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(20px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
        `;
        document.head.appendChild(style);
    </script>
</body>
</html>