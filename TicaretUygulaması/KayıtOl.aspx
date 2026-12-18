<%@ Page Title="" Language="C#" MasterPageFile="~/Master.Master" AutoEventWireup="true" CodeBehind="KayıtOl.aspx.cs" Inherits="TicaretUygulaması.KayıtOl" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <form id="form1" runat="server">
        <table class="nav-justified">
            <tr>
                <td class="modal-sm" style="width: 168px">&nbsp;&nbsp;<asp:Label ID="Label1" runat="server" Text="Mailinizi Giriniz"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="TextBox1" runat="server" TextMode="Email"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="modal-sm" style="width: 168px">&nbsp;&nbsp;<asp:Label ID="Label2" runat="server" Text="Şifrenizi Giriniz"></asp:Label>
                </td>
                <td>
                    <asp:TextBox ID="TextBox2" runat="server" TextMode="Password"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td class="modal-sm" style="width: 168px">&nbsp;&nbsp;<asp:Label ID="Label3" runat="server" CssClass="text-success"></asp:Label>
                </td>
                <td>
                    <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Kayıt Ol" />
                </td>
            </tr>
        </table>
    </form>
</asp:Content>
