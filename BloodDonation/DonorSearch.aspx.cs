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
    public partial class DonorSearch : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(
           @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\AASTHA\source\web\BloodDonation\App_Data\BloodDonation.mdf;Integrated Security=True");
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                gvDonors.DataSource = null;
                gvDonors.DataBind();
            }
        }

        protected void btnSubmitRequest_Click(object sender, EventArgs e)
        {
            try
            {
                string query = "SELECT DonorID, FullName, BloodGroup, CityState, ContactNumber FROM Donors WHERE BloodGroup = @BloodGroup AND CityState LIKE '%' + @City + '%'";
                using (cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@BloodGroup", ddlBloodGroup.SelectedValue);
                    cmd.Parameters.AddWithValue("@City", txtCity.Text.Trim());

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvDonors.DataSource = dt;
                    gvDonors.DataBind();

                    if (dt.Rows.Count == 0)
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "alert",
                            "alert('No donors found for your search.');", true);
                    }
                }
            }
            catch (Exception ex)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "alert",
                    "alert('Error: " + ex.Message.Replace("'", "\\'") + "');", true);
            }
        }

        protected void gvDonors_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Donate")
            {
                int donorId = Convert.ToInt32(e.CommandArgument);

                try
                {
                    string query = "DELETE FROM Donors WHERE DonorID=@DonorID";
                    using (cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@DonorID", donorId);
                        con.Open();
                        cmd.ExecuteNonQuery();
                        con.Close();
                    }

                    ClientScript.RegisterStartupScript(this.GetType(), "alert",
                        "alert('Donor marked as donated and removed.');", true);

                    // Refresh search results
                    btnSubmitRequest_Click(null, null);
                }
                catch (Exception ex)
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "alert",
                        "alert('Error: " + ex.Message.Replace("'", "\\'") + "');", true);
                }
                finally
                {
                    if (con.State == ConnectionState.Open) con.Close();
                }
            }
        }
    }
}