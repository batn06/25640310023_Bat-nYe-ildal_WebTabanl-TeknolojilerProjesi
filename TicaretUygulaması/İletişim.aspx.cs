using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using TicaretUygulaması.Class;

namespace TicaretUygulaması
{
    public partial class İletişim : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
           
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand("insert into İletişim (İsim,Mail,Mesaj) values (@İsim,@Mail,@Mesaj)", SqlConnectionClass.connection);
            SqlConnectionClass.CheckConnection();
             
            cmd.Parameters.AddWithValue("@İsim", TextBox1.Text);
            cmd.Parameters.AddWithValue("@Mail", TextBox2.Text);
            cmd.Parameters.AddWithValue("@Mesaj", TextBox3.Text);
            cmd.ExecuteNonQuery();

            Label4.Text = "Mesaj Gönderilmiştir.";

        }
    }
}