using System;
using MongoDB.Driver;

namespace SmartParkingSystem
{
    public partial class UserLogin : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            try
            {
                var db = MongoDBHelper.GetDatabase();
                var collection = db.GetCollection<User>("Users");

                var filter = Builders<User>.Filter.And(
                    Builders<User>.Filter.Eq("Email", txtEmail.Text.Trim()),
                    Builders<User>.Filter.Eq("Password", txtPassword.Text.Trim())
                );

                var user = collection.Find(filter).FirstOrDefault();

                if (user != null)
                {
                    // 🔥 IMPORTANT FIX
                    Session["User"] = user.Email;

                    Response.Redirect("UserDashboard.aspx");
                }
                else
                {
                    lblMsg.Text = "❌ Invalid Login";
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "❌ " + ex.Message;
            }
        }
    }
}