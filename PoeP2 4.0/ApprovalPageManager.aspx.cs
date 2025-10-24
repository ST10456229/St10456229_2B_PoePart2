using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web.UI.WebControls;

namespace PoeP2_4._0
{
    public partial class ApprovalPageManager : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindVerifiedClaims();
            }
        }

        private void BindVerifiedClaims()
        {
            try
            {
                // Get verified claims data
                var verifiedClaims = GetVerifiedClaims();

                if (verifiedClaims != null && verifiedClaims.Any())
                {
                    gvVerifiedClaims.DataSource = verifiedClaims;
                    lblTotalPending.Text = verifiedClaims.Count.ToString();

                    // Calculate high value claims (> £500)
                    var highValueCount = verifiedClaims.Count(c => c.TotalAmount > 500);
                    lblHighValue.Text = highValueCount.ToString();

                    // Calculate total pending amount
                    var totalAmount = verifiedClaims.Sum(c => c.TotalAmount);
                    lblTotalAmount.Text = $"£{totalAmount}";
                }
                else
                {
                    // Bind empty data source to avoid errors
                    gvVerifiedClaims.DataSource = new List<Claim>();
                    lblTotalPending.Text = "0";
                    lblHighValue.Text = "0";
                    lblTotalAmount.Text = "£0";
                }

                gvVerifiedClaims.DataBind();
            }
            catch (Exception ex)
            {
                // Show error message
                lblStatusMessage.Text = $"Error loading claims: {ex.Message}";
                lblStatusMessage.ForeColor = System.Drawing.Color.Red;

                // Bind empty dataset to prevent further errors
                gvVerifiedClaims.DataSource = new List<Claim>();
                gvVerifiedClaims.DataBind();
            }
        }

        protected void gvVerifiedClaims_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                if (e.CommandName == "Approve")
                {
                    int claimId = Convert.ToInt32(e.CommandArgument);
                    ApproveClaim(claimId);
                }
                else if (e.CommandName == "Reject")
                {
                    int claimId = Convert.ToInt32(e.CommandArgument);
                    RejectClaim(claimId);
                }
            }
            catch (Exception ex)
            {
                lblStatusMessage.Text = $"Error processing request: {ex.Message}";
                lblStatusMessage.ForeColor = System.Drawing.Color.Red;
            }
        }

        private void ApproveClaim(int claimId)
        {
            // Your approval logic here
            // Update database, change status, etc.

            // Show success message
            lblStatusMessage.Text = $"Claim #{claimId} has been approved successfully!";
            lblStatusMessage.ForeColor = System.Drawing.Color.Green;

            // Refresh the grid
            BindVerifiedClaims();
        }

        private void RejectClaim(int claimId)
        {
            // Your rejection logic here

            // Show success message
            lblStatusMessage.Text = $"Claim #{claimId} has been rejected.";
            lblStatusMessage.ForeColor = System.Drawing.Color.Orange;

            // Refresh the grid
            BindVerifiedClaims();
        }

        // Sample data method - replace with your actual data access
        private List<Claim> GetVerifiedClaims()
        {
            return new List<Claim>
            {
                new Claim {
                    ClaimID = 1001,
                    LecturerName = "Dr. Sarah Johnson",
                    DateSubmitted = DateTime.Now.AddDays(-2),
                    HoursWorked = 12,
                    TotalAmount = 450.00m,
                    CoordinatorName = "Prof. James Wilson",
                    Notes = "Conference travel expenses",
                    FilePath = "/documents/conference.pdf"
                },
                new Claim {
                    ClaimID = 1002,
                    LecturerName = "Prof. Michael Chen",
                    DateSubmitted = DateTime.Now.AddDays(-1),
                    HoursWorked = 8,
                    TotalAmount = 650.00m,
                    CoordinatorName = "Dr. Emily Brown",
                    Notes = "Research equipment purchase",
                    FilePath = "/documents/equipment.pdf"
                },
                new Claim {
                    ClaimID = 1003,
                    LecturerName = "Dr. Emily Watson",
                    DateSubmitted = DateTime.Now.AddDays(-3),
                    HoursWorked = 6,
                    TotalAmount = 120.50m,
                    CoordinatorName = "Prof. James Wilson",
                    Notes = "Book acquisitions",
                    FilePath = "/documents/books.pdf"
                }
            };
        }
    }

    // Sample Claim class - replace with your actual model
    public class Claim
    {
        public int ClaimID { get; set; }
        public string LecturerName { get; set; }
        public DateTime DateSubmitted { get; set; }
        public int HoursWorked { get; set; }
        public decimal TotalAmount { get; set; }
        public string CoordinatorName { get; set; }
        public string Notes { get; set; }
        public string FilePath { get; set; }
    }
}