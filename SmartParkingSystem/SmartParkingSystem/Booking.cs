using MongoDB.Bson;
using MongoDB.Bson.Serialization.Attributes;

namespace SmartParkingSystem
{
    public class Booking
    {
        [BsonId]
        public ObjectId Id { get; set; }

        public string Vehicle { get; set; }
        public string Type { get; set; }
        public string Site { get; set; }
        public string Slot { get; set; }
    }
}