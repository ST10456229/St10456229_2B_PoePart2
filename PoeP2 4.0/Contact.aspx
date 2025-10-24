<%@ Page Title="Contact" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="PoeP2_4._0.Contact" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        /* Contact Page Styling */
        .contact-hero {
            background: linear-gradient(135deg, #28a745 0%, #1e7e34 100%);
            color: white;
            padding: 50px 20px;
            text-align: center;
            border-radius: 8px;
            margin-bottom: 40px;
        }
        .contact-hero h1 {
            font-size: 2.5em;
            margin-bottom: 15px;
            font-weight: 700;
        }
        .contact-hero p {
            font-size: 1.2em;
            max-width: 700px;
            margin: 0 auto;
            line-height: 1.6;
        }
        .contact-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }
        .contact-content {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
            margin-bottom: 50px;
        }
        .contact-info {
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }
        .contact-info h2 {
            color: #007bff;
            border-bottom: 2px solid #f0f0f0;
            padding-bottom: 15px;
            margin-bottom: 25px;
            font-size: 1.8em;
        }
        .contact-details {
            margin-bottom: 30px;
        }
        .contact-item {
            display: flex;
            align-items: flex-start;
            margin-bottom: 25px;
            padding: 15px;
            border-radius: 6px;
            transition: background-color 0.3s ease;
        }
        .contact-item:hover {
            background-color: #f8f9fa;
        }
        .contact-icon {
            width: 50px;
            height: 50px;
            background: #007bff;
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            flex-shrink: 0;
            font-size: 1.2em;
        }
        .contact-text h3 {
            color: #333;
            margin-bottom: 5px;
            font-size: 1.2em;
        }
        .contact-text p {
            color: #666;
            line-height: 1.6;
            margin-bottom: 0;
        }
        .contact-text a {
            color: #007bff;
            text-decoration: none;
        }
        .contact-text a:hover {
            text-decoration: underline;
        }
        .department-contacts {
            margin-top: 30px;
        }
        .department-contacts h3 {
            color: #007bff;
            margin-bottom: 20px;
            font-size: 1.4em;
        }
        .department-list {
            display: grid;
            gap: 15px;
        }
        .department-item {
            padding: 15px;
            background: #f8f9fa;
            border-radius: 6px;
            border-left: 4px solid #28a745;
        }
        .department-item strong {
            color: #333;
            display: block;
            margin-bottom: 5px;
        }
        .department-item a {
            color: #007bff;
            text-decoration: none;
        }
        .department-item a:hover {
            text-decoration: underline;
        }
        .office-hours {
            background: #e7f3ff;
            padding: 20px;
            border-radius: 6px;
            margin-top: 25px;
        }
        .office-hours h4 {
            color: #007bff;
            margin-bottom: 15px;
        }
        .hours-list {
            list-style: none;
            padding: 0;
        }
        .hours-list li {
            padding: 8px 0;
            border-bottom: 1px solid #d1e7ff;
            display: flex;
            justify-content: space-between;
        }
        .hours-list li:last-child {
            border-bottom: none;
        }
        .contact-form-section {
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        }
        .contact-form-section h2 {
            color: #007bff;
            border-bottom: 2px solid #f0f0f0;
            padding-bottom: 15px;
            margin-bottom: 25px;
            font-size: 1.8em;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 500;
        }
        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 1em;
            transition: border-color 0.3s;
        }
        .form-control:focus {
            border-color: #007bff;
            outline: none;
            box-shadow: 0 0 0 2px rgba(0,123,255,0.25);
        }
        textarea.form-control {
            min-height: 120px;
            resize: vertical;
        }
        .btn-submit {
            background-color: #28a745;
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 4px;
            font-size: 1.1em;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s;
            width: 100%;
        }
        .btn-submit:hover {
            background-color: #1e7e34;
        }
        .campus-map {
            margin-top: 40px;
            text-align: center;
        }
        .campus-map h3 {
            color: #007bff;
            margin-bottom: 20px;
            font-size: 1.6em;
        }
        .map-placeholder {
            background: #f8f9fa;
            border: 2px dashed #dee2e6;
            border-radius: 8px;
            padding: 60px 20px;
            color: #6c757d;
        }
        .emergency-contact {
            background: #fff3cd;
            border: 1px solid #ffeaa7;
            border-radius: 6px;
            padding: 20px;
            margin-top: 30px;
            text-align: center;
        }
        .emergency-contact h4 {
            color: #856404;
            margin-bottom: 10px;
        }
        .emergency-contact p {
            color: #856404;
            margin-bottom: 0;
        }
        
        /* Responsive Design */
        @media (max-width: 992px) {
            .contact-content {
                grid-template-columns: 1fr;
                gap: 30px;
            }
            .contact-hero h1 {
                font-size: 2.2em;
            }
            .contact-hero p {
                font-size: 1.1em;
            }
        }
        
        @media (max-width: 768px) {
            .contact-hero {
                padding: 40px 15px;
            }
            .contact-hero h1 {
                font-size: 2em;
            }
            .contact-info, .contact-form-section {
                padding: 20px;
            }
            .contact-item {
                flex-direction: column;
                text-align: center;
            }
            .contact-icon {
                margin-right: 0;
                margin-bottom: 10px;
            }
        }
        
        @media (max-width: 576px) {
            .contact-hero h1 {
                font-size: 1.8em;
            }
            .contact-hero p {
                font-size: 1em;
            }
        }
    </style>

    <div class="contact-container">
        <div class="contact-hero">
            <h1>Contact Us</h1>
            <p>Get in touch with the Claims Management System support team. We're here to help you with any questions or issues.</p>
        </div>

        <div class="contact-content">
            <div class="contact-info">
                <h2>Get In Touch</h2>
                <div class="contact-details">
                    <div class="contact-item">
                        <div class="contact-icon">
                            <i class="fas fa-map-marker-alt"></i>
                        </div>
                        <div class="contact-text">
                            <h3>Our Location</h3>
                            <p>
                                Finance Department Building<br>
                                University Administration Campus<br>
                                123 Education Avenue<br>
                                Academic City, AC 10101
                            </p>
                        </div>
                    </div>
                    
                    <div class="contact-item">
                        <div class="contact-icon">
                            <i class="fas fa-phone"></i>
                        </div>
                        <div class="contact-text">
                            <h3>Phone Numbers</h3>
                            <p>
                                Main Office: <a href="tel:+12345550100">(234) 555-0100</a><br>
                                Support Line: <a href="tel:+12345550101">(234) 555-0101</a><br>
                                Fax: (234) 555-0102
                            </p>
                        </div>
                    </div>
                    
                    <div class="contact-item">
                        <div class="contact-icon">
                            <i class="fas fa-envelope"></i>
                        </div>
                        <div class="contact-text">
                            <h3>Email Addresses</h3>
                            <p>
                                General Inquiries: <a href="mailto:claims@university.edu">claims@university.edu</a><br>
                                Technical Support: <a href="mailto:support@university.edu">support@university.edu</a><br>
                                Finance Department: <a href="mailto:finance@university.edu">finance@university.edu</a>
                            </p>
                        </div>
                    </div>
                </div>

                <div class="office-hours">
                    <h4>Office Hours</h4>
                    <ul class="hours-list">
                        <li><span>Monday - Thursday</span> <span>8:00 AM - 5:00 PM</span></li>
                        <li><span>Friday</span> <span>8:00 AM - 4:00 PM</span></li>
                        <li><span>Saturday</span> <span>9:00 AM - 1:00 PM</span></li>
                        <li><span>Sunday</span> <span>Closed</span></li>
                    </ul>
                </div>

                <div class="emergency-contact">
                    <h4>System Emergency Support</h4>
                    <p>For urgent system issues outside office hours, contact our IT emergency line: <strong><a href="tel:+12345550199">(234) 555-0199</a></strong></p>
                </div>
            </div>

            <div class="contact-form-section">
                <h2>Send Us a Message</h2>
                <form id="contactForm">
                    <div class="form-group">
                        <label for="name">Full Name</label>
                        <input type="text" id="name" class="form-control" placeholder="Enter your full name" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="email">Email Address</label>
                        <input type="email" id="email" class="form-control" placeholder="Enter your email address" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="department">Department</label>
                        <select id="department" class="form-control" required>
                            <option value="">Select your department</option>
                            <option value="lecturer">Academic Staff / Lecturer</option>
                            <option value="coordinator">Programme Coordinator</option>
                            <option value="finance">Finance Department</option>
                            <option value="other">Other</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="subject">Subject</label>
                        <input type="text" id="subject" class="form-control" placeholder="Enter message subject" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="message">Message</label>
                        <textarea id="message" class="form-control" placeholder="Please describe your inquiry in detail..." required></textarea>
                    </div>
                    
                    <button type="submit" class="btn-submit">Send Message</button>
                </form>
            </div>
        </div>

        <div class="department-contacts">
            <h3>Department-Specific Contacts</h3>
            <div class="department-list">
                <div class="department-item">
                    <strong>Claims Submission Support</strong>
                    For assistance with submitting claims or technical issues with the submission process.<br>
                    Email: <a href="mailto:claimssubmission@university.edu">claimssubmission@university.edu</a> | 
                    Phone: <a href="tel:+12345550103">(234) 555-0103</a>
                </div>
                
                <div class="department-item">
                    <strong>Claims Review & Approval</strong>
                    For coordinators with questions about the review and approval process.<br>
                    Email: <a href="mailto:claimsreview@university.edu">claimsreview@university.edu</a> | 
                    Phone: <a href="tel:+12345550104">(234) 555-0104</a>
                </div>
                
                <div class="department-item">
                    <strong>Payment & Settlement Inquiries</strong>
                    For questions about claim payments, settlements, and payment status.<br>
                    Email: <a href="mailto:claimspayments@university.edu">claimspayments@university.edu</a> | 
                    Phone: <a href="tel:+12345550105">(234) 555-0105</a>
                </div>
                
                <div class="department-item">
                    <strong>System Training & Documentation</strong>
                    For training requests, user guides, and system documentation.<br>
                    Email: <a href="mailto:claimstraining@university.edu">claimstraining@university.edu</a> | 
                    Phone: <a href="tel:+12345550106">(234) 555-0106</a>
                </div>
            </div>
        </div>

        <div class="campus-map">
            <h3>Find Us on Campus</h3>
            <div class="map-placeholder">
                <p><i class="fas fa-map" style="font-size: 2em; margin-bottom: 10px;"></i></p>
                <p>Interactive Campus Map</p>
                <p>Finance Department Building - Sector B, Level 2</p>
                <p><small>Parking available in Lot F, adjacent to the Administration Building</small></p>
            </div>
        </div>
    </div>

    <script>
        document.getElementById('contactForm').addEventListener('submit', function(e) {
            e.preventDefault();
            alert('Thank you for your message! We will get back to you within 24 hours.');
            this.reset();
        });
    </script>
</asp:Content>