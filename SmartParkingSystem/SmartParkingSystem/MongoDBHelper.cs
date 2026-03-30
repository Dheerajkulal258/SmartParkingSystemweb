using MongoDB.Driver;

namespace SmartParkingSystem
{
    public class MongoDBHelper
    {
        private static string connectionString = "mongodb://gauravgatty9:gauravgatty09@ac-vvig8gi-shard-00-00.wqr1orb.mongodb.net:27017,ac-vvig8gi-shard-00-01.wqr1orb.mongodb.net:27017,ac-vvig8gi-shard-00-02.wqr1orb.mongodb.net:27017/?ssl=true&replicaSet=atlas-pf8rm1-shard-0&authSource=admin&appName=Cluster0";

        private static MongoClient client = new MongoClient(connectionString);

        public static IMongoDatabase GetDatabase()
        {
            return client.GetDatabase("SmartParkingDB");
        }
    }
}