using MongoDB.Bson;
using MongoDB.Driver;
using System;
using System.Collections.Generic;

namespace SmartParkingSystem
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        IMongoCollection<BsonDocument> collection;

        protected void Page_Load(object sender, EventArgs e)
        {
            var db = MongoDBHelper.GetDatabase();
            collection = db.GetCollection<BsonDocument>("Bookings");

            if (!IsPostBack)
            {
                LoadData();
            }
        }

        private void LoadData(string search = null, string filterStatus = "All")
        {
            var filter = Builders<BsonDocument>.Filter.Empty;

            if (!string.IsNullOrEmpty(search))
            {
                filter = Builders<BsonDocument>.Filter.Regex(
                    "BookingId",
                    new BsonRegularExpression(search, "i"));
            }

            if (filterStatus != "All")
            {
                var statusFilter = Builders<BsonDocument>.Filter.Eq("Status", filterStatus);

                filter = filter == Builders<BsonDocument>.Filter.Empty
                    ? statusFilter
                    : Builders<BsonDocument>.Filter.And(filter, statusFilter);
            }

            var data = collection.Find(filter).ToList();

            var list = new List<dynamic>();

            foreach (var item in data)
            {
                list.Add(new
                {
                    BookingId = item.Contains("BookingId") ? item["BookingId"].ToString() : "",
                    Vehicle = item.Contains("Vehicle") ? item["Vehicle"].ToString() : "",
                    Type = item.Contains("Type") ? item["Type"].ToString() : "",
                    Site = item.Contains("Site") ? item["Site"].ToString() : "",
                    Slot = item.Contains("Slot") ? item["Slot"].ToString() : "",
                    Date = item.Contains("Date")
    ? item["Date"].ToString()
    : item.Contains("EntryTime")
        ? item["EntryTime"].ToLocalTime().ToString("yyyy-MM-dd HH:mm")
        : "",
                    Status = item.Contains("Status") ? item["Status"].ToString() : "",
                    Duration = item.Contains("Duration") ? item["Duration"].ToString() : "",
                    Bill = item.Contains("Bill") ? item["Bill"].ToString() : "0",
                    IdString = item["_id"].ToString(),
                });
            }

            GridView1.DataSource = list;
            GridView1.DataBind();
        }
        private void LoadCounts()
        {
            lblPending.Text = collection.CountDocuments(
                Builders<BsonDocument>.Filter.Eq("Status", "Pending")).ToString();

            lblAccepted.Text = collection.CountDocuments(
                Builders<BsonDocument>.Filter.Eq("Status", "Accepted")).ToString();

            lblRejected.Text = collection.CountDocuments(
                Builders<BsonDocument>.Filter.Eq("Status", "Rejected")).ToString();
        }

        protected void GridView1_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            var id = ObjectId.Parse(e.CommandArgument.ToString());

            if (e.CommandName == "Accept")
            {
                collection.UpdateOne(
                    Builders<BsonDocument>.Filter.Eq("_id", id),
                    Builders<BsonDocument>.Update.Set("Status", "Accepted"));
            }
            else if (e.CommandName == "Reject")
            {
                collection.UpdateOne(
                    Builders<BsonDocument>.Filter.Eq("_id", id),
                    Builders<BsonDocument>.Update.Set("Status", "Rejected"));
            }
            else if (e.CommandName == "ExitVehicle")
            {
                var filter = Builders<BsonDocument>.Filter.Eq("_id", id);
                var booking = collection.Find(filter).FirstOrDefault();

                if (booking != null && booking.Contains("EntryTime"))
                {
                    DateTime entryTime = booking["EntryTime"].ToUniversalTime();
                    DateTime exitTime = DateTime.Now;

                    double hours = (exitTime - entryTime).TotalHours;
                    if (hours < 1) hours = 1;

                    int bill = (int)Math.Ceiling(hours) * 20;

                    var update = Builders<BsonDocument>.Update
                        .Set("Status", "Exited")
                        .Set("ExitTime", exitTime)
                        .Set("Duration", Math.Ceiling(hours) + " hrs")
                        .Set("Bill", bill);

                    collection.UpdateOne(filter, update);
                }
            }
            else if (e.CommandName == "Pay")
            {
                collection.UpdateOne(
                    Builders<BsonDocument>.Filter.Eq("_id", id),
                    Builders<BsonDocument>.Update.Set("Payment", "Paid"));
            }
            else if (e.CommandName == "ExitVehicle")
            {
                var filter = Builders<BsonDocument>.Filter.Eq("_id", id);
                var booking = collection.Find(filter).FirstOrDefault();

                if (booking != null)
                {
                    // 🚫 BLOCK IF NOT PAID
                    if (booking.Contains("Payment") && booking["Payment"] == "Unpaid")
                    {
                        return; // do nothing
                    }

                    DateTime entryTime = booking["EntryTime"].ToUniversalTime();
                    DateTime exitTime = DateTime.Now;

                    double hours = (exitTime - entryTime).TotalHours;
                    if (hours < 1) hours = 1;

                    int bill = (int)Math.Ceiling(hours) * 20;

                    var update = Builders<BsonDocument>.Update
                        .Set("Status", "Exited")
                        .Set("ExitTime", exitTime)
                        .Set("Duration", Math.Ceiling(hours) + " hrs")
                        .Set("Bill", bill);

                    collection.UpdateOne(filter, update);
                }
            }


            LoadData(null, "All");
            LoadCounts();
        }
    }
}