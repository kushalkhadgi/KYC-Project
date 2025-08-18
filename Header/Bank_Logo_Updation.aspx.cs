using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.IO;
using static Trust_Project.KYC_Form;

namespace Trust_Project.Header
{
    public partial class Bank_Logo_Updation : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            BranchLogoDetails();
        }

        //Load Table From Database
        private void BranchLogoDetails()
        {
            using (SqlConnection con = new SqlConnection(GlobalVariables.ConnectionString))
            {
                string query = "Select BankLogoID, BankName, OriginalName, BankLogo from BankLogos;";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptBanklogoDetails.DataSource = dt;
                rptBanklogoDetails.DataBind();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (fileUploadBankLogo.HasFile)
            {
                string bankName = txtBankName.Text.Trim();
                string fileExtension = Path.GetExtension(fileUploadBankLogo.FileName); // Get original file extension
                string renamedFileName = bankName.Replace(" ", "_") + fileExtension; // Rename as BankName.extension

                // Define the directory path where logos will be saved
                string directoryPath = Server.MapPath("~/Logos/");
                string filePath = Path.Combine(directoryPath, renamedFileName);

                // Ensure the directory exists
                if (!Directory.Exists(directoryPath))
                {
                    Directory.CreateDirectory(directoryPath);
                }

                // Save the uploaded file to the "Logos" folder
                fileUploadBankLogo.SaveAs(filePath);

                // Convert file to byte array
                byte[] bankLogo = File.ReadAllBytes(filePath);

                using (SqlConnection conn = new SqlConnection(GlobalVariables.ConnectionString))
                {
                    conn.Open();

                    // Check if bank name already exists
                    string checkQuery = "SELECT COUNT(*) FROM BankLogos WHERE BankName = @BankName";
                    using (SqlCommand checkCmd = new SqlCommand(checkQuery, conn))
                    {
                        checkCmd.Parameters.AddWithValue("@BankName", bankName);
                        int count = (int)checkCmd.ExecuteScalar();

                        if (count > 0)
                        {
                            Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                            Ind_lblMessage.BackColor = System.Drawing.Color.OrangeRed;
                            Ind_lblMessage.Text = "Bank name already exists. Please choose a different name.";
                            return;
                        }
                    }

                    // Insert bank logo as binary data into the database
                    string query = "INSERT INTO BankLogos (BankName, OriginalName, BankLogo) VALUES (@BankName, @OriginalName, @BankLogo)";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@BankName", bankName);
                        cmd.Parameters.AddWithValue("@OriginalName", renamedFileName); // Store the renamed file name
                        cmd.Parameters.AddWithValue("@BankLogo", bankLogo); // Store binary data

                        cmd.ExecuteNonQuery();
                    }
                    conn.Close();
                }

                Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                Ind_lblMessage.BackColor = System.Drawing.Color.LightSeaGreen;
                Ind_lblMessage.Text = "Bank logo saved successfully!";
                BranchLogoDetails();
                ClearFields();
            }
            else
            {
                Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                Ind_lblMessage.BackColor = System.Drawing.Color.IndianRed;
                Ind_lblMessage.Text = "Please upload a bank logo.";
            }
        }

        protected void ClearFields()
        {
            hdnBankID.Value = string.Empty;
            txtBankName.Text = string.Empty;
            imgBankLogo.Style["display"] = "none";

            imgBankLogo.ImageUrl = string.Empty;
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearFields();
        }


        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            // Get the selected BankLogoID from the HiddenField
            int bankLogoID;
            if (!int.TryParse(hdnBankID.Value, out bankLogoID) || bankLogoID <= 0)
            {
                // Invalid ID, return or show an error
                return;
            }

            using (SqlConnection conn = new SqlConnection(GlobalVariables.ConnectionString))
            {
                conn.Open();

                // Step 1: Set isActive = 0 for all other entries in DB
                string deactivateQuery = "UPDATE BankLogos SET isActive = 0 WHERE isActive = 1";
                using (SqlCommand cmd = new SqlCommand(deactivateQuery, conn))
                {
                    cmd.ExecuteNonQuery();
                }

                // Step 2: set true the selected logo
                string activateQuery = "UPDATE BankLogos SET isActive = 1 WHERE BankLogoID = @BankLogoID";
                using (SqlCommand cmd = new SqlCommand(activateQuery, conn))
                {
                    cmd.Parameters.AddWithValue("@BankLogoID", bankLogoID);
                    cmd.ExecuteNonQuery();
                }
            }

            // Refresh the displayed logo and title
            ClearFields();

            MasterPage master = (MasterPage)Page.Master;
            if (master != null)
            {
                ((SiteMaster)master).LoadActiveBankLogo(); // Call function in Site.Master
            }
        }

    }
}