using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BloodDonation
{
    public partial class BloodCamp : System.Web.UI.Page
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

            string query = "SELECT CampName, Date, Timings, Address, City, State, Contact, MapLink FROM BloodCamps WHERE Date >= CAST(GETDATE() AS DATE)";

            if (!string.IsNullOrEmpty(state))
                query += " AND State = @State";
            if (!string.IsNullOrEmpty(city))
                query += " AND City LIKE @City";

            SqlCommand cmd = new SqlCommand(query, con);

            if (!string.IsNullOrEmpty(state))
                cmd.Parameters.AddWithValue("@State", state);
            if (!string.IsNullOrEmpty(city))
                cmd.Parameters.AddWithValue("@City", "%" + city + "%");

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            if (dt.Rows.Count > 0)
            {
                rptCamps.DataSource = dt;
                rptCamps.DataBind();
            }
            else
            {
                rptCamps.DataSource = null;
                rptCamps.DataBind();
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('❌ No camps found for the selected filters.');", true);
            }
        }
    }
}
       