<%@ Page Title="About" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="PoeP2_4._0.About" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        /* About Page Styling */
        .about-hero {
            background: linear-gradient(135deg, #007bff 0%, #0056b3 100%);
            color: white;
            padding: 60px 20px;
            text-align: center;
            border-radius: 8px;
            margin-bottom: 40px;
        }
        .about-hero h1 {
            font-size: 2.8em;
            margin-bottom: 20px;
            font-weight: 700;
        }
        .about-hero p {
            font-size: 1.3em;
            max-width: 800px;
            margin: 0 auto;
            line-height: 1.6;
        }
        .about-content {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }
        .section {
            margin-bottom: 50px;
            padding: 30px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }
        .section h2 {
            color: #007bff;
            border-bottom: 2px solid #f0f0f0;
            padding-bottom: 15px;
            margin-bottom: 25px;
            font-size: 1.8em;
        }
        .section p {
            line-height: 1.7;
            color: #555;
            margin-bottom: 20px;
        }
        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
            margin-top: 30px;
        }
        .feature-card {
            background: #f8f9fa;
            padding: 25px;
            border-radius: 8px;
            border-left: 4px solid #28a745;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .feature-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 15px rgba(0,0,0,0.1);
        }
        .feature-card h3 {
            color: #007bff;
            margin-bottom: 15px;
            font-size: 1.3em;
        }
        .feature-card p {
            color: #666;
            line-height: 1.6;
        }
        .stats-container {
            display: flex;
            justify-content: space-around;
            flex-wrap: wrap;
            margin: 40px 0;
            text-align: center;
        }
        .stat-item {
            padding: 20px;
            flex: 1;
            min-width: 200px;
        }
        .stat-number {
            font-size: 2.5em;
            font-weight: 700;
            color: #007bff;
            display: block;
        }
        .stat-label {
            color: #666;
            font-size: 1.1em;
        }
        .process-steps {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            margin-top: 30px;
        }
        .step {
            flex: 1;
            min-width: 200px;
            text-align: center;
            padding: 20px;
            margin: 10px;
            position: relative;
        }
        .step-number {
            width: 40px;
            height: 40px;
            background: #007bff;
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            font-weight: bold;
        }
        .step h4 {
            color: #007bff;
            margin-bottom: 10px;
        }
        .cta-section {
            text-align: center;
            padding: 40px;
            background: #f8f9fa;
            border-radius: 8px;
            margin-top: 40px;
        }
        .btn-custom {
            background-color: #28a745;
            color: white;
            padding: 12px 30px;
            border-radius: 4px;
            text-decoration: none;
            font-weight: 600;
            display: inline-block;
            margin-top: 20px;
            transition: background-color 0.3s;
        }
        .btn-custom:hover {
            background-color: #1e7e34;
            color: white;
            text-decoration: none;
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .about-hero h1 {
                font-size: 2.2em;
            }
            .about-hero p {
                font-size: 1.1em;
            }
            .stats-container {
                flex-direction: column;
            }
            .stat-item {
                margin-bottom: 20px;
            }
            .process-steps {
                flex-direction: column;
            }
            .step {
                margin-bottom: 20px;
            }
        }
    </style>

    <div class="about-content">
        <div class="about-hero">
            <h1>About the Monthly Claims Management System</h1>
            <p>A comprehensive digital solution designed to streamline the entire claims process for academic institutions</p>
        </div>

        <div class="section">
            <h2>What is the Monthly Claims Management System?</h2>
            <p>The Monthly Claims Management System is a specialized digital platform developed to simplify and
                automate the process of submitting, reviewing, approving, and tracking financial claims within academic institutions. 
                It serves as a centralized hub where lecturers and academic staff can efficiently manage their monthly expense claims.</p>
            
            <p>Our system eliminates the traditional paper-based approach, reducing processing time from weeks to just days 
                while providing complete transparency throughout the entire claims lifecycle. Whether you're submitting teaching materials reimbursement, 
                conference attendance costs, or research-related expenses, our platform ensures a smooth, efficient, and transparent process.</p>
        </div>

        <div class="section">
            <h2>Key Features & Benefits</h2>
            <div class="features-grid">
                <div class="feature-card">
                    <h3>Streamlined Submission</h3>
                    <p>Lecturers can easily submit claims with supporting documents through an intuitive interface, reducing paperwork and submission errors.</p>
                </div>
                <div class="feature-card">
                    <h3>Automated Workflow</h3>
                    <p>Claims are automatically routed to the appropriate coordinators based on predefined rules, ensuring timely review and approval.</p>
                </div>
                <div class="feature-card">
                    <h3>Real-Time Tracking</h3>
                    <p>Track your claim status in real-time with detailed visibility into each stage of the approval process.</p>
                </div>
                <div class="feature-card">
                    <h3>Digital Documentation</h3>
                    <p>Upload and store all supporting documents securely in digital format, eliminating physical paperwork and improving record keeping.</p>
                </div>
                <div class="feature-card">
                    <h3>Transparent Process</h3>
                    <p>Complete visibility into claim status, reviewer comments, and approval timelines for all stakeholders.</p>
                </div>
                <div class="feature-card">
                    <h3>Compliance & Reporting</h3>
                    <p>Built-in compliance checks and comprehensive reporting capabilities for institutional financial management.</p>
                </div>
            </div>
        </div>

        <div class="section">
            <h2>How It Works</h2>
            <div class="process-steps">
                <div class="step">
                    <div class="step-number">1</div>
                    <h4>Submit Claim</h4>
                    <p>Lecturers complete digital claim forms and upload supporting documents</p>
                </div>
                <div class="step">
                    <div class="step-number">2</div>
                    <h4>Automated Routing</h4>
                    <p>System routes claims to appropriate programme coordinators based on predefined rules</p>
                </div>
                <div class="step">
                    <div class="step-number">3</div>
                    <h4>Review & Verification</h4>
                    <p>Coordinators review claims, verify details, and approve or request additional information</p>
                </div>
                <div class="step">
                    <div class="step-number">4</div>
                    <h4>Final Approval</h4>
                    <p>Finance department conducts final review and processes payment</p>
                </div>
                <div class="step">
                    <div class="step-number">5</div>
                    <h4>Settlement & Notification</h4>
                    <p>Payment is processed and all parties are notified of claim settlement</p>
                </div>
            </div>
        </div>

        <div class="section">
            <h2>System Impact</h2>
            <div class="stats-container">
                <div class="stat-item">
                    <span class="stat-number">75%</span>
                    <span class="stat-label">Reduction in Processing Time</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number">95%</span>
                    <span class="stat-label">User Satisfaction Rate</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number">60%</span>
                    <span class="stat-label">Decrease in Paper Usage</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number">100%</span>
                    <span class="stat-label">Transparency in Process</span>
                </div>
            </div>
        </div>

        <div class="cta-section">
            <h2>Ready to Get Started?</h2>
            <p>Join the growing number of academic institutions that have transformed their claims management process with our system.</p>
            <a href="Login.aspx" class="btn-custom">Access the System Now</a>
        </div>
    </div>
</asp:Content>