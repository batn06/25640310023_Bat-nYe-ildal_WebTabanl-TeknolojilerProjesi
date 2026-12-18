using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using TicaretUygulaması.Class;
using System.Data;

namespace TicaretUygulaması
{
    public partial class GirişYap : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            SqlCommand Giriş = new SqlCommand("select * from Kullanıcı where KullanıcıMail=@p1 and KullanıcıŞifre=@p2", Class.SqlConnectionClass.connection);
            SqlConnectionClass.CheckConnection();

            Giriş.Parameters.AddWithValue("@p1", TextBox1.Text);
            Giriş.Parameters.AddWithValue("@p2", TextBox2.Text);

            DataTable dt = new DataTable();
            SqlDataAdapter da = new SqlDataAdapter(Giriş);
            da.Fill(dt);

            if(dt.Rows.Count > 0)
            {
               if(TextBox1.Text == "admin@mail.com")
                { 
                Response.Redirect("AdminAnasayfası.aspx");
                }
                else
                {
                Label3.Text = "Başarılı Giriş";
                }
            }
            else
            {
                Label3.Text = "Hatalı Giriş";
            }
        }
    }
}