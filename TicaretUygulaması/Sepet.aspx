<%@ Page Title="" Language="C#" MasterPageFile="~/Master.Master" AutoEventWireup="true" CodeBehind="Sepet.aspx.cs" Inherits="TicaretUygulaması.Sepet" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <form id="form2" runat="server">
        <h2 class="text-center">Sepetim</h2>
        <asp:Label ID="lblBos" runat="server" Text="Sepetiniz boş." Visible="false" CssClass="text-danger"></asp:Label>
         <asp:Label ID="lblMesaj" runat="server" CssClass="text-success" Font-Size="Large"></asp:Label>
        <asp:Panel ID="pnlSepet" runat="server">
            <table class="table">
                <tr>
                    <th>Resim</th><th>Ürün Adı</th><th>Fiyat</th><th>Adet</th><th>Toplam</th><th></th>
                </tr>
                <asp:Repeater ID="Repeater1" runat="server" OnItemCommand="Repeater1_ItemCommand">
                    <ItemTemplate>
                        <tr>
                            <td><asp:Image runat="server" Height="80px" Width="80px" ImageUrl='<%# Eval("ÜrünFoto") %>' /></td>
                            <td><%# Eval("ÜrünAdı") %></td>
                            <td><%# Eval("ÜrünFiyatı") %> ₺</td>
                            <td><%# Eval("Adet") %></td>
                            <td><%# Eval("AraToplam") %> ₺</td>
                            <td>
                                <asp:Button runat="server" Text="Sil" CssClass="btn btn-danger btn-sm"
                                    CommandName="sil" CommandArgument='<%# Eval("ÜrünID") %>' />
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </table>
            <h3 class="text-right">Toplam: <asp:Label ID="lblToplam" runat="server"></asp:Label></h3>
            <h3 class="text-right">Toplam: <asp:Label ID="Label1" runat="server"></asp:Label></h3>

            <div class="form-group">
                <label>Teslimat Adresi</label>
                <asp:TextBox ID="txtAdres" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control"></asp:TextBox>
            </div>
            <asp:Label ID="lblHata" runat="server" CssClass="text-danger"></asp:Label>
            <asp:Button ID="btnOdemeYap" runat="server" Text="Ödeme Yap"  OnClick="btnOdemeYap_Click" />
        </asp:Panel>
    </form>
</asp:Content>