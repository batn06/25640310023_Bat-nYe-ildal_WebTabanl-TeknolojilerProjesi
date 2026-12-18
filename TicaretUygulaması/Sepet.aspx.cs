using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using TicaretUygulaması.Class;

namespace TicaretUygulaması
{
    public partial class Sepet : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) SepetiGetir();
        }

        void SepetiGetir()
        {
            SqlConnectionClass.CheckConnection();
            DataTable dt = new DataTable();
            new SqlDataAdapter(
                @"SELECT s.ÜrünID, u.ÜrünAdı, u.ÜrünFoto, u.ÜrünFiyatı, s.Adet,
                         u.ÜrünFiyatı * s.Adet AS AraToplam
                  FROM Sepet s INNER JOIN Ürünler u ON s.ÜrünID = u.ÜrünID",
                SqlConnectionClass.connection).Fill(dt);

            pnlSepet.Visible = dt.Rows.Count > 0;
            lblBos.Visible = dt.Rows.Count == 0;

            Repeater1.DataSource = dt;
            Repeater1.DataBind();
            lblToplam.Text = dt.Compute("SUM(AraToplam)", "") + " ₺";
        }

        protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "sil")
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM Sepet WHERE ÜrünID=@u", SqlConnectionClass.connection);
                SqlConnectionClass.CheckConnection();
                cmd.Parameters.AddWithValue("@u", Convert.ToInt32(e.CommandArgument));
                cmd.ExecuteNonQuery();
                SepetiGetir();
            }
        }

        protected void btnOdemeYap_Click(object sender, EventArgs e)
        {
            if (txtAdres.Text.Trim() == "")
            {
                lblHata.Text = "Lütfen teslimat adresini giriniz.";
                return;
            }

            SqlCommand cmd = new SqlCommand(
                @"IF NOT EXISTS (SELECT 1 FROM Sepet) RETURN;
                  BEGIN TRAN;
                  INSERT INTO Fiş (Adres, Toplam)
                  SELECT @adres, SUM(u.ÜrünFiyatı * s.Adet)
                  FROM Sepet s INNER JOIN Ürünler u ON s.ÜrünID = u.ÜrünID;
                  DECLARE @f INT = SCOPE_IDENTITY();
                  INSERT INTO FişDetay (FişID, ÜrünID, ÜrünAdı, Fiyat, Adet, AraToplam)
                  SELECT @f, u.ÜrünID, u.ÜrünAdı, u.ÜrünFiyatı, s.Adet, u.ÜrünFiyatı * s.Adet
                  FROM Sepet s INNER JOIN Ürünler u ON s.ÜrünID = u.ÜrünID;
                  DELETE FROM Sepet;
                  COMMIT;
                  SELECT @f;",
                SqlConnectionClass.connection);
            SqlConnectionClass.CheckConnection();
            cmd.Parameters.AddWithValue("@adres", txtAdres.Text.Trim());

            object sonuc = cmd.ExecuteScalar();
            if (sonuc == null) return;

            SepetiGetir();
            lblHata.Visible= false;
            lblMesaj.Text = "Ödemeniz alındı. Fiş No: " + sonuc + " - 3 saniye içinde yönlendiriliyorsunuz...";
            Response.AddHeader("Refresh", "3;url=Report.aspx?fisId=" + sonuc);
        }
    }
}