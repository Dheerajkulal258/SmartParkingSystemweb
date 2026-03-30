using System;

namespace SmartParkingSystem
{
    public partial class UserDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔐 Protect page (VERY IMPORTANT)
            if (Session["User"] == null)
            {
                Response.Redirect("UserLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                // ✅ Show logged-in user
                lblUser.Text = Session["User"].ToString();
            }
        }

        // 🚗 Book Parking
        protected void btnBook_Click(object sender, EventArgs e)
        {
            Response.Redirect("BookParking.aspx");
        }

        // 📄 View Bookings
        protected void btnView_Click(object sender, EventArgs e)
        {
            Response.Redirect("MyBookings.aspx");
        }

        // 👤 Profile
        protected void btnProfile_Click(object sender, EventArgs e)
        {
            Response.Redirect("UserProfile.aspx");
        }

        // 🚪 Logout
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // 🧹 Clear session
            Session.Clear();
            Session.Abandon();

            // 🔄 Redirect to correct login page
            Response.Redirect("UserLogin.aspx");
        }
    }
}