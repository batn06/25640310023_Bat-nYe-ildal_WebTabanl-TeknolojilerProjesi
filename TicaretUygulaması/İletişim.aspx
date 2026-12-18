<%@ Page Title="" Language="C#" MasterPageFile="~/Master.Master" AutoEventWireup="true" CodeBehind="İletişim.aspx.cs" Inherits="TicaretUygulaması.İletişim" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <form id="form1" runat="server">
        <table class="nav-justified">
            <tr>
                <td style="width: 158px">&nbsp;
                    <asp:Label ID="Label1" runat="server" Text="İsim Giriniz"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td style="width: 158px">&nbsp;
                    <asp:Label ID="Label2" runat="server" Text="Mail Giriniz"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="TextBox2" runat="server" TextMode="Email"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td style="width: 158px">&nbsp;
                    <asp:Label ID="Label3" runat="server" Text="Mesaj Giriniz"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="TextBox3" runat="server" TextMode="MultiLine"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td style="width: 158px">&nbsp;
                    <asp:Label ID="Label4" runat="server" CssClass="text-success"></asp:Label>
                </td>
                <td>
                    <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Gönder"  />
                </td>
            </tr>
        </table>
    </form>
</asp:Content>
