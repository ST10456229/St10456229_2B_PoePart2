<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="PoeP2_4._0.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login</title>
    <style>
        /* Apply a soft background and center the content vertically and horizontally */
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh; /* Full viewport height */
            margin: 0;
            padding: 20px;
        }

        /* Container for the login form - the "card" */
        .login-container {
            width: 100%;
            max-width: 450px; /* Slightly wider for role selection */
            background-color: white;
            border-radius: 12px; /* More rounded corners */
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2); /* Deeper shadow for more depth */
            overflow: hidden; /* For rounded corners */
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .login-container:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.25);
        }

        /* Header with gradient */
        .login-header {
            background: linear-gradient(135deg, #007bff 0%, #0056b3 100%);
            color: white;
            padding: 25px 30px;
            text-align: center;
        }

        .login-header h2 {
            margin: 0;
            font-weight: 600;
            font-size: 1.8em;
        }

        .login-header p {
            margin: 8px 0 0;
            opacity: 0.9;
            font-size: 0.95em;
        }

        /* Form body */
        .login-body {
            padding: 30px;
        }

        /* Role selection styling */
        .role-selection {
            margin-bottom: 25px;
        }

        .role-selection h3 {
            color: #343a40;
            margin-bottom: 15px;
            font-size: 1.1em;
            font-weight: 600;
        }

        .role-options {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .role-option {
            flex: 1;
            min-width: 120px;
            text-align: center;
            padding: 12px 10px;
            background-color: #f8f9fa;
            border: 2px solid #e9ecef;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .role-option:hover {
            background-color: #e9ecef;
        }

        .role-option.selected {
            background-color: #007bff;
            color: white;
            border-color: #007bff;
        }

        .role-icon {
            font-size: 1.5em;
            margin-bottom: 5px;
            display: block;
        }

        /* Grouping for label and input */
        .form-group {
            margin-bottom: 20px;
            position: relative;
        }

        /* Style for all ASP.NET Labels */
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #495057;
            font-size: 0.95em;
        }

        /* Style for all ASP.NET TextBoxes (using CssClass="form-control") */
        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ced4da;
            border-radius: 6px;
            box-sizing: border-box; /* Important for padding/width calculation */
            transition: border-color 0.2s, box-shadow 0.2s;
            font-size: 1em;
            padding-right: 45px; /* Space for the eye icon */
        }

        .form-control:focus {
            border-color: #007bff;
            box-shadow: 0 0 0 0.2rem rgba(0, 123, 255, 0.25); /* Subtle blue glow on focus */
            outline: none;
        }

        /* Password field specific styling */
        .password-container {
            position: relative;
        }

        .toggle-password {
            position: absolute;
            right: 12px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: #6c757d;
            cursor: pointer;
            font-size: 1.2em;
            padding: 5px;
            border-radius: 4px;
            transition: background-color 0.2s;
        }

        .toggle-password:hover {
            background-color: #f0f0f0;
        }

        /* Forgot password link */
        .forgot-password {
            text-align: right;
            margin-top: 8px;
        }

        .forgot-password a {
            color: #007bff;
            text-decoration: none;
            font-size: 0.9em;
            transition: color 0.2s;
        }

        .forgot-password a:hover {
            color: #0056b3;
            text-decoration: underline;
        }

        /* Style for the Submit Button (using CssClass="btn btn-primary") */
        .btn-primary {
            display: block; /* Make the button full width */
            width: 100%;
            padding: 14px;
            margin-top: 10px;
            background: linear-gradient(135deg, #28a745 0%, #1e7e34 100%);
            border: none;
            border-radius: 6px;
            color: white;
            font-size: 1.1em;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 6px rgba(40, 167, 69, 0.2);
        }

        .btn-primary:hover {
            background: linear-gradient(135deg, #218838 0%, #1c7430 100%);
            box-shadow: 0 6px 8px rgba(40, 167, 69, 0.3);
            transform: translateY(-2px);
        }

        .btn-primary:active {
            transform: translateY(0);
        }

        /* Style for Error Label */
        #lblError {
            display: block;
            text-align: center;
            margin-bottom: 20px;
            padding: 12px;
            background-color: #f8d7da; /* Light red background for errors */
            border: 1px solid #f5c6cb;
            border-radius: 6px;
            color: #721c24; /* Darker red text */
            font-weight: 500;
        }

        /* Footer with additional options */
        .login-footer {
            text-align: center;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid #e9ecef;
            color: #6c757d;
            font-size: 0.9em;
        }

        .login-footer a {
            color: #007bff;
            text-decoration: none;
        }

        .login-footer a:hover {
            text-decoration: underline;
        }

        /* Modal styles for forgot password */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.5);
            z-index: 1000;
            justify-content: center;
            align-items: center;
        }

        .modal-content {
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            width: 90%;
            max-width: 400px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }

        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .modal-header h3 {
            margin: 0;
            color: #007bff;
        }

        .close-modal {
            background: none;
            border: none;
            font-size: 1.5em;
            cursor: pointer;
            color: #6c757d;
        }

        .modal-footer {
            margin-top: 20px;
            text-align: right;
        }

        .btn-secondary {
            padding: 10px 20px;
            background-color: #6c757d;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-right: 10px;
        }

        .btn-secondary:hover {
            background-color: #5a6268;
        }

        /* Success message styling */
        .success-message {
            background-color: #d4edda;
            border: 1px solid #c3e6cb;
            color: #155724;
            padding: 12px;
            border-radius: 6px;
            margin-top: 15px;
            display: none;
        }

        /* Responsive adjustments */
        @media (max-width: 480px) {
            .login-container {
                max-width: 100%;
            }
            
            .login-body {
                padding: 25px 20px;
            }
            
            .role-options {
                flex-direction: column;
            }
            
            .modal-content {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <div class="login-header">
                <h2>Claim Management System</h2>
                <p>Sign in to access your account</p>
            </div>
            
            <div class="login-body">
                <asp:Label ID="lblError" runat="server" ForeColor="Red" EnableViewState="false" />
                
                <!-- Role Selection -->
                <div class="role-selection">
                    <h3>Select Your Role</h3>
                    <div class="role-options">
                        <div class="role-option selected" data-role="lecturer">
                            <span class="role-icon">👨‍🏫</span>
                            <span>Lecturer</span>
                        </div>
                        <div class="role-option" data-role="coordinator">
                            <span class="role-icon">👨‍💼</span>
                            <span>Coordinator</span>
                        </div>
                        <div class="role-option" data-role="finance">
                            <span class="role-icon">👩‍💻</span>
                            <span>Finance</span>
                        </div>
                    </div>
                    <asp:HiddenField ID="hdnSelectedRole" runat="server" Value="lecturer" />
                </div>
                
                <div class="form-group">
                    <asp:Label ID="Label1" runat="server" Text="Username"></asp:Label>
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter your username" />
                </div>

                <div class="form-group">
                    <asp:Label ID="Label2" runat="server" Text="Password"></asp:Label>
                    <div class="password-container">
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter your password" />
                        <button type="button" class="toggle-password" id="togglePasswordBtn">👁️</button>
                    </div>
                    <div class="forgot-password">
                        <a href="#" id="forgotPasswordLink">Forgot Password?</a>
                    </div>
                </div>

                <asp:Button ID="btnLogin" runat="server" Text="Log In" OnClick="btnLogin_Click" CssClass="btn btn-primary" />
                
                <div class="login-footer">
                    <p>Need help? <a href="Contact.aspx">Contact Support</a></p>
                </div>
            </div>
        </div>
    </form>

    <!-- Forgot Password Modal -->
    <div class="modal" id="forgotPasswordModal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Reset Your Password</h3>
                <button class="close-modal" id="closeModal">&times;</button>
            </div>
            <p>Enter your username or email address and we'll send you instructions to reset your password.</p>
            <div class="form-group">
                <label for="resetEmail">Username or Email</label>
                <input type="text" id="resetEmail" class="form-control" placeholder="Enter your username or email" />
            </div>
            <div id="resetSuccessMessage" class="success-message">
                Password reset instructions have been sent to your email.
            </div>
            <div class="modal-footer">
                <button class="btn-secondary" id="cancelReset">Cancel</button>
                <button type="button" id="btnSendReset" class="btn-primary">Send Reset Link</button>
            </div>
        </div>
    </div>

    <script>
        // Role selection functionality
        document.querySelectorAll('.role-option').forEach(option => {
            option.addEventListener('click', function () {
                // Remove selected class from all options
                document.querySelectorAll('.role-option').forEach(opt => {
                    opt.classList.remove('selected');
                });

                // Add selected class to clicked option
                this.classList.add('selected');

                // Update hidden field with selected role
                document.getElementById('<%= hdnSelectedRole.ClientID %>').value = this.getAttribute('data-role');
            });
        });

        // Password visibility toggle
        const togglePasswordBtn = document.getElementById('togglePasswordBtn');
        const passwordField = document.getElementById('<%= txtPassword.ClientID %>');

        togglePasswordBtn.addEventListener('click', function () {
            if (passwordField.type === 'password') {
                passwordField.type = 'text';
                togglePasswordBtn.textContent = '🔒';
                togglePasswordBtn.setAttribute('title', 'Hide password');
            } else {
                passwordField.type = 'password';
                togglePasswordBtn.textContent = '👁️';
                togglePasswordBtn.setAttribute('title', 'Show password');
            }
        });

        // Forgot password modal functionality
        const forgotPasswordLink = document.getElementById('forgotPasswordLink');
        const forgotPasswordModal = document.getElementById('forgotPasswordModal');
        const closeModal = document.getElementById('closeModal');
        const cancelReset = document.getElementById('cancelReset');
        const btnSendReset = document.getElementById('btnSendReset');
        const resetSuccessMessage = document.getElementById('resetSuccessMessage');

        forgotPasswordLink.addEventListener('click', function (e) {
            e.preventDefault();
            forgotPasswordModal.style.display = 'flex';
            resetSuccessMessage.style.display = 'none';
        });

        closeModal.addEventListener('click', function () {
            forgotPasswordModal.style.display = 'none';
        });

        cancelReset.addEventListener('click', function () {
            forgotPasswordModal.style.display = 'none';
        });

        // Send reset link functionality
        btnSendReset.addEventListener('click', function () {
            const email = document.getElementById('resetEmail').value;

            if (!email) {
                alert('Please enter your username or email address.');
                return;
            }

            // Show success message
            resetSuccessMessage.style.display = 'block';

            // Reset form and close modal after delay
            setTimeout(function () {
                document.getElementById('resetEmail').value = '';
                forgotPasswordModal.style.display = 'none';
            }, 3000);
        });

        // Close modal when clicking outside the content
        window.addEventListener('click', function (e) {
            if (e.target === forgotPasswordModal) {
                forgotPasswordModal.style.display = 'none';
            }
        });

        // Add focus effects programmatically
        document.addEventListener('DOMContentLoaded', function () {
            const inputs = document.querySelectorAll('.form-control');
            inputs.forEach(input => {
                input.addEventListener('focus', function () {
                    this.parentElement.classList.add('focused');
                });

                input.addEventListener('blur', function () {
                    this.parentElement.classList.remove('focused');
                });
            });
        });
    </script>
</body>
</html>