using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Drawing;
using System.Net.Mail;
using System.Net;
using System.Web;
using System.Web.UI;
using System.Web.Services;
using System.Web.Script.Serialization;
using System.Web.Services.Description;
using System.Data;

namespace Trust_Project
{
    public partial class Bank_Admin_Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim(); 
            string password = txtPassword.Text.Trim();

            // SQL Query to check if the user exists
            string query = "SELECT COUNT(*) FROM [Bank Admin Creation] WHERE UserName = @username AND Password = @Password";

            try
            {
                using (SqlConnection conn = new SqlConnection(GlobalVariables.ConnectionString))
                {
                    conn.Open();
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@UserName", username);
                        cmd.Parameters.AddWithValue("@Password", password);

                        int userCount = (int)cmd.ExecuteScalar(); 

                        if (userCount > 0)
                        {
                            Ind_lblMessage.Text = "Login Successful!";
                            Ind_lblMessage.ForeColor = Color.Black;
                            Ind_lblMessage.BackColor = Color.LightGreen;
                        }
                        else
                        {
                            Ind_lblMessage.Text = "Invalid Email or Password!";
                            Ind_lblMessage.ForeColor = Color.Black;
                            Ind_lblMessage.BackColor = Color.IndianRed;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Handle unexpected errors
                Ind_lblMessage.Text = "An error occurred: " + ex.Message;
                Ind_lblMessage.ForeColor = Color.White;
                Ind_lblMessage.BackColor = Color.Red;
            }
        }


        protected void btnOTP_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string userEmail = "";

            try
            {
                using (SqlConnection conn = new SqlConnection(GlobalVariables.ConnectionString))
                {
                    conn.Open();

                    string query = "SELECT EmailId FROM [Bank Admin Creation] WHERE UserName = @UserName";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@UserName", username);
                        object result = cmd.ExecuteScalar();

                        if (result != null)
                        {
                            userEmail = result.ToString(); // Get email from DB

                            // Generate OTP
                            Random rnd = new Random();
                            string otp = rnd.Next(100000, 999999).ToString();
                            Session["OTP"] = otp;


                            string message = $"Dear {username},{Environment.NewLine}{Environment.NewLine}" +
                               $"The OTP for registration on Banking Software is: {otp}.{Environment.NewLine}{Environment.NewLine}" +
                               $"Thanks for using these Service.{Environment.NewLine}{Environment.NewLine}" +
                               $"********************************{Environment.NewLine}{Environment.NewLine}" +
                               $"This is an auto-generated email. Do not reply to this email.";


                            SendEmail(userEmail, message);

                            //Ind_lblMessage.Text = message;
                            Ind_lblMessage.Text = "Mail is Send to your Registered Email.";
                            Ind_lblMessage.ForeColor = Color.Black;
                            Ind_lblMessage.BackColor = Color.LightBlue;
                        }
                        else
                        {
                            Ind_lblMessage.Text = "Username not found!";
                            Ind_lblMessage.ForeColor = Color.Black;
                            Ind_lblMessage.BackColor = Color.IndianRed;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                Ind_lblMessage.Text = "Error: " + ex.Message;
                Ind_lblMessage.ForeColor = Color.White;
                Ind_lblMessage.BackColor = Color.LightSalmon;
            }
            Ind_lblMessage.Visible = true;  // Ensure visibility
            UpdatePanel1.Update();      // Force update of the panel containing Ind_lblMessage
        }


        private void SendEmail(string recipientEmail, string message)
        {
            try
            {
                // Fetch email & password from Web.config
                string smtpEmail = ConfigurationManager.AppSettings["SMTP_Email"];
                string smtpPassword = ConfigurationManager.AppSettings["SMTP_Password"];

                using (MailMessage mail = new MailMessage())
                {
                    mail.From = new MailAddress(smtpEmail);
                    mail.To.Add(recipientEmail);
                    mail.Subject = "Trust Software Validation";
                    mail.Body = message;
                    mail.IsBodyHtml = true;

                    using (SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587))
                    {
                        smtp.Credentials = new NetworkCredential(smtpEmail, smtpPassword);
                        smtp.EnableSsl = true; // Enable TLS/SSL
                        smtp.Send(mail); // Send the email
                    }
                }
            }
            catch (Exception ex)
            {
                Ind_lblMessage.Text = "Error sending email: " + ex.Message;
            }
        }

        protected void btnSetPassword_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string enteredOTP = txtOTP.Text.Trim();
            string newPassword = txtSetPassword.Text.Trim();
            string confirmPassword = txtVerifyPassword.Text.Trim();

            // Check if passwords match
            if (newPassword != confirmPassword)
            {
                Ind_lblMessage.Text = "Passwords do not match!";
                Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                Ind_lblMessage.BackColor = System.Drawing.Color.IndianRed;
                return;
            }

            // Retrieve the OTP from Session
            string sessionOTP = Session["OTP"] as string;

            if (sessionOTP == null || enteredOTP != sessionOTP)
            {
                Ind_lblMessage.Text = "Invalid OTP!";
                Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                Ind_lblMessage.BackColor = System.Drawing.Color.IndianRed;
                return;
            }

            try
            {
                int result = -1;

                using (SqlConnection conn = new SqlConnection(GlobalVariables.ConnectionString))
                {
                    using (SqlCommand cmd = new SqlCommand("ManageBankAdmin", conn))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.AddWithValue("@Action", "UPDATE_PASSWORD");
                        cmd.Parameters.AddWithValue("@UserName", username);
                        cmd.Parameters.AddWithValue("@Password", newPassword);

                        // Output parameter
                        SqlParameter outParam = new SqlParameter("@Result", SqlDbType.Int)
                        {
                            Direction = ParameterDirection.Output
                        };
                        cmd.Parameters.Add(outParam);

                        conn.Open();
                        cmd.ExecuteNonQuery();

                        // Check if the output parameter is null before conversion
                        if (outParam.Value != DBNull.Value)
                        {
                            result = Convert.ToInt32(outParam.Value);
                        }

                        conn.Close();
                    }
                }

                // Handle the result
                if (result == 1)
                {
                    Ind_lblMessage.Text = "Password updated successfully!";
                    Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                    Ind_lblMessage.BackColor = System.Drawing.Color.LightGreen;
                }
                else if (result == -1)
                {
                    Ind_lblMessage.Text = "Error: User not found!";
                    Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                    Ind_lblMessage.BackColor = System.Drawing.Color.IndianRed;
                }
            }
            catch (Exception ex)
            {
                Ind_lblMessage.Text = "Error: " + ex.Message;
                Ind_lblMessage.ForeColor = System.Drawing.Color.Black;
                Ind_lblMessage.BackColor = System.Drawing.Color.IndianRed;
            }
        }
    }
}


