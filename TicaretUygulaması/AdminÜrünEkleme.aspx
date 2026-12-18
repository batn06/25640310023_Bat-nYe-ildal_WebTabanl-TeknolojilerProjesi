<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminÜrünEkleme.aspx.cs" Inherits="TicaretUygulaması.AdminÜrünEkleme" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <form id="form1" runat="server">
        <table class="nav-justified">
            <tr>
                <td style="width: 197px">&nbsp;&nbsp;<asp:Label ID="Label1" runat="server" Text="Kategori Seçiniz"></asp:Label>
                </td>
                <td>
                    <asp:DropDownList ID="DropDownList1" runat="server">
                    </asp:DropDownList>
                </td>
            </tr>
            <tr>
                <td style="width: 197px">&nbsp;&nbsp;<asp:Label ID="Label2" runat="server" Text="Ürün Adını Giriniz"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td style="height: 20px; width: 197px">&nbsp;&nbsp;<asp:Label ID="Label3" runat="server" Text="Ürün Fotosunu Giriniz"></asp:Label>
                </td>
                <td style="height: 20px">
                    <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td style="width: 197px">&nbsp;&nbsp;<asp:Label ID="Label4" runat="server" Text="Ürün Fiyatını Giriniz"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td style="width: 197px; height: 22px;">&nbsp;&nbsp;<asp:Label ID="Label5" runat="server" Text="Ürün Açıklaması Giriniz"></asp:Label>
                </td>
                <td style="height: 22px">
                    <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td style="width: 197px; height: 20px">&nbsp;&nbsp;
                    <asp:Label ID="Label6" runat="server" Text="Ürün Kontrol"></asp:Label>
                </td>
                <td style="height: 20px">
                    <asp:CheckBox ID="CheckBox1" runat="server" />
                </td>
            </tr>
            <tr>
                <td style="width: 197px">&nbsp;<asp:Label ID="Label7" runat="server" Text="" CssClass="text-success"></asp:Label>
                </td>
                <td>
                    <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Ekle" />
                </td>
            </tr>
            <tr>
            <td style="width: 197px">&nbsp;&nbsp;<asp:Label ID="Label8" runat="server" Text="Silinecek Ürünü Seçiniz"></asp:Label>
            </td>
            <td>
                <asp:DropDownList ID="DropDownList2" runat="server">
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td style="width: 197px">&nbsp;<asp:Label ID="Label9" runat="server" Text="" CssClass="text-danger"></asp:Label>
            </td>
            <td>
                <asp:Button ID="Button2" runat="server" Text="Sil" OnClick="Button2_Click"
                    OnClientClick="return confirm('Bu ürünü silmek istediğinize emin misiniz?');" />
            </td>
        </tr>
        </table>
    </form>
</asp:Content>
