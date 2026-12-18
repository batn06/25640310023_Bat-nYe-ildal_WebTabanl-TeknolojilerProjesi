using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using TicaretUygulaması.Class;

namespace TicaretUygulaması
{
    public partial class AnaSayfa : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                SqlCommand cmd = new SqlCommand("SELECT ÜrünID,ÜrünKategorisiID,ÜrünAdı,ÜrünFoto,ÜrünAçıklaması,ÜrünFiyatı,ÜrünKontrol,KategoriID,KategoriAdı FROM Ürünler INNER JOIN Kategori ON Ürünler.ÜrünKategorisiID = Kategori.KategoriID WHERE ÜrünKontrol = @p1", SqlConnectionClass.connection);
                SqlConnectionClass.CheckConnection();

                cmd.Parameters.AddWithValue("@p1", true);

                SqlDataReader dr = cmd.ExecuteReader();
                DataList1.DataSource = dr;
                DataList1.DataBind();
                dr.Close();
            }
        }
        
        protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "ekle")
            {
                SqlCommand cmd = new SqlCommand(
                    @"IF EXISTS (SELECT 1 FROM Sepet WHERE ÜrünID=@u)
                  UPDATE Sepet SET Adet = Adet + 1 WHERE ÜrünID=@u
                ELSE
                  INSERT INTO Sepet (ÜrünID, Adet) VALUES (@u, 1)",
                    SqlConnectionClass.connection);
                SqlConnectionClass.CheckConnection();
                cmd.Parameters.AddWithValue("@u", Convert.ToInt32(e.CommandArgument));
                cmd.ExecuteNonQuery();

                Response.Redirect("Sepet.aspx");
            }
        }
    }
}