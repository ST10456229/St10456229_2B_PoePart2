using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PoeP2_4._0
{
    public partial class ProgrammeCoordinatorPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Coordinator")
            {
                Response.Write("<script>alert('ERROR: Session role is missing or incorrect! Current Role: " + (Session["UserRole"] ?? "NULL") + "');</script>");
                Response.Redirect("~/Login.aspx");
            }
            else
            {
                // TEMPORARY: Confirmation that the role is set
                Response.Write("<script>console.log('SUCCESS: Role confirmed as Coordinator.');</script>");
            }
        }
    }
}