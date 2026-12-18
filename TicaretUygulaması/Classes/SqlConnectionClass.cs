using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data.SqlClient;

namespace TicaretUygulaması.Class
{
    public class SqlConnectionClass
    {
        public static SqlConnection connection = new SqlConnection(@"Data Source=BATN\SQLEXPRESS;Initial Catalog=TicaretUygulamasıDB;Integrated Security=True;TrustServerCertificate=True");
        public static void CheckConnection()
        {
            if (connection.State == System.Data.ConnectionState.Closed)
            {
                connection.Open();
            }
        }
    }
}