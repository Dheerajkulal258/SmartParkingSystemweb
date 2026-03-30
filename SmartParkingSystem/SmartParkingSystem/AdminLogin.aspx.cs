using System;

namespace SmartParkingSystem
{
    public partial class AdminLogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtAdmin.Text.Trim().ToLower();
            string password = txtPassword.Text.Trim();

            // ✅ FIXED COMPARISON
            if (username == "admin" && password == "admin")
            {
                Session["Admin"] = username;

                lblMsg.ForeColor = System.Drawing.Color.LightGreen;
                lblMsg.Text = "✅ Login Successful";

                Response.Redirect("AdminDashboard.aspx");
            }
            else
            {
                lblMsg.ForeColor = System.Drawing.Color.Yellow;
                lblMsg.Text = "❌ Invalid Login";

                // 🔍 DEBUG (temporary – remove later)
                lblMsg.Text += "<br/>Entered: " + username + " / " + password;
            }
        }
    }
}