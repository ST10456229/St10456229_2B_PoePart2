using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PoeP2_4._0
{
    public class LecturerInfo
    {
        public string StaffID { get; set; }
        public string FullName { get; set; }
        public string Email { get; set; }
        public string Department { get; set; }
    }

    public partial class LecturerInfoPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Security check: Ensure only Lecturers can view this page
            if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Lecturer")
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadLecturerDetails();
            }
        }

        private void LoadLecturerDetails()
        {
            // 🚨 MOCK DATA SIMULATION: Try to load info from session
            LecturerInfo info = Session["LecturerDetails"] as LecturerInfo;

            if (info == null)
            {
                // If info doesn't exist, create a mock default profile
                info = new LecturerInfo
                {
                    StaffID = "L1001",
                    FullName = "Default Lecturer Name",
                    Email = "lecturer@university.ac.za",
                    Department = "Computer Science"
                };
                // Save the mock profile to the session
                Session["LecturerDetails"] = info;
            }

            // Populate the form fields
            txtStaffID.Text = info.StaffID;
            txtFullName.Text = info.FullName;
            txtEmail.Text = info.Email;
            txtDepartment.Text = info.Department;
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            // Create an object with the updated data from the form
            LecturerInfo updatedInfo = new LecturerInfo
            {
                StaffID = txtStaffID.Text, // ReadOnly field, but we grab it
                FullName = txtFullName.Text.Trim(),
                Email = txtEmail.Text.Trim(),
                Department = txtDepartment.Text.Trim()
            };

            // 🚨 MOCK DATA SIMULATION: Save the updated info back to the session
            Session["LecturerDetails"] = updatedInfo;

            // Display success message
            lblStatus.Text = "Your personal details have been updated successfully! ✔️";
            lblStatus.Visible = true;
        }
    }
}