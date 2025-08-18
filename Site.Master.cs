using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Trust_Project
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadActiveBankLogo(); 
            }
        }

        //Get Financial Year for Below Navbar
        public string GetFinancialYear()
        {
            int currentYear = DateTime.Now.Year;
            int currentMonth = DateTime.Now.Month;

            // Assuming financial year starts from April 1st
            if (currentMonth >= 4)
            {
                return currentYear + "-" + (currentYear + 1);
            }
            else
            {
                return (currentYear - 1) + "-" + currentYear;
            }
        }

        //Update Navbar text and logooo
        public void LoadActiveBankLogo()
        {
            using (SqlConnection conn = new SqlConnection(GlobalVariables.ConnectionString))
            {
                conn.Open();

                string query = "SELECT BankName, BankLogo FROM BankLogos WHERE isActive = 1;";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblNavbarTitle.Text = reader["BankName"].ToString();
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




    }
}