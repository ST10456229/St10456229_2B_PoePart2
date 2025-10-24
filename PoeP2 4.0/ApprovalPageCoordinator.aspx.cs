using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PoeP2_4._0
{
    public partial class ApprovalPageCoordinator : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if the user is logged in at all
            if (Session["UserRole"] == null)
            {
                // 🚨 Redirect because no user is logged in
                Response.Redirect("~/Login.aspx");
                return;
            }

            // Check if the user is a Coordinator
            if (Session["UserRole"].ToString() != "Coordinator")
            {
                // 🚨 Redirect because the user is logged in but is NOT a Coordinator
                Response.Redirect("~/Login.aspx"); // Or redirect to an Unauthorized page
                return;
            }

            // If the code reaches here, the user is authorized.
            if (!IsPostBack)
            {
                LoadPendingClaims();
            }
        }

        private void LoadPendingClaims()
        {
            // TODO: Retrieve claims from DB where Status = "Pending Coordinator Review"
            // Bind results to gvPendingClaims.
        }

        // Requirement 2: Accept/Reject Actions
        protected void gvPendingClaims_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int claimId = Convert.ToInt32(e.CommandArgument);
            string newStatus = "";

            try
            {
                if (e.CommandName == "Verify")
                {
                    // Coordinator verifies: Status moves to Manager review.
                    newStatus = "Pending Manager Approval";
                    // TODO: Update DB Status for claimId.
                    // TODO: Log action in history table.

                    // 4. Real-time update (via page refresh/rebind)
                    LoadPendingClaims();
                }
                else if (e.CommandName == "Reject")
                {
                    // Coordinator rejects: Status is set to Rejected.
                    newStatus = "Rejected";
                    // Note: In a real app, a modal pop-up should capture the rejection reason first.
                    // TODO: Update DB Status and set RejectionReason for claimId.
                    LoadPendingClaims();
                }
            }
            catch (Exception ex)
            {
                // 5. Error Handling
                // Log the exception and display a user-friendly message
                // Example: lblError.Text = "An error occurred during status update: " + ex.Message;
            }
        }
    }
    }