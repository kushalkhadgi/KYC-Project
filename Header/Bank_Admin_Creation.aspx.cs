using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Trust_Project.Header
{
    public partial class Bank_Admin_Creation : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDropdownFromDB(ddlClientList, "ClientBankDetails", "ClientName", "--Select Client Name--");
            }
        }

        //Load Dropdown From Database
        private void LoadDropdownFromDB(DropDownList ddl, string tableName, string columnName, string firstItemText = "--Select--")
        {
            using (SqlConnection con = new SqlConnection(GlobalVariables.ConnectionString))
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

        //Save the dataa in DB
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                string clientList = ddlClientList.SelectedValue;
                string username = txtUsername.Text.Trim();
                string email = txtEmail.Text.Trim();
                int result = 0;

                using (SqlConnection conn = new SqlConnection(GlobalVariables.ConnectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("ManageBankAdmin", conn))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.AddWithValue("@Action", "INSERT");
                        cmd.Parameters.AddWithValue("@ClientList", clientList);
                        cmd.Parameters.AddWithValue("@UserName", username);
                        cmd.Parameters.AddWithValue("@EmailId", email);

                        // Output parameter
                        SqlParameter outParam = new SqlParameter("@Result", SqlDbType.Int)
                        {
                            Direction = ParameterDirection.Output
                        };
                        cmd.Parameters.Add(outParam);

                        conn.Open();
                        cmd.ExecuteNonQuery();
                        result = Convert.ToInt32(outParam.Value);
                        conn.Close();
                    }
                }

                if (result == 1)
                {
                    Ind_lblMessage.Text = "Admin created successfully!";
                    Ind_lblMessage.ForeColor = System.Drawing.Color.White;
                    Ind_lblMessage.BackColor = System.Drawing.Color.LightSeaGreen;
                    btnClear_Click(sender, e);
                }
                else
                {
                    Ind_lblMessage.Text = "Error: Username or Email already exists!";
                    Ind_lblMessage.ForeColor = System.Drawing.Color.White;
                    Ind_lblMessage.BackColor = System.Drawing.Color.IndianRed;
                }
            }
            catch (Exception ex)
            {
                Ind_lblMessage.Text = "Error: " + ex.Message;
                Ind_lblMessage.ForeColor = System.Drawing.Color.White;
                Ind_lblMessage.BackColor = System.Drawing.Color.IndianRed;
            }
        }



        protected void btnClear_Click(object sender, EventArgs e)
        {
            // Clear the dropdown selection
            ddlClientList.ClearSelection();

            // Clear text fields
            txtEmail.Text = "";
            txtUsername.Text = "";

            // Optionally, reset dropdown to a default value
            if (ddlClientList.Items.Count > 0)
            {
                ddlClientList.SelectedIndex = 0;
            }
        }

    }
}