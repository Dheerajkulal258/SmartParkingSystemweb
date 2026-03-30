using System;

namespace CarParking
{
    public partial class Payment : System.Web.UI.Page
    {
        protected void btnPay_Click(object sender, EventArgs e)
        {
            lblMsg.Text = "Payment Successful! Your slot is confirmed.";
        }
    }
}