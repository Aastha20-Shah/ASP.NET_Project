using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BloodDonation
{
    public partial class Login : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(
           @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\AASTHA\source\web\BloodDonation\App_Data\BloodDonation.mdf;Integrated Security=True");
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string role = hiddenRole.Value;


            Session["UserRole"] = role;


            //Response.Redirect("index.aspx");

            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            try
            {
                con.Open();
                string query = "SELECT COUNT(*) FROM DonorRegistration WHERE Email=@Email AND Password=@Password";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Password", password);

                int count = (int)cmd.ExecuteScalar();

                if (count > 0)
                {
                    lblStatus.ForeColor = System.Drawing.Color.Green;
                    lblStatus.Text = "Login Successful!";
                    // redirect to dashboard page
                    Response.Redirect("index.aspx");
                }
                else
                {
                    lblStatus.ForeColor = System.Drawing.Color.Red;
                    lblStatus.Text = "Invalid Email or Password.";
                }
            }
            catch (Exception ex)
            {
                lblStatus.ForeColor = System.Drawing.Color.Red;
                lblStatus.Text = "Error: " + ex.Message;
            }
            finally
            {
                con.Close();
            }
        }
    }
}

