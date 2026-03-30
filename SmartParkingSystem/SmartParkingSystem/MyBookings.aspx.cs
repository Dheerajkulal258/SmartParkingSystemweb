using MongoDB.Bson;
using MongoDB.Driver;
using System;
using System.Collections.Generic;

namespace SmartParkingSystem
{
    public partial class MyBookings : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["User"] == null)
            {
                Response.Redirect("UserLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadBookings();
            }
        }

        private void LoadBookings()
        {
            var db = MongoDBHelper.GetDatabase();
            var collection = db.GetCollection<BsonDocument>("Bookings");

            string userEmail = Session["User"].ToString();

            // 🔥 STRICT FILTER (ONLY CURRENT USER)
            var filter = Builders<BsonDocument>.Filter.And(
                Builders<BsonDocument>.Filter.Exists("UserEmail"),
                Builders<BsonDocument>.Filter.Eq("UserEmail", userEmail)
            );

            var docs = collection.Find(filter).ToList();

            var list = new List<dynamic>();

            foreach (var doc in docs)
            {
                // 🔥 skip bad/old records
                if (!doc.Contains("UserEmail")) continue;

                list.Add(new
                {
                    BookingId = doc.Contains("BookingId") ? doc["BookingId"].ToString() : "",
                    Vehicle = doc.Contains("Vehicle") ? doc["Vehicle"].ToString() : "",
                    Type = doc.Contains("Type") ? doc["Type"].ToString() : "",
                    Site = doc.Contains("Site") ? doc["Site"].ToString() : "",
                    Slot = doc.Contains("Slot") ? doc["Slot"].ToString() : "",
                    Status = doc.Contains("Status") ? doc["Status"].ToString() : "",
                    Date = doc.Contains("Date")
    ? doc["Date"].ToString()
    : doc.Contains("EntryTime")
        ? doc["EntryTime"].ToLocalTime().ToString("yyyy-MM-dd HH:mm")
        : "",
                });
            }

            GridView1.DataSource = list;
            GridView1.DataBind();
        }

        // 🔥 CANCEL BOOKING
        protected void GridView1_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "CancelBooking")
            {
                string bookingId = e.CommandArgument.ToString();

                var db = MongoDBHelper.GetDatabase();
                var collection = db.GetCollection<BsonDocument>("Bookings");

                var filter = Builders<BsonDocument>.Filter.Eq("BookingId", bookingId);
                var update = Builders<BsonDocument>.Update.Set("Status", "Cancelled");

                collection.UpdateOne(filter, update);

                LoadBookings(); // refresh
            }
        }
    }
}