using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Trust_Project
{
    public partial class System_Admin_Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            // Hardcoded Username & Password
            string correctUsername = "admin";
            string correctPassword = "a";

            if (txtUsername.Text == correctUsername && txtPassword.Text == correctPassword)
            {
                Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                Ind_lblMessage.BackColor = System.Drawing.Color.LightGreen;
                Ind_lblMessage.Text = "Login successful! Welcome, " + txtUsername.Text;

                Response.Redirect("~/Header/Client_Bank_Config.aspx");
            }
            else
            {
                Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                Ind_lblMessage.BackColor = System.Drawing.Color.IndianRed;
                Ind_lblMessage.Text = "Invalid username or password!";
            }
        }
    }
}