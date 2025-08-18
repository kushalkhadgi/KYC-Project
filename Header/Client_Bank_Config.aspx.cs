using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.ComponentModel.DataAnnotations;



public static class GlobalVariables
{
    //Database Connection String Declared Globally
    public static string ConnectionString = "Data Source=KUSHAL\\SQLEXPRESS06;Initial Catalog=ClientBankDB;Integrated Security=True;TrustServerCertificate=True";
}

namespace Trust_Project.Header
{
    public partial class Client_Bank_Config : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadClientBankDetails();
            }
        }

        private void CreateDatabaseIfNotExists()
        {
            string masterConnStr = ConfigurationManager.ConnectionStrings["MasterDB"].ConnectionString;
            string databaseName = "ClientBankDB";

            using (SqlConnection conn = new SqlConnection(masterConnStr))
            {
                conn.Open();

                // Use DB_ID() which is more reliable
                string checkDbQuery = "SELECT COUNT(*) FROM sys.databases WHERE name = @DatabaseName";

                using (SqlCommand cmd = new SqlCommand(checkDbQuery, conn))
                {
                    cmd.Parameters.AddWithValue("@DatabaseName", databaseName);
                    int databaseCount = (int)cmd.ExecuteScalar();

                    if (databaseCount > 0) // Database exists
                    {
                        Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                        Ind_lblMessage.BackColor = System.Drawing.Color.LightSlateGray;
                        Ind_lblMessage.Text = "Database already exists!";
                        return;
                    }
                }

                // If database does not exist, create it
                string createDbQuery = $"CREATE DATABASE [{databaseName}]";

                using (SqlCommand cmd = new SqlCommand(createDbQuery, conn))
                {
                    cmd.ExecuteNonQuery();
                    Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                    Ind_lblMessage.BackColor = System.Drawing.Color.LightSeaGreen;
                    Ind_lblMessage.Text = "Database created successfully!";
                }
            }
        }

        //Load Client GUID in Updating the Data of DB
        private void LoadClientGUID()
        {
            // Get Client Name
            string clientName = txtClientName.Text.Trim();

            if (string.IsNullOrEmpty(clientName))
            {
                // Check if we have a stored value in ViewState
                if (ViewState["ClientName"] != null)
                {
                    clientName = ViewState["ClientName"].ToString();
                }
                else
                {
                    // If still empty, avoid executing the query
                    return;
                }
            }

            // Store Client Name in ViewState for persistence
            ViewState["ClientName"] = clientName;

            if (string.IsNullOrEmpty(GlobalVariables.ConnectionString))
            {
                lblError.Text = "Database connection error. Please check Web.config.";
                lblError.Visible = true;
                return;
            }

            string query = "SELECT ClientGUID FROM ClientBankDetails WHERE ClientName = @ClientName";

            using (SqlConnection conn = new SqlConnection(GlobalVariables.ConnectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@ClientName", clientName);

                    try
                    {
                        conn.Open();
                        object result = cmd.ExecuteScalar();

                        if (result != null && result != DBNull.Value)
                        {
                            txtClientGUID.Text = result.ToString();
                            hdnClientGUID.Value = result.ToString();  // Store in hidden field
                            ViewState["ClientGUID"] = result.ToString();
                        }
                        else
                        {
                            txtClientGUID.Text = "No GUID Found";
                            hdnClientGUID.Value = string.Empty;
                        }
                    }
                    catch (Exception ex)
                    {
                        lblError.Text = "Error: " + ex.Message;
                        lblError.Visible = true;
                    }
                }
            }
        }


        //Update Data Button
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                // Retrieve ClientGUID from HiddenField
                Guid clientGUID;
                if (!Guid.TryParse(hdnClientGUID.Value, out clientGUID))
                {
                    Ind_lblMessage.Text = "Client GUID is missing or invalid!";
                    Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                    Ind_lblMessage.BackColor = System.Drawing.Color.Lavender;
                    return;
                }

                // Get old values from the database
                string oldDbCatalog = "";
                using (SqlConnection conn = new SqlConnection(GlobalVariables.ConnectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT DbCatalog FROM dbo.ClientBankDetails WHERE ClientGUID = @ClientGUID", conn))
                    {
                        cmd.Parameters.AddWithValue("@ClientGUID", clientGUID);
                        conn.Open();
                        object dbCatalogValue = cmd.ExecuteScalar();
                        conn.Close();

                        if (dbCatalogValue != null)
                        {
                            oldDbCatalog = dbCatalogValue.ToString();
                        }
                    }
                }

                // Check if user is trying to change restricted fields
                if (txtClientGUID.Text != hdnClientGUID.Value || txtDbCatalog.Text != oldDbCatalog)
                {
                    //Ind_lblMessage.Text = "You cannot update ClientGUID or DbCatalog!";
                    Ind_lblMessage.Text = txtClientGUID.Text  + txtDbCatalog.Text;
                    Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                    Ind_lblMessage.BackColor = System.Drawing.Color.IndianRed;
                    return;
                }

                // Establish database connection
                using (SqlConnection conn = new SqlConnection(GlobalVariables.ConnectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("dbo.ManageClientBankDetails", conn))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;

                        // Set action as UPDATE
                        cmd.Parameters.AddWithValue("@Action", "UPDATE");
                        cmd.Parameters.AddWithValue("@ClientGUID", clientGUID);

                        // Other fields
                        cmd.Parameters.AddWithValue("@ClientName", txtClientName.Text.Trim());
                        cmd.Parameters.AddWithValue("@ClientAddress", txtClientAddress.Text.Trim());
                        cmd.Parameters.AddWithValue("@ValidFrom", Convert.ToDateTime(txtValidFrom.Text));
                        cmd.Parameters.AddWithValue("@ValidTo", Convert.ToDateTime(txtValidTo.Text));
                        cmd.Parameters.AddWithValue("@DbUserID", txtDbUserID.Text.Trim());
                        cmd.Parameters.AddWithValue("@DbPassword", txtDbPassword.Text.Trim());
                        cmd.Parameters.AddWithValue("@DbSource", txtDbSource.Text.Trim());

                        // Handle optional Bank Logo upload
                        if (fileUploadBankLogo.HasFile)
                        {
                            byte[] imageBytes = fileUploadBankLogo.FileBytes;
                            cmd.Parameters.Add("@BankLogo", SqlDbType.VarBinary, -1).Value = imageBytes;
                        }
                        else
                        {
                            cmd.Parameters.Add("@BankLogo", SqlDbType.VarBinary, -1).Value = DBNull.Value;
                        }

                        // Checkbox values
                        cmd.Parameters.AddWithValue("@AadharCard", chkAadhar.Checked);
                        cmd.Parameters.AddWithValue("@PANCard", chkPAN.Checked);
                        cmd.Parameters.AddWithValue("@DrivingLicense", chkDrivingLicense.Checked);
                        cmd.Parameters.AddWithValue("@VoterCard", chkVoter.Checked);
                        cmd.Parameters.AddWithValue("@Passport", chkPassport.Checked);

                        conn.Open();
                        object result = cmd.ExecuteScalar();
                        conn.Close();

                        if (result != null)
                        {
                            Ind_lblMessage.Text = "Client details updated successfully!";
                            Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                            Ind_lblMessage.BackColor = System.Drawing.Color.LightSeaGreen;
                            LoadClientBankDetails();
                            ClearFields();
                        }
                        else
                        {
                            Ind_lblMessage.Text = "Update failed!";
                            Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                            Ind_lblMessage.BackColor = System.Drawing.Color.IndianRed;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                Ind_lblMessage.Text = "Error: " + ex.Message;
                Ind_lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }


        //Delete Data from DB
        protected void btnDelete_Click(object sender, EventArgs e)
        {
            try
            {
                // Retrieve ClientGUID from HiddenField
                Guid clientGUID;
                if (!Guid.TryParse(hdnClientGUID.Value, out clientGUID))
                {
                    Ind_lblMessage.Text = "Client GUID is missing or invalid!";
                    Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                    Ind_lblMessage.BackColor = System.Drawing.Color.IndianRed;
                    return;
                }

                // Establish database connection for deletion
                using (SqlConnection conn = new SqlConnection(GlobalVariables.ConnectionString)) // ✅ Corrected Parenthesis
                {
                    using (SqlCommand cmd = new SqlCommand("dbo.ManageClientBankDetails", conn))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;

                        // Set action as DELETE
                        cmd.Parameters.AddWithValue("@Action", "DELETE");
                        cmd.Parameters.AddWithValue("@ClientGUID", clientGUID);

                        conn.Open();
                        object result = cmd.ExecuteScalar();
                        conn.Close();

                        if (result != null)
                        {
                            Ind_lblMessage.Text = "Client record deleted successfully!";
                            Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                            Ind_lblMessage.BackColor = System.Drawing.Color.LightSeaGreen;

                            // Optionally, clear the form fields after deletion
                            ClearForm();
                        }
                        else
                        {
                            Ind_lblMessage.Text = "Deletion failed!";
                            Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                            Ind_lblMessage.BackColor = System.Drawing.Color.IndianRed;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                Ind_lblMessage.Text = "Error: " + ex.Message;
                Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                Ind_lblMessage.BackColor = System.Drawing.Color.IndianRed;
            }
        }


        // Method to Clear Form Fields After Deletion
        private void ClearForm()
        {
            txtClientName.Text = "";
            txtClientAddress.Text = "";
            txtValidFrom.Text = "";
            txtValidTo.Text = "";
            txtDbUserID.Text = "";
            txtDbPassword.Text = "";
            txtDbSource.Text = "";
            txtDbCatalog.Text = "";
            hdnClientGUID.Value = "";
            txtClientGUID.Text = "";

            chkAadhar.Checked = false;
            chkPAN.Checked = false;
            chkDrivingLicense.Checked = false;
            chkVoter.Checked = false;
            chkPassport.Checked = false;
        }




        //Clear Fields Method 
        protected void ClearFields()
        {
            foreach (Control ctrl in form1.Controls)
            {
                if (ctrl is TextBox textBox)
                {
                    textBox.Text = ""; // Clear textboxes
                }
                else if (ctrl is DropDownList dropDownList)
                {
                    dropDownList.SelectedIndex = 0; // Reset dropdowns to first option
                }
                else if (ctrl is CheckBox checkBox)
                {
                    checkBox.Checked = false; // Uncheck checkboxes
                }
                else if (ctrl is HiddenField hiddenfield)
                {
                    hiddenfield.Value = ""; // Clear textboxes
                }
            }

        }

        //Clear Field Button 
        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearFields();
        }

        //For Display User Detail Table
        private void LoadClientBankDetails()
        {
            using (SqlConnection con = new SqlConnection(GlobalVariables.ConnectionString))
            {
                string query = @"SELECT ClientName, ClientAddress, ValidFrom, ValidTo, DbUserID, DbPassword, 
                DbSource, DbCatalog, ClientGUID, BankLogo, AadharCard, PANCard, 
                DrivingLicense, VoterCard, Passport 
                FROM ClientBankDetails";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptClientBankDetails.DataSource = dt;
                rptClientBankDetails.DataBind();
            }
        }

        //Verify Whether DB Exixt and Create New one if does Not Exist
        private void EnsureDatabaseExists()
        {
            string masterConnectionString = "Data Source=KUSHAL\\SQLEXPRESS06;Initial Catalog=master;Integrated Security=True;TrustServerCertificate=True";
            string DynamicDBName = txtDbCatalog.Text.Trim();

            using (SqlConnection conn = new SqlConnection(masterConnectionString))
            {
                conn.Open();

                string checkDbQuery = "SELECT COUNT(*) FROM sys.databases WHERE name = @DynamicDBName";
                using (SqlCommand cmd = new SqlCommand(checkDbQuery, conn))
                {
                    cmd.Parameters.AddWithValue("@DynamicDBName", DynamicDBName);

                    int dbExists = (int)cmd.ExecuteScalar();
                    if (dbExists == 0)
                    {
                        string createDbQuery = $"CREATE DATABASE [{DynamicDBName}]";
                        using (SqlCommand createCmd = new SqlCommand(createDbQuery, conn))
                        {
                            createCmd.ExecuteNonQuery();
                        }
                        Console.WriteLine($"Database [{DynamicDBName}] created successfully.");
                    }
                    else
                    {
                        Console.WriteLine($"Database [{DynamicDBName}] already exists.");
                    }
                }
            }
            ExecuteSqlScriptsInSequence(DynamicDBName);
        }

        //Pick Files Form Provided Path and Set Database
        private void ExecuteSqlScriptsInSequence(string databaseName)
        {
            string baseFolder = @"C:\Users\kusha\OneDrive\Desktop\Trust\Database";
            string sequenceFilePath = Path.Combine(baseFolder, "Sequence.txt");
            string scriptFolderPath = baseFolder;  // All folders (Create Table, Insert Data, etc.) are inside this folder.

            if (!File.Exists(sequenceFilePath))
            {
                throw new FileNotFoundException($"Sequence file not found: {sequenceFilePath}");
            }

            string connectionString = $"Data Source=KUSHAL\\SQLEXPRESS06;Initial Catalog={databaseName};Integrated Security=True;TrustServerCertificate=True";

            string[] scriptFiles = File.ReadAllLines(sequenceFilePath);

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();

                foreach (string relativeFilePath in scriptFiles)
                {
                    if (string.IsNullOrWhiteSpace(relativeFilePath)) continue;

                    string fullFilePath = Path.Combine(scriptFolderPath, relativeFilePath.Trim());

                    if (!File.Exists(fullFilePath))
                    {
                        Console.WriteLine($"File not found: {fullFilePath}");
                        continue;
                    }

                    try
                    {
                        ExecuteSingleSqlFile(conn, fullFilePath);
                        Console.WriteLine($"Executed script: {fullFilePath}");
                    }
                    catch (Exception ex)
                    {
                        Console.WriteLine($"Error executing script {fullFilePath}: {ex.Message}");
                    }
                }
            }
        }

        //Execute Queries by Removing all the Comments and Spaces and Empty Lines
        private void ExecuteSingleSqlFile(SqlConnection connection, string filePath)
        {
            Console.WriteLine($"Executing SQL file: {filePath}");

            string script = File.ReadAllText(filePath);

            script = Regex.Replace(script, "--.*$", "", RegexOptions.Multiline);

            //script = Regex.Replace(script, @"/\*.*?\*/", "", RegexOptions.Singleline);

            string[] batches = Regex.Split(script, @"^\s*GO\s*$", RegexOptions.Multiline | RegexOptions.IgnoreCase);

            using (SqlCommand command = new SqlCommand())
            {
                command.Connection = connection;

                foreach (string batch in batches)
                {
                    string trimmedBatch = batch.Trim();
                    if (string.IsNullOrWhiteSpace(trimmedBatch))
                    {
                        continue;
                    }

                    command.CommandText = trimmedBatch;

                    try
                    {
                        command.ExecuteNonQuery();
                    }
                    catch (SqlException ex)
                    {
                        Console.WriteLine($"Error executing batch in file {filePath}: {ex.Message}");
                    }
                }
            }
        }

        //Submit Button
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            string dbCatalog = txtDbCatalog.Text.Trim();

            if (string.IsNullOrWhiteSpace(dbCatalog))
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "alert", "alert('Database name is required!');", true);
                return;
            }

            try
            {
                // Create the new client database if not exists
                EnsureDatabaseExists();

                // Validate and parse dates
                if (!DateTime.TryParseExact(txtValidFrom.Text, "yyyy-MM-dd", null, System.Globalization.DateTimeStyles.None, out DateTime validFrom))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "alert", "alert('Invalid Valid From Date');", true);
                    return;
                }
                if (!DateTime.TryParseExact(txtValidTo.Text, "yyyy-MM-dd", null, System.Globalization.DateTimeStyles.None, out DateTime validTo))
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "alert", "alert('Invalid Valid To Date');", true);
                    return;
                }

                byte[] bankLogo = null;
                if (fileUploadBankLogo.HasFile)
                {
                    using (BinaryReader br = new BinaryReader(fileUploadBankLogo.PostedFile.InputStream))
                    {
                        bankLogo = br.ReadBytes(fileUploadBankLogo.PostedFile.ContentLength);
                    }
                }

                SaveClientBankDetails(
                    txtClientName.Text.Trim(),
                    txtClientAddress.Text.Trim(),
                    validFrom,
                    validTo,
                    txtDbUserID.Text.Trim(),
                    txtDbPassword.Text.Trim(),
                    txtDbSource.Text.Trim(),
                    dbCatalog,
                    bankLogo,
                    chkAadhar.Checked,
                    chkPAN.Checked,
                    chkDrivingLicense.Checked,
                    chkVoter.Checked,
                    chkPassport.Checked
                );

                Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                Ind_lblMessage.BackColor = System.Drawing.Color.LightSeaGreen;
                Ind_lblMessage.Text = "Data Inserted Successfully";
                ClearFields();
                LoadClientBankDetails();
            }
            catch (SqlException ex)
            {
                if (ex.Number == 2627 || ex.Number == 2601)
                {
                    Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                    Ind_lblMessage.BackColor = System.Drawing.Color.LightSkyBlue;
                    Ind_lblMessage.Text = "Duplicate DbCatalog value! Please use a unique value.";
                    ClearFields();
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "alert", "alert('Database error: " + ex.Message.Replace("'", "\\'") + "');", true);
                }
            }
        }

        private void SaveClientBankDetails(
            string clientName,
            string clientAddress,
            DateTime validFrom,
            DateTime validTo,
            string dbUserID,
            string dbPassword,
            string dbSource,
            string dbCatalog,
            byte[] bankLogo,
            bool aadharCard,
            bool panCard,
            bool drivingLicense,
            bool voterCard,
            bool passport)
        {
            using (SqlConnection conn = new SqlConnection(GlobalVariables.ConnectionString))
            {
                using (SqlCommand cmd = new SqlCommand("dbo.ManageClientBankDetails", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.AddWithValue("@Action", "INSERT");
                    cmd.Parameters.AddWithValue("@ClientName", clientName);
                    cmd.Parameters.AddWithValue("@ClientAddress", clientAddress);
                    cmd.Parameters.AddWithValue("@ValidFrom", validFrom);
                    cmd.Parameters.AddWithValue("@ValidTo", validTo);
                    cmd.Parameters.AddWithValue("@DbUserID", dbUserID);
                    cmd.Parameters.AddWithValue("@DbPassword", dbPassword);
                    cmd.Parameters.AddWithValue("@DbSource", dbSource);
                    cmd.Parameters.AddWithValue("@DbCatalog", dbCatalog);
                    cmd.Parameters.AddWithValue("@BankLogo", (object)bankLogo ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@AadharCard", aadharCard);
                    cmd.Parameters.AddWithValue("@PANCard", panCard);
                    cmd.Parameters.AddWithValue("@DrivingLicense", drivingLicense);
                    cmd.Parameters.AddWithValue("@VoterCard", voterCard);
                    cmd.Parameters.AddWithValue("@Passport", passport);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
        }
    }
}