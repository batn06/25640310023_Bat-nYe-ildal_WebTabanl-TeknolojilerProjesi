<%@ Page Title="" Language="C#" MasterPageFile="~/Master.Master" AutoEventWireup="true" CodeBehind="AnaSayfa.aspx.cs" Inherits="TicaretUygulaması.AnaSayfa" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <form id="form1" runat="server">
        <div class="container">
            <asp:DataList ID="DataList1" runat="server" RepeatColumns="4" RepeatDirection="Horizontal"
                CellPadding="10" Width="100%" HorizontalAlign="Center" OnItemCommand="DataList1_ItemCommand">
                <ItemStyle Width="25%" HorizontalAlign="Center" VerticalAlign="Top" />
                <ItemTemplate>
                    <table class="nav-justified">
                        <tr>
                            <td>&nbsp;<asp:Label ID="Label2" runat="server" Text='<%# Eval("KategoriAdı") %>'></asp:Label>
                                &nbsp;-&nbsp;
                                <asp:Label ID="Label1" runat="server" Text='<%# Eval("ÜrünAdı") %>'></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <asp:Image ID="Image1" runat="server" Height="124px" Width="146px" ImageUrl='<%# Eval("ÜrünFoto") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <asp:TextBox ID="TextBox1" runat="server" ReadOnly="True" Rows="3" Width="90%"
                                    Text='<%# Eval("ÜrünAçıklaması") %>' TextMode="MultiLine"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <asp:Label ID="Label3" runat="server" Text='<%# Eval("ÜrünFiyatı") + " ₺" %>'></asp:Label>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <asp:Button ID="btnSepeteEkle" runat="server" Text="Sepete Ekle"
                                    CommandName="ekle" CommandArgument='<%# Eval("ÜrünID") %>' />
                            </td>
                        </tr>
                    </table>
                </ItemTemplate>
            </asp:DataList>
        </div>
    </form>
</asp:Content>