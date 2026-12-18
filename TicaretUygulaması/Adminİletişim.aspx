<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" EnableEventValidation="false" CodeBehind="Adminİletişim.aspx.cs" Inherits="TicaretUygulaması.Adminİletişim" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <form id="form1" runat="server">
        <table class="nav-justified">
            <tr>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>
                    <asp:DataList ID="DataList1" runat="server">
                        <ItemTemplate>
                            <table class="nav-justified">
                                <tr>
                                    <td>
                                        <asp:Label ID="Label1" runat="server" Text="Gönderen İsim"></asp:Label>
                                        &nbsp;&nbsp;
                                        <asp:Label ID="Label5" runat="server" Text='<%# Eval("İsim") %>'></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <asp:Label ID="Label2" runat="server" Text="Gönderen Mail"></asp:Label>
                                        &nbsp;&nbsp;
                                        <asp:Label ID="Label6" runat="server" Text='<%# Eval("Mail") %>'></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <asp:Label ID="Label3" runat="server" Text="Gönderen Mesaj"></asp:Label>
                                        &nbsp;&nbsp;
                                        <asp:TextBox ID="TextBox1" runat="server" ReadOnly="True" Text='<%# Eval("Mesaj") %>' TextMode="MultiLine"></asp:TextBox>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <a href ="MesajSil.aspx?id=<%#Eval("ID") %>"> <div>Sil</div> </a>
                                    </td>
                                </tr>
                                <tr>
                                    <td>--------------------------------------------------------------------------------------------------</td>
                                </tr>
                            </table>
                        </ItemTemplate>
                    </asp:DataList>
                </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
            </tr>
        </table>
    </form>
</asp:Content>
