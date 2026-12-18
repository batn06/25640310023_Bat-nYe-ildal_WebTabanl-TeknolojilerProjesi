using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using TicaretUygulaması.Class;

namespace TicaretUygulaması
{
    public partial class MesajSil : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(Request.QueryString["id"]);

            SqlCommand cmd = new SqlCommand("delete from İletişim where ID=@id", Class.SqlConnectionClass.connection);
            SqlConnectionClass.CheckConnection();

            cmd.Parameters.AddWithValue("@id", id);
            cmd.ExecuteNonQuery();
            Response.Redirect("Adminİletişim.aspx");
        }
    }
}