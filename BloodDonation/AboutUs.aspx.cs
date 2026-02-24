using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BloodDonation
{
    public partial class AboutUs : System.Web.UI.Page
    {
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
    }
}
    
