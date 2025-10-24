<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TrackClaim.aspx.cs" Inherits="PoeP2_4._0.TrackClaim" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Track My Claims</title>
    
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f7f6; /* Light gray background */
            margin: 0;
            padding: 30px;
            display: flex;
            justify-content: center;
        }

        /* Main Container for the claim list */
        .tracking-container {
            width: 100%;
            max-width: 1000px;
            padding: 25px;
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
        }

        h2 {
            color: #17a2b8; /* Info Blue for tracking/info */
            border-bottom: 2px solid #e9ecef;
            padding-bottom: 10px;
            margin-bottom: 30px;
            text-align: center;
            font-weight: 300;
        }

        /* Styling for the ASP.NET GridView */
        .table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        /* Table Header */
        .table th {
            background-color: #343a40; /* Dark header background */
            color: white;
            padding: 12px 15px;
            text-align: left;
            font-weight: 600;
            border: 1px solid #dee2e6;
        }

        /* Table Body Rows */
        .table td {
            padding: 12px 15px;
            border: 1px solid #dee2e6;
            vertical-align: middle;
        }

        /* Striped Rows (alternating colors for readability) */
        .table-striped > tbody > tr:nth-of-type(odd) {
            background-color: #f8f8f8; /* Very light stripe */
        }

        /* Total Amount column styling */
        .table td:nth-child(3) {
            font-weight: bold;
            color: #28a745; /* Green for money */
        }

        /* Status Display Styling */
        #gvClaims .status-label {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-weight: bold;
            font-size: 0.9em;
            text-transform: uppercase;
            min-width: 100px; /* Ensures buttons have similar size */
            text-align: center;
        }

        /* --- Custom Status Colors (You need to set the CssClass in the code-behind!) --- */
        /* In your TrackClaim.aspx.cs, you must check Eval("Status") and set the Label's CssClass based on the value. */
        
        /* Example Status: PENDING */
        .status-pending {
            background-color: #ffc107; /* Yellow */
            color: #333;
        }

        /* Example Status: VERIFIED (Coordinator Approved) */
        .status-verified {
            background-color: #17a2b8; /* Blue/Teal */
            color: white;
        }

        /* Example Status: APPROVED (Manager Approved) */
        .status-approved {
            background-color: #28aa46; /* Green */
            color: white;
        }

        /* Example Status: REJECTED / DENIED */
        .status-rejected {
            background-color: #dc3545; /* Red */
            color: white;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="tracking-container">
            <h2>My Claim Status</h2>
            <asp:GridView ID="gvClaims" runat="server" AutoGenerateColumns="False" CssClass="table table-striped"
                DataKeyNames="ClaimID">
                <Columns>
                    <asp:BoundField DataField="ClaimID" HeaderText="ID" />
                    <asp:BoundField DataField="DateSubmitted" HeaderText="Date" DataFormatString="{0:d}" />
                    <asp:BoundField DataField="TotalAmount" HeaderText="Amount" DataFormatString="{0:C}" />
                    
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <asp:Label ID="lblStatusDisplay" runat="server" 
                                Text='<%# Eval("Status") %>' 
                                CssClass='<%# GetStatusCssClass(Eval("Status")) %>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                    
                    <asp:BoundField DataField="LastUpdated" HeaderText="Last Update" DataFormatString="{0:g}" />
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>