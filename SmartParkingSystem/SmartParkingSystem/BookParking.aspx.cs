using MongoDB.Bson;
using MongoDB.Driver;
using System;
using System.Collections.Generic;
using System.Linq;

namespace SmartParkingSystem
{
    public partial class BookParking : System.Web.UI.Page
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
                ddlSite.Items.Clear();
                ddlSite.Items.Add("Select Site");
            }
        }

        // 🔥 TYPE → SITE FILTER (STEP 2)
        protected void ddlType_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlSite.Items.Clear();
            ddlSite.Items.Add("Select Site");

            string type = ddlType.SelectedValue;

            if (type == "Bike")
            {
                ddlSite.Items.Add("Site A");
                ddlSite.Items.Add("Site B");
            }
            else if (type == "Car")
            {
                ddlSite.Items.Add("Site C");
                ddlSite.Items.Add("Site D");
                ddlSite.Items.Add("Site E");
            }

            ddlSlot.Items.Clear(); // reset slots
        }

        // 🔥 GENERATE SLOTS (A1–A50 etc.)
        private List<string> GenerateAllSlots(string site)
        {
            var slots = new List<string>();

            string prefix = "";

            if (site == "Site A") prefix = "A";
            else if (site == "Site B") prefix = "B";
            else if (site == "Site C") prefix = "C";
            else if (site == "Site D") prefix = "D";
            else if (site == "Site E") prefix = "E";

            for (int i = 1; i <= 50; i++)
            {
                slots.Add(prefix + i);
            }

            return slots;
        }

        // 🔥 LOAD AVAILABLE SLOTS
        private void LoadSlots()
        {
            var db = MongoDBHelper.GetDatabase();
            var collection = db.GetCollection<BsonDocument>("Bookings");

            string selectedSite = ddlSite.SelectedValue;

            if (string.IsNullOrEmpty(selectedSite) || selectedSite == "Select Site")
            {
                ddlSlot.Items.Clear();
                return;
            }

            var filter = Builders<BsonDocument>.Filter.And(
                Builders<BsonDocument>.Filter.Eq("Site", selectedSite),
                Builders<BsonDocument>.Filter.Ne("Status", "Cancelled"),
                Builders<BsonDocument>.Filter.Ne("Status", "Rejected")
            );

            var bookedDocs = collection.Find(filter).ToList();

            var bookedSlots = new List<string>();

            foreach (var doc in bookedDocs)
            {
                if (doc.Contains("Slot"))
                {
                    bookedSlots.Add(doc["Slot"].ToString());
                }
            }

            var allSlots = GenerateAllSlots(selectedSite);
            var availableSlots = allSlots.Except(bookedSlots).ToList();

            ddlSlot.Items.Clear();

            if (availableSlots.Count == 0)
            {
                ddlSlot.Items.Add("No Slots Available");
            }
            else
            {
                foreach (var slot in availableSlots)
                {
                    ddlSlot.Items.Add(slot);
                }
            }
        }

        protected void ddlSite_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadSlots();
        }

        // 🔥 FINAL BOOK LOGIC
        protected void btnBook_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }
            try
            {
                string userEmail = Session["User"]?.ToString();

                if (string.IsNullOrEmpty(userEmail))
                {
                    lblMsg.Text = "❌ Please login again";
                    return;
                }

                if (ddlSite.SelectedValue == "Select Site")
                {
                    lblMsg.Text = "❌ Please select site";
                    return;
                }

                var db = MongoDBHelper.GetDatabase();
                var collection = db.GetCollection<BsonDocument>("Bookings");

                string vehicleNumber = txtVehicle.Text.Trim();
                string selectedSlot = ddlSlot.SelectedValue;
                string selectedSite = ddlSite.SelectedValue;
                string type = ddlType.SelectedValue;

                // 🔥 PREVENT SAME VEHICLE
                var vehicleFilter = Builders<BsonDocument>.Filter.And(
                    Builders<BsonDocument>.Filter.Eq("Vehicle", vehicleNumber),
                    Builders<BsonDocument>.Filter.Ne("Status", "Cancelled"),
                    Builders<BsonDocument>.Filter.Ne("Status", "Rejected")
                );

                if (collection.Find(vehicleFilter).Any())
                {
                    lblMsg.Text = "❌ Vehicle already booked!";
                    return;
                }

                // 🔥 PREVENT SAME SLOT
                var slotFilter = Builders<BsonDocument>.Filter.And(
                    Builders<BsonDocument>.Filter.Eq("Site", selectedSite),
                    Builders<BsonDocument>.Filter.Eq("Slot", selectedSlot),
                    Builders<BsonDocument>.Filter.Ne("Status", "Cancelled"),
                    Builders<BsonDocument>.Filter.Ne("Status", "Rejected")
                );

                if (collection.Find(slotFilter).Any())
                {
                    lblMsg.Text = "❌ Slot already booked!";
                    LoadSlots();
                    return;
                }

                // 🔥 TYPE-BASED ID
                string prefix = type == "Bike" ? "BK" : "CR";

                var typeFilter = Builders<BsonDocument>.Filter.Regex(
                    "BookingId",
                    new BsonRegularExpression("^" + prefix)
                );

                var lastBooking = collection
                    .Find(typeFilter)
                    .Sort(Builders<BsonDocument>.Sort.Descending("BookingId"))
                    .FirstOrDefault();

                int nextNumber = 1;

                if (lastBooking != null && lastBooking.Contains("BookingId"))
                {
                    string lastId = lastBooking["BookingId"].ToString();
                    nextNumber = int.Parse(lastId.Substring(2)) + 1;
                }

                string bookingId = prefix + nextNumber.ToString("D3");

                // 📦 INSERT
                var doc = new BsonDocument
                {
                    { "BookingId", bookingId },
                    { "UserEmail", userEmail },
                    { "Vehicle", vehicleNumber },
                    { "Type", type },
                    { "Site", selectedSite },
                    { "Slot", selectedSlot },
                    { "Status", "Pending" },
                    { "EntryTime", DateTime.Now },
                    { "ExitTime", "" },
                    { "Duration", "" },
                    { "Bill", 0 },
                    { "Payment", "Unpaid" },
                };

                collection.InsertOne(doc);

                lblMsg.ForeColor = System.Drawing.Color.Green;
                lblMsg.Text = "✅ Booking Successful! ID: " + bookingId;

                Response.AddHeader("REFRESH", "2;URL=UserDashboard.aspx");
            }
            catch (Exception ex)
            {
                lblMsg.Text = "❌ Error: " + ex.Message;
            }
        }
    }
}