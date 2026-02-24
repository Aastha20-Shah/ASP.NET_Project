using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BloodDonation
{ 
    public partial class feedback : System.Web.UI.Page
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

                // Get selected rating (1-5 stars)
                int rating = 0;
                if (rating1.Checked) rating = 1;
                else if (rating2.Checked) rating = 2;
                else if (rating3.Checked) rating = 3;
                else if (rating4.Checked) rating = 4;
                else if (rating5.Checked) rating = 5;

                string query = "INSERT INTO Feedback (FullName, Email, FeedbackType, Comments, Rating) VALUES (@Name, @Email, @Type, @Comments, @Rating)";
                cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@Type", ddlFeedbackType.SelectedItem.Text);
                cmd.Parameters.AddWithValue("@Comments", txtComments.Text.Trim());
                cmd.Parameters.AddWithValue("@Rating", rating);

                int result = cmd.ExecuteNonQuery();

                if (result > 0)
                {
                    Response.Write("<script>alert('✅ Thank you for your feedback!');</script>");

                    // Clear fields
                    txtName.Text = "";
                    txtEmail.Text = "";
                    txtComments.Text = "";
                    ddlFeedbackType.SelectedIndex = 0;
                }
                else
                {
                    Response.Write("<script>alert('❌ Failed to submit feedback. Try again!');</script>");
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
