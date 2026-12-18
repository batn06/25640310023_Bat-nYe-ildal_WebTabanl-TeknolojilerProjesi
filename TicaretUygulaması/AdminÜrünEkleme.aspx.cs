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
    public partial class AdminÜrünEkleme : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack == false)
            {

            SqlCommand cmd = new SqlCommand("Select * from Kategori", SqlConnectionClass.connection);
            SqlConnectionClass.CheckConnection();

            SqlDataReader dr = cmd.ExecuteReader();
            DropDownList1.DataTextField = "KategoriAdı";
            DropDownList1.DataValueField = "KategoriID";
            DropDownList1.DataSource = dr;
            DropDownList1.DataBind();
            dr.Close();

            UrunleriListele();
            }

        }
        private void UrunleriListele()
        {
            SqlCommand cmd = new SqlCommand("Select ÜrünID, ÜrünAdı from Ürünler", SqlConnectionClass.connection);
            SqlConnectionClass.CheckConnection();

            SqlDataReader dr = cmd.ExecuteReader();
            DropDownList2.DataTextField = "ÜrünAdı";
            DropDownList2.DataValueField = "ÜrünID";
            DropDownList2.DataSource = dr;
            DropDownList2.DataBind();
            dr.Close();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            SqlCommand cmd = new SqlCommand("insert into Ürünler(ÜrünKategorisiID,ÜrünAdı,ÜrünFoto,ÜrünFiyatı,ÜrünAçıklaması,ÜrünKontrol) values(@p1,@p2,@p3,@p4,@p5,@p6)", SqlConnectionClass.connection);
            SqlConnectionClass.CheckConnection();

            cmd.Parameters.AddWithValue("@p1", Convert.ToInt32(DropDownList1.SelectedValue));
            cmd.Parameters.AddWithValue("@p2", TextBox1.Text);
            cmd.Parameters.AddWithValue("@p3", TextBox2.Text);
            cmd.Parameters.AddWithValue("@p4", TextBox3.Text);
            cmd.Parameters.AddWithValue("@p5", TextBox4.Text);
            cmd.Parameters.AddWithValue("@p6", CheckBox1.Checked);

            cmd.ExecuteNonQuery();

            Label7.Text = "Ürün eklenmiştir.";
        }
        protected void Button2_Click(object sender, EventArgs e)
        {
            if (DropDownList2.SelectedValue == "")
            {
                Label9.Text = "Silinecek ürün bulunamadı.";
                return;
            }

            SqlCommand cmd = new SqlCommand("delete from Ürünler where ÜrünID=@p1", SqlConnectionClass.connection);
            SqlConnectionClass.CheckConnection();

            cmd.Parameters.AddWithValue("@p1", Convert.ToInt32(DropDownList2.SelectedValue));
            cmd.ExecuteNonQuery();

            Label9.Text = "Ürün silinmiştir.";
            UrunleriListele();
        }
    }
}