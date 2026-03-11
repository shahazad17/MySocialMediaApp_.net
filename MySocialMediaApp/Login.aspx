<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="MySocialMediaApp.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
        <asp:Label ID="lbl_username" runat="server" Text="User Name"></asp:Label>
        <asp:TextBox ID="txt_username" runat="server"></asp:TextBox>
&nbsp;<br />
        <br />
        <asp:Label ID="lbl_password" runat="server" Text="Password"></asp:Label>
&nbsp;<asp:TextBox ID="txt_password" runat="server"></asp:TextBox>
        <br />
        <asp:Button ID="btn_signIn" runat="server" OnClick="Button1_Click" Text="Sign In" />
&nbsp;
        <asp:Button ID="btn_signUp" runat="server" OnClick="btn_signUp_Click" Text="Sign Up" />
        <br />
    </form>
</body>
</html>
