<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ClaimPage.aspx.cs" Inherits="PoeP2_4._0.ClaimPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Submit New Claim</title>
    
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

        /* Main Form Container */
        .claim-form-container {
            width: 100%;
            max-width: 800px;
            background: white;
            border-radius: 16px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }

        /* Header Section */
        .page-header {
            background: linear-gradient(135deg, #28a745 0%, #1e7e34 100%);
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
            font-size: 2.5em;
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

        /* Form Content */
        .form-content {
            padding: 40px;
        }

        /* Status Messages */
        .status-message {
            padding: 16px 20px;
            border-radius: 8px;
            margin-bottom: 24px;
            font-weight: 500;
            text-align: center;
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

        .status-warning {
            background: #fff3cd;
            color: #856404;
            border: 1px solid #ffeaa7;
        }

        /* Fieldset Styling */
        fieldset {
            border: 1px solid #e1e5e9;
            padding: 30px;
            margin-bottom: 30px;
            border-radius: 12px;
            background: #fafbfc;
            transition: all 0.3s ease;
        }

        fieldset:hover {
            border-color: #28a745;
            box-shadow: 0 4px 12px rgba(40, 167, 69, 0.1);
        }

        legend {
            font-weight: 600;
            color: #2c3e50;
            padding: 0 16px;
            font-size: 1.2em;
            background: white;
            border-radius: 20px;
            border: 1px solid #e1e5e9;
        }

        /* Form Groups */
        .form-group {
            margin-bottom: 24px;
            display: flex;
            flex-direction: column;
        }

        .form-group label {
            font-weight: 600;
            margin-bottom: 8px;
            color: #2c3e50;
            font-size: 0.95em;
        }

        /* Input Controls */
        .form-control {
            width: 100%;
            padding: 14px 16px;
            border: 2px solid #e1e5e9;
            border-radius: 8px;
            font-size: 1em;
            transition: all 0.3s ease;
            background: white;
        }

        .form-control:focus {
            outline: none;
            border-color: #28a745;
            box-shadow: 0 0 0 3px rgba(40, 167, 69, 0.1);
        }

        textarea.form-control {
            resize: vertical;
            min-height: 100px;
            line-height: 1.5;
        }

        /* Read-only rate display */
        .form-control-static {
            background: #f8f9fa;
            color: #6c757d;
            font-weight: 600;
            border: 2px solid #e9ecef;
            cursor: not-allowed;
        }

        /* Total Claim Amount */
        .claim-total {
            font-weight: 700;
            color: #28a745;
            font-size: 2em;
            padding: 16px 0;
            text-align: center;
            background: linear-gradient(135deg, #f8fff9 0%, #e8f5e8 100%);
            border-radius: 8px;
            border: 2px dashed #28a745;
            margin: 16px 0;
        }

        /* Document Upload Section */
        .upload-section {
            background: white;
            border: 2px dashed #dee2e6;
            border-radius: 12px;
            padding: 24px;
            text-align: center;
            transition: all 0.3s ease;
        }

        .upload-section:hover {
            border-color: #28a745;
            background: #f8fff9;
        }

        .upload-controls {
            display: flex;
            gap: 12px;
            align-items: center;
            justify-content: center;
            margin-bottom: 16px;
        }

        .file-upload {
            flex: 1;
            padding: 12px;
            border: 2px solid #e1e5e9;
            border-radius: 8px;
            background: white;
        }

        .btn-upload {
            background: linear-gradient(135deg, #17a2b8 0%, #138496 100%);
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 8px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            white-space: nowrap;
        }

        .btn-upload:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(23, 162, 184, 0.3);
        }

        .uploaded-files-list {
            margin-top: 20px;
            padding: 20px;
            border: 1px solid #d1ecf1;
            border-radius: 8px;
            background: #d1ecf1;
            color: #0c5460;
        }

        .file-name {
            font-weight: 600;
            color: #0c5460;
        }

        .no-file {
            font-style: italic;
            color: #6c757d;
        }

        /* Action Buttons */
        .form-actions {
            margin-top: 40px;
            text-align: center;
            padding-top: 30px;
            border-top: 1px solid #e1e5e9;
        }

        .btn-submit-claim {
            background: linear-gradient(135deg, #28a745 0%, #1e7e34 100%);
            color: white;
            border: none;
            padding: 18px 48px;
            border-radius: 12px;
            font-size: 1.3em;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 8px 25px rgba(40, 167, 69, 0.3);
            min-width: 300px;
        }

        .btn-submit-claim:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 35px rgba(40, 167, 69, 0.4);
        }

        .btn-submit-claim:active {
            transform: translateY(-1px);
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
            color: #28a745;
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

            .claim-form-container {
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

            .back-btn {
                margin-top: 16px;
            }

            .form-content {
                padding: 24px 20px;
            }

            fieldset {
                padding: 20px;
            }

            .upload-controls {
                flex-direction: column;
            }

            .file-upload {
                width: 100%;
            }

            .btn-submit-claim {
                min-width: 100%;
                padding: 16px 24px;
            }
        }

        @media (max-width: 480px) {
            .page-header h1 {
                font-size: 1.75em;
            }

            .claim-total {
                font-size: 1.5em;
            }

            .btn-submit-claim {
                font-size: 1.1em;
                padding: 14px 20px;
            }
        }

        /* Animation for calculated total */
        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }

        .claim-total.updated {
            animation: pulse 0.5s ease-in-out;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="claim-form-container">
            <!-- Header -->
            <div class="page-header">
                <div class="header-content">
                    <div class="header-text">
                        <h1>Submit New Claim</h1>
                        <p>Complete the form below to submit your expense claim</p>
                    </div>
                    <a href="LecturerPage.aspx" class="back-btn">
                        ← Back to Dashboard
                    </a>
                </div>
            </div>

            <!-- Form Content -->
            <div class="form-content">
                <!-- Status Messages -->
                <asp:Label ID="lblStatus" runat="server" EnableViewState="false" CssClass="status-message status-warning" style="display: none;" />

                <!-- Claim Details Section -->
                <fieldset>
                    <legend>Claim Details</legend>
                    
                    <div class="form-group">
                        <asp:Label Text="Hours Worked:" runat="server" />
                        <asp:TextBox ID="txtHours" runat="server" TextMode="Number" 
                            CssClass="form-control" Required="true" 
                            placeholder="Enter hours worked" min="0" step="0.5" />
                    </div>
                    
                    <div class="form-group">
                        <asp:Label Text="Hourly Rate (£):" runat="server" />
                        <asp:TextBox ID="txtRate" runat="server" ReadOnly="true" 
                            Text="25.00" CssClass="form-control form-control-static" />
                    </div>
                    
                    <div class="form-group">
                        <asp:Label Text="Total Claim Amount:" runat="server" />
                        <asp:Label ID="lblTotalAmount" runat="server" Text="£0.00" 
                            CssClass="claim-total" />
                    </div>
                    
                    <div class="form-group">
                        <asp:Label Text="Additional Notes:" runat="server" />
                        <asp:TextBox ID="txtNotes" runat="server" TextMode="MultiLine" 
                            Rows="4" CssClass="form-control" 
                            placeholder="Add any additional information about your claim..." />
                    </div>
                </fieldset>

                <!-- Supporting Documents Section -->
                <fieldset>
                    <legend>Supporting Documents</legend>
                    
                    <div class="upload-section">
                        <div class="upload-controls">
                            <asp:FileUpload ID="fuDocument" runat="server" CssClass="file-upload" />
                            <asp:Button ID="btnUpload" runat="server" Text="Upload Document" 
                                OnClick="btnUpload_Click" CssClass="btn-upload" />
                        </div>
                        
                        <div class="uploaded-files-list">
                            <asp:Label ID="lblUploadedFile" runat="server" 
                                Text="No file uploaded." CssClass="no-file" />
                            <asp:HiddenField ID="hdnFilePath" runat="server" />
                        </div>
                        
                        <asp:Label ID="lblFileError" runat="server" ForeColor="Red" 
                            CssClass="status-message status-error" style="display: none;" />
                    </div>
                </fieldset>

                <!-- Submit Button -->
                <div class="form-actions">
                    <asp:Button ID="btnSubmitClaim" runat="server" Text="Submit Claim" 
                        OnClick="btnSubmitClaim_Click" CssClass="btn-submit-claim" />
                </div>
            </div>

            <!-- Footer -->
            <div class="page-footer">
                <p>Claim Management System &copy; 2023 | <a href="Contact.aspx">Contact Support</a></p>
            </div>
        </div>
    </form>

    <script>
        // Auto-calculate total amount when hours change
        document.addEventListener('DOMContentLoaded', function () {
            const hoursInput = document.getElementById('<%= txtHours.ClientID %>');
            const totalLabel = document.getElementById('<%= lblTotalAmount.ClientID %>');
            const rate = 25.00; // Fixed hourly rate

            if (hoursInput && totalLabel) {
                hoursInput.addEventListener('input', function() {
                    const hours = parseFloat(this.value) || 0;
                    const total = hours * rate;
                    totalLabel.textContent = '£' + total.toFixed(2);
                    
                    // Add animation
                    totalLabel.classList.add('updated');
                    setTimeout(() => {
                        totalLabel.classList.remove('updated');
                    }, 500);
                });
            }

            // Show/hide status messages
            const statusLabel = document.getElementById('<%= lblStatus.ClientID %>');
            const fileErrorLabel = document.getElementById('<%= lblFileError.ClientID %>');

            if (statusLabel && statusLabel.textContent.trim() !== '') {
                statusLabel.style.display = 'block';
            }

            if (fileErrorLabel && fileErrorLabel.textContent.trim() !== '') {
                fileErrorLabel.style.display = 'block';
            }
        });
    </script>
</body>
</html>