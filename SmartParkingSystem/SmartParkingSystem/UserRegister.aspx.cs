using MongoDB.Driver;
using System;

namespace SmartParkingSystem
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            // 🔐 Confirm password check
            if (txtPassword.Text != txtConfirmPassword.Text)
            {
                lblMsg.ForeColor = System.Drawing.Color.Red;
                lblMsg.Text = "❌ Passwords do not match";
                return;
            }

            try
            {
                var db = MongoDBHelper.GetDatabase();
                var collection = db.GetCollection<User>("Users");

                var existing = collection.Find(x => x.Email == txtEmail.Text).FirstOrDefault();

                if (existing != null)
                {
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    lblMsg.Text = "❌ Email already exists!";
                    return;
                }

                var user = new User
                {
                    Name = txtName.Text,
                    Email = txtEmail.Text,
                    Password = txtPassword.Text,
                    Phone = txtPhone.Text
                };

                collection.InsertOne(user);

                lblMsg.ForeColor = System.Drawing.Color.Green;
                lblMsg.Text = "✅ Registration Successful! Redirecting...";

                Response.AddHeader("REFRESH", "2;URL=UserLogin.aspx");
            }
            catch (Exception ex)
            {
                lblMsg.ForeColor = System.Drawing.Color.Red;
                lblMsg.Text = "❌ Error: " + ex.Message;
            }
        }
    }
}