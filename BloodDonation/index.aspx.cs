using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BloodDonation
{
    public partial class index : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserRole"] != null)
            {
                string userRole = Session["UserRole"].ToString();

                
                if (userRole == "Receiver")
                {
                    
                    liDonorSearch.Visible = true;
                    liDonateBlood.Visible = false;
                }
                
                else
                {
                    
                    liDonorSearch.Visible = false;
                    liDonateBlood.Visible = true;
                }
            }
            else
            {
                
                liDonorSearch.Visible = false;
                liDonateBlood.Visible = true;
            }
        }
    }
}