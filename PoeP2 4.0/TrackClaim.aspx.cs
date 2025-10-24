using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PoeP2_4._0
{
    public partial class TrackClaim : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Security check: Ensure only Lecturers can view this page
            if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Lecturer")
            {
                // Redirect if not logged in or not a Lecturer
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadLecturerClaims();
            }
        }

        private void LoadLecturerClaims()
        {
            // 🚨 TODO: Replace this mock data with actual database connection and filtering

            // Example Data structure (replace with actual DB data)
            var claims = new[] {
                new { ClaimID = 101, DateSubmitted = DateTime.Now.AddDays(-5), TotalAmount = 500m, Status = "Approved", LastUpdated = DateTime.Now.AddDays(-1) },
                new { ClaimID = 102, DateSubmitted = DateTime.Now, TotalAmount = 250m, Status = "Pending Coordinator Review", LastUpdated = DateTime.Now },
                new { ClaimID = 103, DateSubmitted = DateTime.Now.AddDays(-10), TotalAmount = 1000m, Status = "Settled", LastUpdated = DateTime.Now.AddDays(-5) },
                new { ClaimID = 104, DateSubmitted = DateTime.Now.AddDays(-2), TotalAmount = 300m, Status = "Rejected", LastUpdated = DateTime.Now.AddDays(-1) },
                new { ClaimID = 105, DateSubmitted = DateTime.Now.AddDays(-7), TotalAmount = 750m, Status = "Pending Manager Approval", LastUpdated = DateTime.Now.AddDays(-3) }
            };

            gvClaims.DataSource = claims;
            gvClaims.DataBind();
        }

        // 🌟 FIX: The public method required by the ASPX page for dynamic styling 🌟
        protected string GetStatusCssClass(object status)
        {
            if (status == null) return "status-pending";

            string statusText = status.ToString().ToLower();

            if (statusText.Contains("approved") || statusText.Contains("completed"))
                return "status-approved";
            else if (statusText.Contains("verified") || statusText.Contains("reviewed"))
                return "status-verified";
            else if (statusText.Contains("rejected") || statusText.Contains("denied"))
                return "status-rejected";
            else if (statusText.Contains("paid") || statusText.Contains("processed"))
                return "status-paid";
            else
                return "status-pending";
        }
    }
}