using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BloodDonation
{
    public partial class BloodBank : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(
           @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\AASTHA\source\web\BloodDonation\App_Data\BloodDonation.mdf;Integrated Security=True");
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

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string state = ddlState.SelectedValue;
            string city = txtCity.Text.Trim();
            string bloodGroup = ddlBloodGroup.SelectedValue;

            string query = "SELECT BankName, Address, Phone, Timings, AvailableGroups FROM BloodBanks WHERE 1=1";

            if (!string.IsNullOrEmpty(state))
                query += " AND State = @State";
            if (!string.IsNullOrEmpty(city))
                query += " AND City LIKE @City";
            if (!string.IsNullOrEmpty(bloodGroup))
                query += " AND AvailableGroups LIKE @BloodGroup";

            SqlCommand cmd = new SqlCommand(query, con);

            if (!string.IsNullOrEmpty(state))
                cmd.Parameters.AddWithValue("@State", state);
            if (!string.IsNullOrEmpty(city))
                cmd.Parameters.AddWithValue("@City", "%" + city + "%");
            if (!string.IsNullOrEmpty(bloodGroup))
                cmd.Parameters.AddWithValue("@BloodGroup", "%" + bloodGroup + "%");

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                rptResults.DataSource = dt;
                rptResults.DataBind();
            }
            else
            {
                string cityCheckQuery = "SELECT COUNT(*) FROM BloodBanks WHERE City LIKE @CityOnly";
                SqlCommand cityCmd = new SqlCommand(cityCheckQuery, con);
                cityCmd.Parameters.AddWithValue("@CityOnly", "%" + city + "%");

                con.Open();
                int cityCount = (int)cityCmd.ExecuteScalar();
                con.Close();

                if (cityCount == 0)
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('❌ No blood banks found in this city.');", true);
                }
                else
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('⚠️ This blood group is not available in this city.');", true);
                }

                rptResults.DataSource = null;
                rptResults.DataBind();
            }
        }
    }
}
      