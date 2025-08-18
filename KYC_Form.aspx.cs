using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Net;
using System.Reflection.Emit;
using System.Threading.Tasks;
using System.Net.Mail;
using System.IO;
using System.Xml.Linq;
using System.Drawing;
using System.Drawing.Imaging;
using Tesseract;
using System.Text.RegularExpressions;
using System.Globalization;
using static System.Net.Mime.MediaTypeNames;
using PdfiumViewer;
using System.Security.Cryptography;

namespace Trust_Project
{
    public partial class KYC_Form : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string hardcodedGUID = "281E7D6B-9842-4757-A88C-B0E512F7C727";

            // Check if GUID is already in URL
            string queryGUID = Request.QueryString["ClientGUID"];

            // Redirect to same URL with GUID in query string if not already present
            if (string.IsNullOrEmpty(queryGUID) && !string.IsNullOrEmpty(hardcodedGUID))
            {
                string newUrl = Request.Url.AbsolutePath + "?ClientGUID=" + Server.UrlEncode(hardcodedGUID);
                Response.Redirect(newUrl, false);
                Context.ApplicationInstance.CompleteRequest(); // Prevents redirect loop
                return;
            }

            // Use the query GUID if available, else fallback to empty
            string finalGUID = queryGUID ?? "";

            // Get connection string accordingly
            string connStr = string.IsNullOrEmpty(finalGUID)
                ? ConfigurationManager.ConnectionStrings["NewUserData"].ConnectionString 
                : GetConnectionStringForClient(finalGUID);

                Session["ConnStr"] = connStr;


