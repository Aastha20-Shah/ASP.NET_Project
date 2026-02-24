using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BloodDonation
{
    public partial class Contact : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(
           @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\AASTHA\source\web\BloodDonation\App_Data\BloodDonation.mdf;Integrated Security=True");
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserRole"] != null)
            {
                string userRole = Session["UserRole"].ToString();

                // If the logged-in user is a Receiver...
                if (userRole == "Receiver")
                {
                    // ...show the "REQUEST BLOOD" link.
                    liDonorSearch.Visible = true;
                    liDonateBlood.Visible = false;
                }
                // If the logged-in user is a Donor (or any other type)...
                else
                {
                    // ...show the "DONATE BLOOD" link.
                    liDonorSearch.Visible = false;
                    liDonateBlood.Visible = true;
                }
            }
            else
            {
                // If NO ONE is logged in (Session is empty), show the "DONATE BLOOD" 
                // link by default to encourage new donors.
                liDonorSearch.Visible = false;
                liDonateBlood.Visible = true;
            }

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                con.Open();

                string query = "INSERT INTO ContactMessages (Name, Email, Subject, MessageText) VALUES (@Name, @Email, @Subject, @Message)";
                cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@Subject", txtSubject.Text.Trim());
                cmd.Parameters.AddWithValue("@Message", txtMessage.Text.Trim());

                int result = cmd.ExecuteNonQuery();

                if (result > 0)
                {
                    Response.Write("<script>alert('✅ Your message has been sent successfully!');</script>");
                    txtName.Text = "";
                    txtEmail.Text = "";
                    txtSubject.Text = "";
                    txtMessage.Text = "";
                }
                else
                {
                    Response.Write("<script>alert('❌ Failed to send your message. Try again!');</script>");
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error: " + ex.Message.Replace("'", "") + "');</script>");
            }
            finally
            {
                con.Close();
            }
        }
    }
}
