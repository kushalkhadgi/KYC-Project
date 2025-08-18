using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

namespace Trust_Project.Header
{
    public partial class Branch_Creation : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            LoadClientBankDetails();
            if (!IsPostBack)
            {
                PopulateCountryDropdown(ddlCountry);
            }
        }


        //Load Table From Database
        private void LoadClientBankDetails()
        {
            using (SqlConnection con = new SqlConnection(GlobalVariables.ConnectionString))
            {
                string query = @"SELECT
                        bc.BranchID,
                        bc.BranchName,
                        bc.Address1,
                        bc.Address2,
                        bc.Address3,
                        ct.CountryName,
                        st.StateName,
                        dt.DistrictName,
                        bc.Pincode
                    FROM
                        [ClientBankDB].[dbo].[Branch Creation] bc
                    INNER JOIN
                        [NewUserData].[dbo].[ddlCountryTable] ct ON bc.Country = ct.CountryID
                    INNER JOIN
                        [NewUserData].[dbo].[ddlStateTable] st ON bc.State = st.StateID
                    INNER JOIN
                        [NewUserData].[dbo].[ddlDistrictTable] dt ON bc.District = dt.DistrictID;";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                // Bind data to GridView instead of Repeater
                rptBranchCreation.DataSource = dt;
                rptBranchCreation.DataBind();
            }
        }


        //Delete Form Data 
        protected void btnDelete_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtBranchName.Text) ||
                string.IsNullOrWhiteSpace(txtAddress1.Text) ||
                string.IsNullOrWhiteSpace(txtAddress2.Text) ||
                string.IsNullOrWhiteSpace(txtAddress3.Text) ||
                string.IsNullOrWhiteSpace(ddlState.SelectedValue) ||
                string.IsNullOrWhiteSpace(ddlDistrict.SelectedValue) ||
                string.IsNullOrWhiteSpace(txtPincode.Text))
            {
                return; 
            }

            // Ensure Branch ID is available
            if (string.IsNullOrEmpty(hdnBranchID.Value))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Error: Branch ID Does not found!');", true);
                return;
            }

            string branchid = hdnBranchID.Value;
            if (string.IsNullOrEmpty(GlobalVariables.ConnectionString))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Database connection error. Please check Web.config.');", true);
                return;
            }

            string query = "DELETE FROM [Branch Creation] WHERE BranchID = @BranchID";

            using (SqlConnection conn = new SqlConnection(GlobalVariables.ConnectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@BranchID", branchid);

                    try
                    {
                        conn.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Branch record deleted successfully!');", true);

                            // Clear fields after deletion
                            ClearControls(form1);
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Delete failed. No Branch Found with Entered NAme.');", true);
                        }
                    }
                    catch (Exception ex)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", $"alert('Error: {ex.Message}');", true);
                    }
                }
            }
            LoadClientBankDetails();
        }

        //Update Form Data
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(hdnBranchID.Value))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Error: Branch ID do not Found!');", true);
                return;
            }

            string branchid = hdnBranchID.Value;

            if (string.IsNullOrEmpty(GlobalVariables.ConnectionString))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Database connection error. Please check Web.config.');", true);
                return;
            }

            string query = @"UPDATE [Branch Creation]
                     SET BranchName = @BranchName,
                         Address1 = @Address1,
                         Address2 = @Address2,
                         Address3 = @Address3,
                         Country = @Country,
                         State = @State,
                         District = @District,
                         Pincode = @Pincode
                     WHERE BranchID = @BranchID";

            using (SqlConnection conn = new SqlConnection(GlobalVariables.ConnectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@BranchName", txtBranchName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Address1", txtAddress1.Text.Trim());
                    cmd.Parameters.AddWithValue("@Address2", txtAddress2.Text);
                    cmd.Parameters.AddWithValue("@Address3", txtAddress3.Text);
                    cmd.Parameters.AddWithValue("@Country", ddlCountry.Text.Trim());
                    cmd.Parameters.AddWithValue("@State", ddlState.Text.Trim());
                    cmd.Parameters.AddWithValue("@District", ddlDistrict.Text.Trim());
                    cmd.Parameters.AddWithValue("@Pincode", txtPincode.Text.Trim());
                    cmd.Parameters.AddWithValue("@BranchID", hdnBranchID.Value);

                    try
                    {
                        conn.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Branch details updated successfully!');", true);
                            ClearControls(form1);
                            LoadClientBankDetails();
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Update failed. No record found for the given GUID.');", true);
                        }
                    }
                    catch (Exception ex)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", $"alert('Error: {ex.Message}');", true);
                    }
                }
            }
            LoadClientBankDetails();
        }

        //Clear Form Fields
        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearControls(form1);
        }

        private void ClearControls(Control parent)
        {
            foreach (Control ctrl in parent.Controls)
            {
                if (ctrl is TextBox textBox)
                {
                    textBox.Text = ""; // Clear TextBox
                }
                else if (ctrl is DropDownList dropDownList)
                {
                    if (dropDownList.Items.Count > 0)
                    {
                        dropDownList.SelectedIndex = 0; // Reset Dropdown to First Option
                    }
                }
                else if (ctrl.HasControls())
                {
                    ClearControls(ctrl); // Recursive call for nested controls
                }
            }
        }

        //Save Data into Database
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtBranchName.Text) ||
                string.IsNullOrWhiteSpace(txtAddress1.Text) ||
                string.IsNullOrWhiteSpace(txtAddress2.Text) ||
                string.IsNullOrWhiteSpace(ddlCountry.SelectedValue) ||
                string.IsNullOrWhiteSpace(ddlState.SelectedValue) ||
                string.IsNullOrWhiteSpace(ddlDistrict.SelectedValue) ||
                string.IsNullOrWhiteSpace(txtPincode.Text))
            {
                return;
            }

            if (string.IsNullOrEmpty(GlobalVariables.ConnectionString))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Database connection error. Please check Web.config.');", true);
                return;
            }

            string query = @"INSERT INTO [Branch Creation] 
                     (BranchName, Address1, Address2, Address3, Country, State, District, Pincode) 
                     VALUES 
                     (@BranchName, @Address1, @Address2, @Address3, @Country, @State, @District, @Pincode)";

            using (SqlConnection conn = new SqlConnection(GlobalVariables.ConnectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@BranchName", txtBranchName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Address1", txtAddress1.Text.Trim());
                    cmd.Parameters.AddWithValue("@Address2", txtAddress2.Text.Trim());
                    cmd.Parameters.AddWithValue("@Address3", txtAddress3.Text.Trim() ?? "");
                    cmd.Parameters.AddWithValue("@Country", ddlCountry.SelectedValue);
                    cmd.Parameters.AddWithValue("@State", ddlState.SelectedValue);
                    cmd.Parameters.AddWithValue("@District", ddlDistrict.SelectedValue);
                    cmd.Parameters.AddWithValue("@Pincode", txtPincode.Text.Trim());

                    try
                    {
                        conn.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Branch saved successfully!');", true);
                            ClearControls(form1);
                            LoadClientBankDetails();
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Save failed.');", true);
                        }
                    }
                    catch (Exception ex)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", $"alert('Error: {ex.Message}');", true);
                    }
                }
            }
        }


        private void PopulateCountryDropdown(DropDownList ddlCountry)
        {
            ddlCountry.Items.Clear();
            ddlCountry.Items.Add(new ListItem("-- Select Country --", "0"));

            string connectionString = ConfigurationManager.ConnectionStrings["NewUserData"].ConnectionString;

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

            // Find the related state and district dropdowns
            DropDownList ddlState = (DropDownList)ddlCountry.NamingContainer.FindControl("ddlState");
            DropDownList ddlDistrict = (DropDownList)ddlCountry.NamingContainer.FindControl("ddlDistrict");

            string connectionString = ConfigurationManager.ConnectionStrings["NewUserData"].ConnectionString;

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

            // Find the related district dropdown
            DropDownList ddlDistrict = (DropDownList)ddlState.NamingContainer.FindControl("ddlDistrict");

            string connectionString = ConfigurationManager.ConnectionStrings["NewUserData"].ConnectionString;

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

    }
}