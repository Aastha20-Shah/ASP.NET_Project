using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BloodDonation
{
    public partial class DonateBlood : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(
           @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\AASTHA\source\web\BloodDonation\App_Data\BloodDonation.mdf;Integrated Security=True");
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            int age;
            if (!int.TryParse(txtAge.Text, out age))
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert",
            "alert('Please enter a valid age.');", true);
                return;
            }
            if (age < 18 || age > 65)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert",
                    "alert('Age must be between 18 and 65.');", true);
                return; // 🚀 stop here, don’t insert into DB
            }

            try
            {
                if (con.State == System.Data.ConnectionState.Closed)
                    con.Open();

                string query = @"INSERT INTO Donors 
                                (FullName, Age, BloodGroup, ContactNumber, CityState, Status) 
                                VALUES (@FullName, @Age, @BloodGroup, @ContactNumber, @CityState, 'Available')";

                cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@FullName", txtFullName.Text.Trim());
                cmd.Parameters.AddWithValue("@Age",age);
                cmd.Parameters.AddWithValue("@BloodGroup", ddlBloodGroup.SelectedValue);
                cmd.Parameters.AddWithValue("@ContactNumber", txtContactNumber.Text.Trim());
                cmd.Parameters.AddWithValue("@CityState", txtCityState.Text.Trim());

                cmd.ExecuteNonQuery();

                ScriptManager.RegisterStartupScript(this, GetType(), "showalert",
                    "alert('Donor registered successfully!');", true);

                ClearForm();
            }
            catch (Exception ex)
            {
                Response.Write("Error: " + ex.Message);
            }
            finally
            {
                con.Close();
            }
        }

        // Method to remove donor after donation
        protected void RemoveDonor(int donorId)
        {
            try
            {
                if (con.State == System.Data.ConnectionState.Closed)
                    con.Open();

                string query = "DELETE FROM Donors WHERE DonorID = @DonorID";
                cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@DonorID", donorId);

                cmd.ExecuteNonQuery();

                ScriptManager.RegisterStartupScript(this, GetType(), "showalert",
                    "alert('Donation completed, donor removed!');", true);
            }
            catch (Exception ex)
            {
                Response.Write("Error: " + ex.Message);
            }
            finally
            {
                con.Close();
            }
        }

        // Clear input fields after registration
        private void ClearForm()
        {
            txtFullName.Text = "";
            txtAge.Text = "";
            ddlBloodGroup.SelectedIndex = 0;
            txtContactNumber.Text = "";
            txtCityState.Text = "";
        }
    }
}