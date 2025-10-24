<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LecturerInfoPage.aspx.cs" Inherits="PoeP2_4._0.LecturerInfoPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Personal Information</title>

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
        .info-container {
            width: 100%;
            max-width: 600px;
            background: white;
            border-radius: 16px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }

        /* Header Section */
        .page-header {
            background: linear-gradient(135deg, #007bff 0%, #0056b3 100%);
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
            font-size: 2.2em;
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

        .status-info {
            background: #d1ecf1;
            color: #0c5460;
            border: 1px solid #bee5eb;
        }

        /* Form Groups */
        .form-group {
            margin-bottom: 28px;
            display: flex;
            flex-direction: column;
        }

        .form-group label {
            font-weight: 600;
            margin-bottom: 10px;
            color: #2c3e50;
            font-size: 0.95em;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .required::after {
            content: "*";
            color: #dc3545;
            margin-left: 4px;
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
            font-family: inherit;
        }

        .form-control:focus {
            outline: none;
            border-color: #007bff;
            box-shadow: 0 0 0 3px rgba(0, 123, 255, 0.1);
        }

        .form-control:read-only {
            background: #f8f9fa;
            color: #6c757d;
            border-color: #e9ecef;
            cursor: not-allowed;
        }

        .form-control:read-only:focus {
            border-color: #e9ecef;
            box-shadow: none;
        }

        /* Input Icons */
        .input-icon {
            color: #6c757d;
            font-size: 1.1em;
        }

        /* Submit Button */
        .form-actions {
            margin-top: 40px;
            text-align: center;
            padding-top: 30px;
            border-top: 1px solid #e1e5e9;
        }

        .btn-primary {
            background: linear-gradient(135deg, #007bff 0%, #0056b3 100%);
            color: white;
            border: none;
            padding: 16px 40px;
            border-radius: 10px;
            font-size: 1.2em;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 8px 25px rgba(0, 123, 255, 0.3);
            min-width: 200px;
            position: relative;
            overflow: hidden;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 30px rgba(0, 123, 255, 0.4);
        }

        .btn-primary:active {
            transform: translateY(0);
        }

        .btn-primary::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.5s;
        }

        .btn-primary:hover::before {
            left: 100%;
        }

        /* Footer */
        .page-footer {
            background: #f8f9fa;
            padding: 24px 40px;
            text-align: center;
            color: #6c757d;
            border-top: 1px solid #e9ecef;
            font-size: 0.9em;
        }

        .page-footer a {
            color: #007bff;
            text-decoration: none;
        }

        .page-footer a:hover {
            text-decoration: underline;
        }

        /* Profile Section */
        .profile-section {
            text-align: center;
            margin-bottom: 30px;
        }

        .profile-avatar {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #007bff 0%, #0056b3 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 16px;
            color: white;
            font-size: 2em;
            font-weight: 300;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            body {
                padding: 10px;
            }

            .info-container {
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
                font-size: 1.9em;
            }

            .back-btn {
                margin-top: 16px;
            }

            .form-content {
                padding: 30px 20px;
            }

            .btn-primary {
                min-width: 100%;
                padding: 14px 24px;
            }
        }

        @media (max-width: 480px) {
            .page-header h1 {
                font-size: 1.7em;
            }

            .profile-avatar {
                width: 70px;
                height: 70px;
                font-size: 1.7em;
            }

            .btn-primary {
                font-size: 1.1em;
                padding: 12px 20px;
            }
        }

        /* Animation for successful update */
        @keyframes successPulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.02); }
            100% { transform: scale(1); }
        }

        .success-animation {
            animation: successPulse 0.6s ease-in-out;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="info-container">
            <!-- Header -->
            <div class="page-header">
                <div class="header-content">
                    <div class="header-text">
                        <h1>Personal Information</h1>
                        <p>Update your personal details and contact information</p>
                    </div>
                    <a href="LecturerPage.aspx" class="back-btn">
                        ← Back to Dashboard
                    </a>
                </div>
            </div>

            <!-- Form Content -->
            <div class="form-content">
                <!-- Profile Avatar -->
                <div class="profile-section">
                    <div class="profile-avatar">
                        👤
                    </div>
                </div>

                <!-- Status Messages -->
                <asp:Label ID="lblStatus" runat="server" EnableViewState="false" 
                    CssClass="status-message status-success" Visible="false" />

                <!-- Staff ID (Read Only) -->
                <div class="form-group">
                    <asp:Label Text="Staff ID" runat="server">
                        <span class="input-icon">🆔</span> Staff ID
                    </asp:Label>
                    <asp:TextBox ID="txtStaffID" runat="server" CssClass="form-control" ReadOnly="true" 
                        placeholder="Your staff identification number" />
                </div>

                <!-- Full Name -->
                <div class="form-group">
                    <asp:Label Text="Full Name" runat="server" CssClass="required">
                        <span class="input-icon">👤</span> Full Name
                    </asp:Label>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" Required="true" 
                        placeholder="Enter your full name" />
                </div>

                <!-- Email Address -->
                <div class="form-group">
                    <asp:Label Text="Email Address" runat="server" CssClass="required">
                        <span class="input-icon">📧</span> Email Address
                    </asp:Label>
                    <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control" 
                        Required="true" placeholder="your.email@university.edu" />
                </div>

                <!-- Department -->
                <div class="form-group">
                    <asp:Label Text="Department" runat="server">
                        <span class="input-icon">🏫</span> Department
                    </asp:Label>
                    <asp:TextBox ID="txtDepartment" runat="server" CssClass="form-control" 
                        placeholder="Your department or faculty" />
                </div>

                <!-- Submit Button -->
                <div class="form-actions">
                    <asp:Button ID="btnUpdate" runat="server" Text="Save Changes" 
                        OnClick="btnUpdate_Click" CssClass="btn-primary" />
                </div>
            </div>

            <!-- Footer -->
            <div class="page-footer">
                <p>Claim Management System &copy; 2023 | <a href="Contact.aspx">Contact Support</a></p>
            </div>
        </div>
    </form>

    <script>
        // Handle status message display and animations
        document.addEventListener('DOMContentLoaded', function() {
            const statusLabel = document.getElementById('<%= lblStatus.ClientID %>');
            const updateButton = document.getElementById('<%= btnUpdate.ClientID %>');
            const form = document.getElementById('form1');

            // Show status message if it has content
            if (statusLabel && statusLabel.textContent.trim() !== '') {
                statusLabel.style.display = 'block';
                
                // Add success animation if it's a success message
                if (statusLabel.classList.contains('status-success')) {
                    statusLabel.classList.add('success-animation');
                    setTimeout(() => {
                        statusLabel.classList.remove('success-animation');
                    }, 600);
                }
            }

            // Add loading state to button
            if (updateButton && form) {
                form.addEventListener('submit', function() {
                    updateButton.disabled = true;
                    updateButton.innerHTML = 'Saving...';
                    updateButton.style.opacity = '0.8';
                });
            }

            // Add real-time validation indicators
            const requiredFields = form.querySelectorAll('[required]');
            requiredFields.forEach(field => {
                field.addEventListener('blur', function() {
                    if (this.value.trim() === '') {
                        this.style.borderColor = '#dc3545';
                    } else {
                        this.style.borderColor = '#28a745';
                    }
                });

                field.addEventListener('input', function() {
                    if (this.value.trim() !== '') {
                        this.style.borderColor = '#007bff';
                    }
                });
            });
        });
    </script>
</body>
</html>