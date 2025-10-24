<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="PoeP2_4._0._Default" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        /* Additional styles for the Home Page */
        .jumbotron {
            background-color: white;
            padding: 40px;
            margin-bottom: 30px;
            border-radius: 8px;
            text-align: center;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
        }
        .jumbotron h1 {
            color: #007bff;
            font-size: 2.5em;
        }
        .lead {
            font-size: 1.2em;
            margin-bottom: 25px;
        }
        .btn-primary {
            background-color: #28a745; /* Green for main action */
            border-color: #28a745;
        }
        .btn-primary:hover {
            background-color: #1e7e34;
        }
        .features {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
        }
        .col-md-4 {
            flex: 1;
            padding: 15px;
            border: 1px solid #eee;
            border-radius: 4px;
            margin: 0 10px;
            transition: all 0.3s ease;
            box-shadow: 0 2px 4px rgba(0,0,0,0.05);
        }
        /* Fix for .btn-default used on feature links to make them more visible */
        .btn-default {
            color: #007bff;
            border: 1px solid #007bff;
            background-color: transparent;
        }
        .btn-default:hover {
            background-color: #f0f8ff;
        }
        
        /* Responsive improvements */
        @media (max-width: 992px) {
            .jumbotron h1 {
                font-size: 2.2em;
            }
            .lead {
                font-size: 1.1em;
            }
            .features {
                flex-direction: column;
            }
            .col-md-4 {
                margin: 10px 0;
                flex: none;
                width: 100%;
            }
        }
        
        @media (max-width: 768px) {
            .jumbotron {
                padding: 30px 20px;
            }
            .jumbotron h1 {
                font-size: 1.8em;
            }
            .lead {
                font-size: 1em;
            }
            .btn-lg {
                padding: 10px 20px;
                font-size: 1em;
            }
        }
        
        @media (max-width: 576px) {
            .jumbotron {
                padding: 20px 15px;
            }
            .jumbotron h1 {
                font-size: 1.6em;
            }
            .lead {
                font-size: 0.95em;
            }
        }
        
        /* Hover effects for better interactivity */
        .col-md-4:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 12px rgba(0,0,0,0.1);
        }
        
        /* Improved button styling */
        .btn {
            transition: all 0.3s ease;
            font-weight: 500;
        }
        
        /* Better spacing for mobile */
        body {
            padding-top: 20px;
            padding-bottom: 20px;
        }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="jumbotron">
        <h1>Welcome to the Claim Management System</h1>
        <p class="lead">Simplifying claim submissions, verification, and settlement for all academic staff.</p>
        <p>
            <a href="Login.aspx" class="btn btn-primary btn-lg">Get Started / Login &raquo;</a>
        </p>
    </div>

    <div class="row features">
        <div class="col-md-4">
            <h2>For Lecturers</h2>
            <p>Easily submit claims with supporting documents and track their status transparently until settlement.</p>
            <p><a class="btn btn-default" href="ClaimPage.aspx">Submit a Claim &raquo;</a></p>
        </div>
        <div class="col-md-4">
            <h2>For Coordinators</h2>
            <p>Verify pending claims quickly and efficiently through a clear, organized approval interface.</p>
            <p><a class="btn btn-default" href="ProgrammeCoordinatorPage.aspx">Review Claims &raquo;</a></p>
        </div>
        <div class="col-md-4">
            <h2>Reliable Tracking</h2>
            <p>The system provides consistent, real-time updates on your claim status at every stage of the approval process.</p>
            <p><a class="btn btn-default" href="TrackClaim.aspx">View Status Flow &raquo;</a></p>
        </div>
    </div>
</asp:Content>