            if (!IsPostBack)
            {
                LoadActiveBankLogo();

                //Ensure that the DOB selected is not invalid(Future) Date
                Ind_txtDOB.Attributes["max"] = DateTime.Now.ToString("yyyy-MM-dd");
                Ind_txtNomineeDOB.Attributes["max"] = DateTime.Now.ToString("yyyy-MM-dd");

                //Load Country Dropdown
                PopulateCountryDropdown(Ind_ddlCommunicationCountry);
                PopulateCountryDropdown(Ind_ddlNomineeCountry);

                //Load Dropdowns
                LoadDropdownFromDB(Ind_ddlAccountType, "ddlAccountTypeTable", "AccountName", "--Select Account Type--", connStr);
                LoadDropdownFromDB(Ind_ddlGender, "ddlGenderTable", "GenderName", "--Select Gender--", connStr);
                LoadDropdownFromDB(Ind_ddlPreferredBranch, "ddlPreferedBranchTable", "BranchName", "--Select Branch--", connStr);
                LoadDropdownFromDB(Ind_ddlOccupation, "ddlOccupationTable", "OccupationType", "--Select Occupation--", connStr);
                LoadDropdownFromDB(Ind_ddlReligion, "ddlReligionTable", "ReligionName", "--Select Religion--", connStr);
                LoadDropdownFromDB(Ind_ddlCaste, "ddlCasteTable", "CasteName", "--Select Caste--", connStr);
                LoadDropdownFromDB(Ind_ddlAnnualIncome, "ddlAnnualIncomeTable", "IncomeRange", "--Select Income Category--", connStr);
                LoadDropdownFromDB(Ind_ddlSourceIncome, "ddlSourceIncomeTable", "SourceName", "--Select Source--", connStr);
                LoadDropdownFromDB(Ind_ddlNetWorth, "ddlNetWorthTable", "WorthRange", "--Select Net Worth--", connStr);
                LoadDropdownFromDB(Ind_ddlCOB, "ddlCOBTable", "CountryName", "--Select Country--", connStr);
                LoadDropdownFromDB(Ind_ddlMaritalStatus, "ddlMaritalStatusTable", "MaritalStatus", "--Select Marital Status--", connStr);
                LoadDropdownFromDB(Ind_ddlNomineeRelation, "ddlNomineeRelationTable", "NomineeRelation", "--Select Nominee Relation--", connStr);
                LoadDropdownFromDB(Ind_ddlAddressProof, "ddlAddressProofTable", "AddressProofDocument", "--Select Address Proof--", connStr);
            }
        }

        //Load Dropdown From Database
        private void LoadDropdownFromDB(DropDownList ddl, string tableName, string columnName, string firstItemText, string connectionString)
        {
            if (string.IsNullOrEmpty(connectionString))
                throw new InvalidOperationException("Connection string is NULL or empty.");

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = $"SELECT {columnName} FROM {tableName}";
                SqlCommand cmd = new SqlCommand(query, con);

                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                ddl.Items.Clear();
                ddl.Items.Add(new ListItem(firstItemText, ""));

                while (reader.Read())
                {
                    string value = reader[columnName].ToString();
                    ddl.Items.Add(new ListItem(value, value));
                }

                con.Close();
            }
        }


        private string GetConnectionStringForClient(string guid)
        {
            if (string.IsNullOrEmpty(guid))
            {
                return "Data Source=KUSHAL\\SQLEXPRESS06;Initial Catalog=NewUserData;Integrated Security=True;TrustServerCertificate=True";
            }

            // Use a static connection string to the central/lookup DB
            string FetchDB = GlobalVariables.ConnectionString;
            string ClientInitialCatlogName = null;

            using (SqlConnection conn = new SqlConnection(FetchDB))
            {
                conn.Open();
                string query = $"Select DbCatalog from ClientBankDetails where ClientGUID = @ClientGUID;";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@ClientGUID", guid);
                    var result = cmd.ExecuteScalar();

                    if (result != null)
                        ClientInitialCatlogName = result.ToString();
                }
            }

            if (!string.IsNullOrEmpty(ClientInitialCatlogName))
            {
                return $"Data Source=KUSHAL\\SQLEXPRESS06;Initial Catalog={ClientInitialCatlogName};Integrated Security=True;TrustServerCertificate=True";
            }

            return "Data Source=KUSHAL\\SQLEXPRESS06;Initial Catalog=NewUserData;Integrated Security=True;TrustServerCertificate=True";
        }

        //Update Navbar text and logooo
        public void LoadActiveBankLogo()
        {
            string queryGUID = Request.QueryString["ClientGUID"];

            using (SqlConnection conn = new SqlConnection(GlobalVariables.ConnectionString))
            {
                conn.Open();

                string query = "SELECT ClientName, BankLogo FROM ClientBankDetails WHERE ClientGUID = @ClientGUID";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    // Ensure the GUID is parsed properly
                    Guid parsedGUID;
                    if (!Guid.TryParse(queryGUID, out parsedGUID))
                    {
                        // If invalid GUID, skip to default
                        LoadDefaultBankLogo(conn);
                        return;
                    }

                    cmd.Parameters.AddWithValue("@ClientGUID", parsedGUID);

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblNavbarTitle.Text = reader["ClientName"].ToString();
                            byte[] logoData = (byte[])reader["BankLogo"];
                            string base64String = Convert.ToBase64String(logoData);
                            imgNavbarLogo.ImageUrl = "data:image/png;base64," + base64String;
                            return;
                        }
                    }
                }

                // If no record found, load default
                LoadDefaultBankLogo(conn);
            }
        }

        private void LoadDefaultBankLogo(SqlConnection conn)
        {
            string defaultQuery = "SELECT BankName, BankLogo FROM BankLogos WHERE BankLogoID = 1";

            using (SqlCommand cmd = new SqlCommand(defaultQuery, conn))
            using (SqlDataReader reader = cmd.ExecuteReader())
            {
                if (reader.Read())
                {
                    lblNavbarTitle.Text = reader["BankName"].ToString();
                    byte[] logoData = (byte[])reader["BankLogo"];
                    string base64String = Convert.ToBase64String(logoData);
                    imgNavbarLogo.ImageUrl = "data:image/png;base64," + base64String;
                }
                else
                {
                    lblNavbarTitle.Text = "Default Bank";
                    imgNavbarLogo.ImageUrl = "~/images/default-logo.png";
                }
            }
        }


        //Veifly that the DOB selected is not Invalid i.e. not in wrong format of of Future
        protected void ValidateDOB(object source, ServerValidateEventArgs args)
        {
            if (DateTime.TryParse(Ind_txtDOB.Text, out DateTime dob))
            {
                args.IsValid = dob <= DateTime.Now;
            }
            else
            {
                args.IsValid = false;
            }
        }

        //Insert Values in Country Dropdown when Page Load
        private void PopulateCountryDropdown(DropDownList ddlCountry)
        {
            ddlCountry.Items.Clear();
            ddlCountry.Items.Add(new ListItem("-- Select Country --", "0"));

            //string connectionString = ConfigurationManager.ConnectionStrings["NewUserData"].ConnectionString;
            string connectionString = Session["ConnStr"]?.ToString();

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT CountryID, CountryName FROM ddlCountryTable";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    while (reader.Read())
                    {
                        ddlCountry.Items.Add(new ListItem(reader["CountryName"].ToString(), reader["CountryID"].ToString()));
                    }
                    con.Close();
                }
            }
        }

        private void ResetDropdown(DropDownList ddl, string defaultText)
        {
            ddl.Items.Clear();
            ddl.Items.Add(new ListItem(defaultText, "0"));
        }

        //Fill Values in State Dropdown from Database
        protected void ddlCountry_SelectedIndexChanged(object sender, EventArgs e)
        {
            DropDownList ddlCountry = (DropDownList)sender;
            string countryID = ddlCountry.SelectedValue;

            // Find related state and district dropdowns
            DropDownList ddlState = null;
            DropDownList ddlDistrict = null;

            //string connectionString = ConfigurationManager.ConnectionStrings["NewUserData"].ConnectionString;
            string connectionString = Session["ConnStr"]?.ToString();

            if (ddlCountry.ID == "Ind_ddlNomineeCountry")
            {
                ddlState = Ind_ddlNomineeState;
                ddlDistrict = Ind_ddlNomineeDistrict;
            }
            else if (ddlCountry.ID == "Ind_ddlCommunicationCountry")
            {
                ddlState = Ind_ddlCommunicationState;
                ddlDistrict = Ind_ddlCommunicationDistrict;
            }

            if (ddlState != null && ddlDistrict != null)
            {
                ResetDropdown(ddlState, "-- Select State --");
                ResetDropdown(ddlDistrict, "-- Select District --");

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT StateID, StateName FROM ddlStateTable WHERE CountryID = @CountryID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@CountryID", countryID);
                        con.Open();
                        SqlDataReader reader = cmd.ExecuteReader();
                        while (reader.Read())
                        {
                            ddlState.Items.Add(new ListItem(reader["StateName"].ToString(), reader["StateID"].ToString()));
                        }
                        con.Close();
                    }
                }
            }
        }

        //Fill Values in District Dropdown from Database
        protected void ddlState_SelectedIndexChanged(object sender, EventArgs e)
        {
            DropDownList ddlState = (DropDownList)sender;
            string stateID = ddlState.SelectedValue;

            //string connectionString = ConfigurationManager.ConnectionStrings["NewUserData"].ConnectionString;
            string connectionString = Session["ConnStr"]?.ToString();

            // Find related district dropdown
            DropDownList ddlDistrict = null;

            if (ddlState.ID == "Ind_ddlNomineeState")
            {
                ddlDistrict = Ind_ddlNomineeDistrict;
            }
            else if (ddlState.ID == "Ind_ddlCommunicationState")
            {
                ddlDistrict = Ind_ddlCommunicationDistrict;
            }

            if (ddlDistrict != null)
            {
                ResetDropdown(ddlDistrict, "-- Select District --");

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "SELECT DistrictID, DistrictName FROM ddlDistrictTable WHERE StateID = @StateID";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@StateID", stateID);
                        con.Open();
                        SqlDataReader reader = cmd.ExecuteReader();
                        while (reader.Read())
                        {
                            ddlDistrict.Items.Add(new ListItem(reader["DistrictName"].ToString(), reader["DistrictID"].ToString()));
                        }
                        con.Close();
                    }
                }
            }
        }

        //Generate Refrence ID
        private string GenerateReferenceID()
        {
            // Get the last 8 digits of DateTime.Ticks (high precision time)
            string timePart = DateTime.UtcNow.Ticks.ToString();
            timePart = timePart.Substring(timePart.Length - 8);

            // Generate 12 secure random digits
            byte[] randomBytes = new byte[8]; // 6 bytes = 48 bits ≈ 12 decimal digits
            using (var rng = new System.Security.Cryptography.RNGCryptoServiceProvider())
            {
                rng.GetBytes(randomBytes);
            }

            ulong randomNumber = BitConverter.ToUInt64(randomBytes, 0);
            string randomPart = (randomNumber % 1000000000000).ToString("D12"); // 12-digit format

            // Final 20-digit Reference ID
            string referenceID = timePart + randomPart;

            return referenceID;
        }

        // Function to Send Email
        private void SendEmail(string recipientEmail, string uniqueKycId)
        {
            try
            {
                // Fetch email & password from Web.config
                string smtpEmail = ConfigurationManager.AppSettings["SMTP_Email"];
                string smtpPassword = ConfigurationManager.AppSettings["SMTP_Password"];

                MailMessage mail = new MailMessage();
                mail.From = new MailAddress(smtpEmail); // Sender email
                mail.To.Add(recipientEmail);
                mail.Subject = "Your Unique KYC ID";
                mail.Body = $"Dear User, <br/><br/>Your Unique KYC ID is: <b>{uniqueKycId}</b><br/><br/>Thank you for registering.";
                mail.IsBodyHtml = true;

                // SMTP Configuration for Gmail
                SmtpClient smtp = new SmtpClient();
                smtp.Host = "smtp.gmail.com"; // Gmail SMTP Server
                smtp.Port = 587; // TLS Port (use 465 for SSL)
                smtp.Credentials = new NetworkCredential(smtpEmail, smtpPassword);
                smtp.EnableSsl = true; // Enable SSL

                //smtp.Send(mail); // Send the email
            }
            catch (Exception ex)
            {
                lblUniqueID.Text = "Error sending email: " + ex.Message; // Show error message
            }
        }

        //Save General User details
        private void SaveUserData(string referenceID)
        {
            //string connectionString = ConfigurationManager.ConnectionStrings["NewUserData"].ConnectionString;
            string connectionString = Session["ConnStr"]?.ToString();

            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("InsertUserDetails", con))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;

                        // Add parameters to match the stored procedure
                        cmd.Parameters.AddWithValue("@BankId", 0);
                        cmd.Parameters.AddWithValue("@ClientType", 1);
                        cmd.Parameters.AddWithValue("@CustomerRefNumber", referenceID);


                        cmd.Parameters.AddWithValue("@AccountType", Ind_ddlAccountType.Text);
                        cmd.Parameters.AddWithValue("@PreferredBranch", Ind_ddlPreferredBranch.Text);
                        cmd.Parameters.AddWithValue("@Name", Ind_txtFullName.Text);
                        cmd.Parameters.AddWithValue("@AadharNumber", Ind_txtAadharNo.Text);
                        cmd.Parameters.AddWithValue("@PANNumber", Ind_txtPanNumber.Text);
                        cmd.Parameters.AddWithValue("@PANHolderName", Ind_txtPanHolderName.Text);
                        cmd.Parameters.AddWithValue("@MobileNo", Ind_txtMobileNumber.Text);
                        cmd.Parameters.AddWithValue("@EmailId", Ind_txtEmail.Text);
                        cmd.Parameters.AddWithValue("@DateOfBirth", string.IsNullOrWhiteSpace(Ind_txtDOB.Text) ? (object)DBNull.Value : Convert.ToDateTime(Ind_txtDOB.Text));
                        cmd.Parameters.AddWithValue("@Gender", Ind_ddlGender.Text);
                        cmd.Parameters.AddWithValue("@MotherName", Ind_txtMotherName.Text);
                        cmd.Parameters.AddWithValue("@FatherName", Ind_txtFatherName.Text);
                        cmd.Parameters.AddWithValue("@MaritalStatus", Ind_ddlMaritalStatus.Text);
                        cmd.Parameters.AddWithValue("@SpouseName", Ind_txtSpouseName.Text);
                        cmd.Parameters.AddWithValue("@PermanentCareof", Ind_txtPersonalCo.Text);
                        cmd.Parameters.AddWithValue("@PermanentLocation", Ind_txtPersonalLocation.Text);
                        cmd.Parameters.AddWithValue("@PermanentStreet_house_Landmark", Ind_txtPersonalStreet.Text);
                        cmd.Parameters.AddWithValue("@PermanentPostOffice", Ind_txtPersonalPO.Text);
                        cmd.Parameters.AddWithValue("@PermanentPinCode", Ind_txtPersonalPincode.Text);
                        cmd.Parameters.AddWithValue("@PermanentCity", Ind_txtPersonalDistrict.Text);
                        cmd.Parameters.AddWithValue("@PermanentState", Ind_txtPersonalState.Text);
                        cmd.Parameters.AddWithValue("@PermanentCountry", Ind_txtPersonalCountry.Text);
                        cmd.Parameters.AddWithValue("@CommunicationCareof", Ind_txtCommunicationCO.Text);
                        cmd.Parameters.AddWithValue("@CommunicationLocation", Ind_txtCommunicationArea.Text);
                        cmd.Parameters.AddWithValue("@CommunicationStreet_house_Landmark", Ind_txtCommunicationHouseNumber.Text);
                        cmd.Parameters.AddWithValue("@CommunicationPostOffice", Ind_txtCommunicationPO.Text);
                        cmd.Parameters.AddWithValue("@CommunicationPinCode", Ind_txtCommunicationPincode.Text);
                        cmd.Parameters.AddWithValue("@CommunicationCity", Ind_ddlCommunicationDistrict.Text);
                        cmd.Parameters.AddWithValue("@CommunicationState", Ind_ddlCommunicationState.Text);
                        cmd.Parameters.AddWithValue("@CommunicationCountry", Ind_ddlCommunicationCountry.Text);
                        cmd.Parameters.AddWithValue("@Occupation", Ind_ddlOccupation.Text);
                        cmd.Parameters.AddWithValue("@Religion", Ind_ddlReligion.Text);
                        cmd.Parameters.AddWithValue("@Caste", Ind_ddlCaste.Text);
                        cmd.Parameters.AddWithValue("@AnnualIncomeSlab", Ind_ddlAnnualIncome.Text);
                        cmd.Parameters.AddWithValue("@SourceOfIncome", Ind_ddlSourceIncome.Text);
                        cmd.Parameters.AddWithValue("@NetWorthSlab", Ind_ddlNetWorth.Text);
                        cmd.Parameters.AddWithValue("@BirthCity", Ind_txtPOB.Text);
                        cmd.Parameters.AddWithValue("@BirthCountry", Ind_ddlCOB.Text);
                        if (NomineeRequired.SelectedValue == "Yes")
                        {
                            cmd.Parameters.AddWithValue("@IsNomineeRequired", true);
                        }
                        else if (NomineeRequired.SelectedValue == "No")
                        {
                            cmd.Parameters.AddWithValue("@IsNomineeRequired", false);
                        }
                        else
                        {
                            cmd.Parameters.AddWithValue("@IsNomineeRequired", DBNull.Value);
                        }

                        cmd.Parameters.AddWithValue("@NomineeName", Ind_txtNomineeName.Text);
                        cmd.Parameters.AddWithValue("@Relation", Ind_ddlNomineeRelation.Text);
                        cmd.Parameters.AddWithValue("@NomineeCareof", Ind_txtNomineeCO.Text);
                        cmd.Parameters.AddWithValue("@NomineeLocation", Ind_txtNomineeArea.Text);
                        cmd.Parameters.AddWithValue("@NomineeStreet_house_Landmark", Ind_txtNomineeStreet.Text);
                        cmd.Parameters.AddWithValue("@NomineePostOffice", Ind_txtNomineePO.Text);
                        cmd.Parameters.AddWithValue("@NomineePinCode", Ind_txtNomineePincode.Text);
                        cmd.Parameters.AddWithValue("@NomineeCity", Ind_ddlNomineeDistrict.Text);
                        cmd.Parameters.AddWithValue("@NomineeState", Ind_ddlNomineeState.Text);
                        cmd.Parameters.AddWithValue("@NomineeCountry", Ind_ddlNomineeCountry.Text);
                        if (IsNomineeMinor.SelectedValue == "Yes")
                        {
                            cmd.Parameters.AddWithValue("@isNomineeMinor", true);
                        }
                        else if (IsNomineeMinor.SelectedValue == "No")
                        {
                            cmd.Parameters.AddWithValue("@isNomineeMinor", false);
                        }
                        else
                        {
                            cmd.Parameters.AddWithValue("@isNomineeMinor", DBNull.Value);
                        }

                        cmd.Parameters.AddWithValue("@MinorDOB", string.IsNullOrWhiteSpace(Ind_txtNomineeDOB.Text) ? (object)DBNull.Value : Convert.ToDateTime(Ind_txtNomineeDOB.Text));
                        cmd.Parameters.AddWithValue("@GuardianName", Ind_txtNomineeGuardian.Text);
                        cmd.Parameters.AddWithValue("@GuardianRelation", Ind_ddlNomineeRelation.Text);
                        if (Ind_NomineeOnPassbook.SelectedValue == "Yes")
                        {
                            cmd.Parameters.AddWithValue("@NomineeNameOnPassBook", "Y");
                        }
                        else if (Ind_NomineeOnPassbook.SelectedValue == "No")
                        {
                            cmd.Parameters.AddWithValue("@NomineeNameOnPassBook", "N");
                        }
                        else
                        {
                            cmd.Parameters.AddWithValue("@NomineeNameOnPassBook", DBNull.Value);
                        }

                        cmd.Parameters.AddWithValue("@ChequeBookRequired", Ind_ckkChequeBook.Checked);
                        cmd.Parameters.AddWithValue("@SMSBanking", Ind_ckkSMSBanking.Checked);
                        cmd.Parameters.AddWithValue("@MobileBanking", Ind_ckkMobileBanking.Checked);
                        cmd.Parameters.AddWithValue("@ATMDebitCard", Ind_ckkATMCard.Checked);
                        cmd.Parameters.AddWithValue("@AddressProof", Ind_ddlAddressProof.Text);
                        cmd.Parameters.AddWithValue("@CreatedOn", DateTime.Now);
                        cmd.Parameters.AddWithValue("@CreatedBy", 1);
                        cmd.Parameters.AddWithValue("@IPAddress", GetClientIPAddress());

                        //Null Parameters
                        cmd.Parameters.AddWithValue("@Nationality", "");
                        cmd.Parameters.AddWithValue("@OtherNationality", "");
                        cmd.Parameters.AddWithValue("@InCorporationDate", "");
                        cmd.Parameters.AddWithValue("@AuthorisedRegistrationNumber", "");
                        cmd.Parameters.AddWithValue("@ConstitutionType", "");
                        cmd.Parameters.AddWithValue("@OtherConstitutionType", "");
                        cmd.Parameters.AddWithValue("@FamilyOwnership", "");
                        cmd.Parameters.AddWithValue("@EntityInvolved", "");
                        cmd.Parameters.AddWithValue("@ForeignExchange", "");
                        cmd.Parameters.AddWithValue("@MoneyLending", "");
                        cmd.Parameters.AddWithValue("@PEPS", "");
                        cmd.Parameters.AddWithValue("@RelatedtoPEP", "");
                        cmd.Parameters.AddWithValue("@RiskParameter", "");

                        //Identity Proof Table

                        cmd.Parameters.AddWithValue("@Proprietor", "");
                        cmd.Parameters.AddWithValue("@ProprietorName", "");
                        cmd.Parameters.AddWithValue("@Form6061_PANNumber", "");
                        cmd.Parameters.AddWithValue("@Form6061_PANNumber_Text", "");
                        cmd.Parameters.AddWithValue("@TaxNumber", "");
                        cmd.Parameters.AddWithValue("@GSTNumber", "");
                        cmd.Parameters.AddWithValue("@TINIssueCountry", "");
                        cmd.Parameters.AddWithValue("@CountryofIncorporation", "");
                        cmd.Parameters.AddWithValue("@CountryofResidentasperTaxLaws", "");
                        cmd.Parameters.AddWithValue("@DateofBusinessCommencement", "");
                        cmd.Parameters.AddWithValue("@PlaceofIncorporation", "");
                        cmd.Parameters.AddWithValue("@NonIndComAddressType", "");
                        cmd.Parameters.AddWithValue("@NonIndComAddress1", "");
                        cmd.Parameters.AddWithValue("@NonIndComAddress2", "");
                        cmd.Parameters.AddWithValue("@NonIndComCountry", "");
                        cmd.Parameters.AddWithValue("@NonIndComState", "");
                        cmd.Parameters.AddWithValue("@NonIndComCity", "");
                        cmd.Parameters.AddWithValue("@NonIndComPinCode", "");
                        cmd.Parameters.AddWithValue("@NonIndComPostOffice", "");

                        //Address Proof 

                        cmd.Parameters.AddWithValue("@NonIndPerAddressType", "");
                        cmd.Parameters.AddWithValue("@NonIndPerAddress1", "");
                        cmd.Parameters.AddWithValue("@NonIndPerAddress2", "");
                        cmd.Parameters.AddWithValue("@NonIndPerCountry", "");
                        cmd.Parameters.AddWithValue("@NonIndPerState", "");
                        cmd.Parameters.AddWithValue("@NonIndPerCity", "");
                        cmd.Parameters.AddWithValue("@NonIndPerPinCode", "");
                        cmd.Parameters.AddWithValue("@NonIndPerPostOffice", "");




                        
                        // Open the connection and execute the command
                        con.Open();
                        cmd.ExecuteNonQuery();
                        con.Close();

                        Ind_lblMessage.Text = "User data saved successfully!";
                    }
                }
            }
            catch (Exception ex)
            {
                Ind_lblMessage.Text = "Error saving user data: " + ex.Message;
            }
        }


        //Save User Uploaded Document (Aadhar, PAN, Driving, VOter ID)
        private void SaveUserDocuments(string referenceID)
        {
            //string connectionString = ConfigurationManager.ConnectionStrings["NewUserData"].ConnectionString;
            string connectionString = Session["ConnStr"]?.ToString();
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("pr_a_UserDocumentsAddUpdate", con))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;

                        // Convert Aadhar Number (assuming txtAadharNo is a TextBox)
                        long aadharNumber = long.Parse(Ind_txtAadharNo.Text.Trim());

                        // Convert uploaded files to byte arrays
                        byte[] CustomerPhoto = GetFileBytes(Ind_CustomerPhoto);
                        byte[] CustomerSignature = GetFileBytes(Ind_CustomerSignature);
                        byte[] aadharCard = GetFileBytes(Ind_AadhaarCard);
                        byte[] addressProof = GetFileBytes(Ind_CommAddressProof);

                        // Address Proof Type
                        string addressProofType = Ind_ddlAddressProof.SelectedItem.Text;

                        // Add parameters
                        cmd.Parameters.AddWithValue("@BankId", 0);
                        cmd.Parameters.AddWithValue("@ClientType", 1);
                        cmd.Parameters.AddWithValue("@CustomerRefNumber", referenceID);
                        cmd.Parameters.AddWithValue("@Name", Ind_txtFullName.Text);
                        cmd.Parameters.AddWithValue("@AadharNumber", Ind_txtAadharNo.Text);
                        cmd.Parameters.AddWithValue("@AddressProofType", Ind_ddlAddressProof.Text);

                        cmd.Parameters.AddWithValue("@CustomerPhoto", (object)CustomerPhoto ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@CustomerSignature", (object)CustomerSignature ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@AadharCard", (object)aadharCard ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@AddressProofDocument", (object)addressProof ?? DBNull.Value);
                        

                        // Execute
                        con.Open();
                        cmd.ExecuteNonQuery();
                        Ind_lblMessage.Text = Ind_lblMessage.Text + "User documents saved successfully.";

                    }
                }
            }
            catch (Exception ex)
            {
                Ind_lblMessage.Text = "Error saving user Documents: " + ex.Message;
            }
        }

        private byte[] GetFileBytes(FileUpload fileUpload)
        {
            if (fileUpload.HasFile)
            {
                using (BinaryReader br = new BinaryReader(fileUpload.PostedFile.InputStream))
                {
                    return br.ReadBytes(fileUpload.PostedFile.ContentLength);
                }
            }
            return null;
        }

        //Fetch IP address of User
        public string GetClientIPAddress()
        {
            string ip = HttpContext.Current.Request.ServerVariables["REMOTE_ADDR"];

            // Optional: Handle localhost case
            if (ip == "::1" || ip == "127.0.0.1")
            {
                ip = GetLocalNetworkIPAddress();
            }

            return ip;
        }

        //Fetch IP address on local host
        public string GetLocalNetworkIPAddress()
        {
            var host = System.Net.Dns.GetHostEntry(System.Net.Dns.GetHostName());

            foreach (var ip in host.AddressList)
            {
                if (ip.AddressFamily == System.Net.Sockets.AddressFamily.InterNetwork)
                {
                    return ip.ToString();
                }
            }

            return "Unable to determine IP";
        }


        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                if (!Ind_AadhaarCard.HasFile)
                {
                    Ind_lblAadhaarCard.Text = "Please select a file.";
                    return;
                }

                string uploadsFolder = Server.MapPath("~/Uploads/");
                if (!Directory.Exists(uploadsFolder))
                {
                    Directory.CreateDirectory(uploadsFolder);
                }

                string filePath = Path.Combine(uploadsFolder, Path.GetFileName(Ind_AadhaarCard.FileName));
                Ind_AadhaarCard.SaveAs(filePath);

                string fileExtension = Path.GetExtension(Ind_AadhaarCard.FileName).ToLower();
                string extractedText = "";
                string tessDataPath = Server.MapPath("~/tessdata/");

                if (!Directory.Exists(tessDataPath))
                {
                    Ind_lblAadhaarCard.Text = "Error: tessdata folder not found!";
                    return;
                }

                if (fileExtension == ".pdf")
                {
                    extractedText = ExtractTextFromPDF(filePath, tessDataPath);
                }
                else if (fileExtension == ".jpg" || fileExtension == ".jpeg" || fileExtension == ".png")
                {
                    Ind_imgAadhaarCard.ImageUrl = "~/Uploads/" + Path.GetFileName(Ind_AadhaarCard.FileName);

                    string processedImagePath = PreprocessImage(filePath);
                    if (string.IsNullOrEmpty(processedImagePath))
                    {
                        Ind_lblAadhaarCard.Text = "Error processing image.";
                        return;
                    }

                    extractedText = PerformOCR(processedImagePath, tessDataPath);
                }
                else
                {
                    Ind_lblAadhaarCard.Text = "Please upload a valid image or PDF file.";
                    return;
                }

                string name = ExtractFullName(extractedText)?.ToLower().Replace(" ", "") ?? "";
                string dob = ExtractData(extractedText, "\\d{2}/\\d{2}/\\d{4}")?.Replace(" ", "") ?? "";
                string gender = ExtractData(extractedText, "\\b(MALE|FEMALE|OTHER)\\b")?.ToLower().Replace(" ", "") ?? "";
                string aadhaarNumber = ExtractData(extractedText, "\\b\\d{4}\\s\\d{4}\\s\\d{4}\\b")?.Replace(" ", "") ?? "";

                string userName = Ind_txtFullName.Text?.ToLower().Replace(" ", "") ?? "";
                string userDOB = Ind_txtDOB.Text?.Replace(" ", "") ?? "";
                string userGender = Ind_ddlGender.SelectedValue?.ToLower().Replace(" ", "") ?? "";
                string userAadhaar = Ind_txtAadharNo.Text?.Replace(" ", "") ?? "";

                string formattedExtractedDOB = ConvertToStandardDate(dob);
                string formattedUserDOB = ConvertToStandardDate(userDOB);

                List<string> mismatches = new List<string>();

                //Commented to insert new and dummy Data--------------------------------------------------------------------------------------------------------
                //if (!userName.Contains(name))
                //    mismatches.Add($"Name Mismatch: Expected '{name}', Found '{userName}'");

                //if (formattedUserDOB != formattedExtractedDOB)
                //    mismatches.Add($"DOB Mismatch: Expected '{formattedExtractedDOB}', Found '{userDOB}'");

                //if (userGender != gender)
                //    mismatches.Add($"Gender Mismatch: Expected '{gender}', Found '{userGender}'");

                //if (userAadhaar != aadhaarNumber)
                //    mismatches.Add($"Aadhaar Number Mismatch: Expected '{aadhaarNumber}', Found '{userAadhaar}'");

                if (mismatches.Count > 0)
                {
                    string mismatchMessage = "Aadhaar details do not match:\\n\\n" + string.Join("\\n", mismatches);

                    string safeMismatchMessage = HttpUtility.JavaScriptStringEncode(mismatchMessage);

                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "mismatchAlert", $"alert('{safeMismatchMessage}');", true);
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "mismatchAlert", "alert('Not Onboarded');", true);
                }
                else
                {
                    string UID = GenerateReferenceID();
                    //string successMessage = "✅ All Aadhaar details matched successfully!\\n\\n" + $"Trusted ID: {UID}\\n" +
                    //$"Name: {name}\\nDOB: {formattedExtractedDOB}\\nGender: {gender}\\nAadhaar: {aadhaarNumber}";

                    //string safeSuccessMessage = HttpUtility.JavaScriptStringEncode(successMessage);

                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "successAlert", $"alert('{safeSuccessMessage}');", true);
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "successAlert", $"alert('Successfully Onboarded');", true);

                    SendEmail(Ind_txtEmail.Text, UID);

                    SaveUserDocuments(UID);
                    SaveUserData(UID);
                    //Session["AadhaarMessage"] = "Form submitted successfully!";
                }
            }
            catch (Exception ex)
            {
                Ind_lblMessage.Text = "Error: " + ex.Message;
                Ind_lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }



        private string ConvertToStandardDate(string date)
        {
            DateTime parsedDate;

            if (DateTime.TryParseExact(date, new string[] { "dd/MM/yyyy", "MM/dd/yyyy", "yyyy-MM-dd" },
                                       CultureInfo.InvariantCulture, DateTimeStyles.None, out parsedDate))
            {
                return parsedDate.ToString("yyyy-MM-dd"); // Convert to standard format
            }

            return date; // Return original if parsing fails
        }




        private string ExtractTextFromPDF(string pdfPath, string tessDataPath)
        {
            string extractedText = "";
            string uploadedImagePath = "";

            using (var document = PdfDocument.Load(pdfPath))
            {
                for (int i = 0; i < document.PageCount; i++)
                {
                    using (var image = document.Render(i, 300, 300, PdfRenderFlags.Grayscale))
                    {
                        string tempImagePath = "~/Uploads/temp_page" + i + ".png";
                        string serverImagePath = Server.MapPath(tempImagePath);
                        image.Save(serverImagePath, System.Drawing.Imaging.ImageFormat.Png);

                        if (i == 0)
                        {
                            uploadedImagePath = tempImagePath;
                        }

                        extractedText += PerformOCR(serverImagePath, tessDataPath) + "\n";
                    }
                }
            }

            if (!string.IsNullOrEmpty(uploadedImagePath))
            {
                Ind_imgAadhaarCard.ImageUrl = uploadedImagePath;
            }

            return extractedText;
        }

        private string PreprocessImage(string imagePath)
        {
            string processedImagePath = Path.Combine(Path.GetDirectoryName(imagePath), Guid.NewGuid().ToString() + ".png");

            using (Bitmap bitmap = new Bitmap(imagePath))
            {
                using (Bitmap grayscaleImage = ConvertToGrayscale(bitmap))
                {
                    using (MemoryStream ms = new MemoryStream())
                    {
                        grayscaleImage.Save(ms, System.Drawing.Imaging.ImageFormat.Png);
                        File.WriteAllBytes(processedImagePath, ms.ToArray());
                    }
                }
            }

            return processedImagePath;
        }

        private string PerformOCR(string imagePath, string tessDataPath)
        {
            using (var engine = new TesseractEngine(tessDataPath, "eng+hin", EngineMode.LstmOnly))
            {
                engine.SetVariable("tessedit_pageseg_mode", "6");
                using (var img = Pix.LoadFromFile(imagePath))
                {
                    using (var page = engine.Process(img))
                    {
                        return page.GetText();
                    }
                }
            }
        }

        private Bitmap ConvertToGrayscale(Bitmap bitmap)
        {
            Bitmap grayscaleBitmap = new Bitmap(bitmap.Width, bitmap.Height);

            using (Graphics g = Graphics.FromImage(grayscaleBitmap))
            using (ImageAttributes attributes = new ImageAttributes())
            {
                ColorMatrix colorMatrix = new ColorMatrix(new float[][]
                {
                    new float[] {0.3f, 0.3f, 0.3f, 0, 0},
                    new float[] {0.59f, 0.59f, 0.59f, 0, 0},
                    new float[] {0.11f, 0.11f, 0.11f, 0, 0},
                    new float[] {0, 0, 0, 1, 0},
                    new float[] {0, 0, 0, 0, 1}
                });

                attributes.SetColorMatrix(colorMatrix);
                g.DrawImage(bitmap, new Rectangle(0, 0, bitmap.Width, bitmap.Height),
                            0, 0, bitmap.Width, bitmap.Height, GraphicsUnit.Pixel, attributes);
            }

            return grayscaleBitmap;
        }

        private string ExtractFullName(string input)
        {
            // Improved regex to match Indian names commonly found in Aadhaar
            string namePattern = @"([A-Z][a-z]+(?:\s[A-Z][a-z]+){1,2})";
            MatchCollection matches = Regex.Matches(input, namePattern);

            if (matches.Count > 0)
            {
                return matches[0].Value.Trim(); // Return the first matched name
            }
            return "Name not detected";
        }

        private string ExtractData(string input, string pattern)
        {
            Match match = Regex.Match(input, pattern);
            return match.Success ? match.Value.Trim() : null;
        }

        public class SiteMaster
        {
            public static explicit operator SiteMaster(MasterPage v)
            {
                throw new NotImplementedException();
            }
        }
    }
}