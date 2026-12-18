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
    public partial class KayıtOl : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            SqlCommand Kayıt = new SqlCommand("insert into Kullanıcı (KullanıcıMail,KullanıcıŞifre) values (@p1,@p2)", Class.SqlConnectionClass.connection);
            SqlConnectionClass.CheckConnection();

            Kayıt.Parameters.AddWithValue("@p1", TextBox1.Text);
            Kayıt.Parameters.AddWithValue("@p2", TextBox2.Text);
            Kayıt.ExecuteNonQuery();

            Label3.Text = "Kayıt Olunmuştur.";


        }
    }
}