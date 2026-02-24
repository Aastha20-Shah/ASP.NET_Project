using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BloodDonation
{
    public partial class Registration : System.Web.UI.Page
    {

        SqlConnection con = new SqlConnection(
           @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\AASTHA\source\web\BloodDonation\App_Data\BloodDonation.mdf;Integrated Security=True");
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string fullName = txtFullName.Text.Trim();
            string gender = rbMale.Checked ? "Male" :
                            rbFemale.Checked ? "Female" : "Other";
            string bloodGroup = ddlBloodGroup.SelectedValue;
            string age = txtAge.Text.Trim();
            string weight = txtWeight.Text.Trim();
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();
            string confirmPassword = txtConfirmPassword.Text.Trim();
            string contact = txtContactNumber.Text.Trim();
            string address = txtAddress.Text.Trim();

            // 2️⃣ Check password match
            if (password != confirmPassword)
            {
                lblStatus.Text = "Passwords do not match!";
                return;
            }

            try
            {
                // 3️⃣ Open connection
                con.Open();

                // 4️⃣ Insert query
                string query = "INSERT INTO DonorRegistration (FullName, Gender, BloodGroup, Age, Weight, Email, Password, ContactNumber, Address) " +
                               "VALUES (@FullName, @Gender, @BloodGroup, @Age, @Weight, @Email, @Password, @Contact, @Address)";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@FullName", fullName);
                cmd.Parameters.AddWithValue("@Gender", gender);
                cmd.Parameters.AddWithValue("@BloodGroup", bloodGroup);
                cmd.Parameters.AddWithValue("@Age", age);
                cmd.Parameters.AddWithValue("@Weight", weight);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Password", password);  // ⚠️ Plain text for now
                cmd.Parameters.AddWithValue("@Contact", contact);
                cmd.Parameters.AddWithValue("@Address", address);

                int rows = cmd.ExecuteNonQuery();

                if (rows > 0)
                {
                    Response.Redirect("Login.aspx");
                }
                else
                {
                    lblStatus.Text = "Something went wrong, please try again.";
                }
            }
            catch (Exception ex)
            {
                lblStatus.Text = "Error: " + ex.Message;
            }
            finally
            {
                // 5️⃣ Close connection
                con.Close();
            }
        }
    }
}