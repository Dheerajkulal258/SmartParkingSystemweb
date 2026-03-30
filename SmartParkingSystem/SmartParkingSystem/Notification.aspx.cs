using System;
using System.Web.UI;

namespace SmartParkingSystem
{
    public partial class Notification : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(txtNotify.Text))
            {
                lblMsg.Text = "✅ Notification Sent: " + txtNotify.Text;
                txtNotify.Text = "";
            }
            else
            {
                lblMsg.Text = "❌ Please enter a message!";
            }
        }
    }
}