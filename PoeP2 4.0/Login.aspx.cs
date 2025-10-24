using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PoeP2_4._0
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text;
            string password = txtPassword.Text;

            string destinationUrl = "";
            string userRole = "";

            // 2. Determine Role and Destination URL
            if (username == "lecturer" && password == "pass")
            {
                userRole = "Lecturer";
                destinationUrl = "LecturerPage.aspx";
            }
            else if (username == "coordinator" && password == "pass")
            {
                userRole = "Coordinator";
                destinationUrl = "ProgrammeCoordinatorPage.aspx";
            }
            else if (username == "manager" && password == "pass")
            {
                userRole = "Manager";
                destinationUrl = "ProgrammeManagerPage.aspx";
            }

            // 3. Handle Login Success or Failure
            if (!string.IsNullOrEmpty(userRole))
            {
                // Set the role for your application logic (e.g., Master Page visibility)
                Session["UserRole"] = userRole;

                // 🌟 CRITICAL FIX: Tell the Forms Authentication system the user is logged in 🌟
                // This creates the auth cookie that allows the user to access protected pages.
                FormsAuthentication.SetAuthCookie(username, false);

                // 4. Redirect to the correct page
                Response.Redirect(destinationUrl);
            }
            else
            {
                lblError.Text = "Invalid login credentials.";
            }
        }
    }
}