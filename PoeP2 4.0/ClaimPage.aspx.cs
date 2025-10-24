using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PoeP2_4._0
{
    public partial class ClaimPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnUpload_Click(object sender, EventArgs e)
        {
            if (fuDocument.HasFile)
            {
                string fileName = fuDocument.FileName;
                string extension = System.IO.Path.GetExtension(fileName).ToLower();
                long fileSize = fuDocument.FileContent.Length;

                // 1. File Type and Size Validation
                string[] allowedExtensions = { ".pdf", ".docx", ".xlsx" };
                const int maxFileSize = 5 * 1024 * 1024; // 5 MB

                if (!allowedExtensions.Contains(extension) || fileSize > maxFileSize)
                {
                    lblFileError.Text = "Invalid file type or size. Max 5MB, allowed types: .pdf, .docx, .xlsx.";
                    return;
                }

                // 2. Secure Storage and Path Generation
                string uniqueFileName = Guid.NewGuid().ToString() + extension;
                string savePath = Server.MapPath("~/Uploads/") + uniqueFileName;

                try
                {
                    // 3. Save the file
                    fuDocument.SaveAs(savePath);
                    hdnFilePath.Value = uniqueFileName; // Store unique path/name
                    lblUploadedFile.Text = $"Uploaded: {fileName}";
                    lblFileError.Text = "";
                }
                catch (Exception ex)
                {
                    // 5. Error Handling
                    lblFileError.Text = "Error uploading file: " + ex.Message;
                }
            }
        }

        // Placeholder method for claim submission (Requirement 1)
        protected void btnSubmitClaim_Click(object sender, EventArgs e)
        {
            // Basic validation and submission logic
            if (string.IsNullOrEmpty(txtHours.Text))
            {
                lblStatus.Text = "Please enter hours worked.";
                return;
            }

            // 1. Collect Data
            decimal hours = decimal.Parse(txtHours.Text);
            decimal rate = decimal.Parse(txtRate.Text);
            decimal total = hours * rate;

            // 2. Database Insert/Update
            // TODO: Create a new Claim record in the database
            // ClaimID, LecturerID, Hours, Rate, Total, Notes, FilePath (hdnFilePath.Value), Status="Pending Coordinator Review"

            lblStatus.Text = $"Claim submitted successfully for &#163;{total:N2}. Status: Pending Coordinator Review.";
            // Reset form fields
        }
    }
}