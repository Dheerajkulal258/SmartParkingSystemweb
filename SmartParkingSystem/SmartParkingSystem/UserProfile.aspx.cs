using MongoDB.Bson;
using MongoDB.Driver;
using System;

namespace SmartParkingSystem
{
    public partial class UserProfile : System.Web.UI.Page
    {
        IMongoCollection<BsonDocument> collection;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["User"] == null)
            {
                Response.Redirect("UserLogin.aspx");
                return;
            }

            var db = MongoDBHelper.GetDatabase();
            collection = db.GetCollection<BsonDocument>("Users");

            if (!IsPostBack)
            {
                LoadUser();
            }
        }

        private void LoadUser()
        {
            string email = Session["User"].ToString();

            var filter = Builders<BsonDocument>.Filter.Eq("Email", email);
            var user = collection.Find(filter).FirstOrDefault();

            if (user != null)
            {
                lblName.Text = user.Contains("Name") ? user["Name"].ToString() : "";
                lblEmail.Text = user.Contains("Email") ? user["Email"].ToString() : "";
                lblPhone.Text = user.Contains("Phone") ? user["Phone"].ToString() : "";
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            string email = Session["User"].ToString();

            var filter = Builders<BsonDocument>.Filter.Eq("Email", email);

            var update = Builders<BsonDocument>.Update
                .Set("Name", txtName.Text)
                .Set("Phone", txtPhone.Text);

            collection.UpdateOne(filter, update);

            LoadUser();
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("UserDashboard.aspx");
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("UserLogin.aspx");
        }
    }
}