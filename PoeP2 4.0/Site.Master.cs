using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PoeP2_4._0
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        // ... other Page_Load and UpdateNavigationVisibility methods ...

        // 🌟 REQUIRED METHOD TO RESOLVE CS1061 ERROR 🌟
        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            // 1. Clear the session data
            Session.Clear();
            // 2. Abandon the session (optional, but good practice)
            Session.Abandon();
            // 3. Redirect the user back to the login page
            Response.Redirect("~/Login.aspx");
        }
    }
}
 