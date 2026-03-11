<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="MySocialMediaApp.Register" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 1485px;
            height: 177px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div style="height: 468px">
            <asp:Image ID="Image1" runat="server" />
            <img class="auto-style1" src="Images/mySocial2.jpg" /><br />
            <br />
            <div>

                <asp:Label ID="LblName" runat="server" Font-Size="X-Large" Text="First 
Name"></asp:Label>
                <asp:TextBox ID="TxtFirstName" runat="server" Font-Size="X-Large"></asp:TextBox>
                <asp:RequiredFieldValidator ID="FnVal" runat="server"
                    ControlToValidate="TxtFirstName" CssClass="text-danger" ErrorMessage="First Name Can't be 
Blank."
                    ForeColor="Red">*</asp:RequiredFieldValidator>
                <br />
                <asp:Label ID="LblLastName" runat="server" Font-Size="X-Large" Text="Last 
Name"></asp:Label>
                <asp:TextBox ID="TxtLastName" runat="server" Font-Size="X-Large"></asp:TextBox>
                <asp:RequiredFieldValidator ID="FnLastVal" runat="server"
                    ControlToValidate="TxtLastName" CssClass="text-danger" ErrorMessage="Last Name Can't be 
Blank."
                    ForeColor="Red">*</asp:RequiredFieldValidator>
                <br />
                <asp:Label ID="LblUserName" runat="server" Font-Size="X-Large" Text="User 
Name"></asp:Label>
                <asp:TextBox ID="TxtUserName" runat="server" Font-Size="X-Large"></asp:TextBox>
                <asp:RequiredFieldValidator ID="FnUserNameVal" runat="server"
                    ControlToValidate="TxtUserName" CssClass="text-danger" ErrorMessage="User Name is not Valid."
                    ForeColor="Red">*</asp:RequiredFieldValidator>
                <br />
                <asp:Label ID="LblPwd" runat="server" Font-Size="X-Large" Text="Enter 
Password"></asp:Label>
                <asp:TextBox ID="TxtPassword" runat="server" Font-Size="X-Large"
                    TextMode="Password" OnTextChanged="TxtPassword_TextChanged"></asp:TextBox>
                <asp:RequiredFieldValidator ID="reqPassword" runat="server" 
    ControlToValidate="TxtPassword" 
    ErrorMessage="Password is required." 
    ForeColor="Red">*</asp:RequiredFieldValidator>
                <asp:CustomValidator ID="valPwd" runat="server" ControlToValidate="TxtPassword"
                    ErrorMessage="Invalid Password" ForeColor="Red" OnServerValidate="valPwd_ServerValidate">*</asp:CustomValidator>
                <br />
                <asp:Label ID="LblRePwd" runat="server" Font-Size="X-Large" Text="Re-Enter 
Password"></asp:Label>
                <asp:TextBox ID="TxtRePassword" runat="server" Font-Size="X-Large"
                    TextMode="Password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" 
    ControlToValidate="TxtRePassword" 
    ErrorMessage="Re EnterPassword is required." 
    ForeColor="Red">*</asp:RequiredFieldValidator>
                <asp:CompareValidator ID="ValPwdCompared" runat="server"
                    ControlToCompare="TxtPassword" ControlToValidate="TxtRePassword" ErrorMessage="Password is 
not matching"
                    ForeColor="Red">*</asp:CompareValidator>
                <br />
                <asp:Label ID="LblEmail" runat="server" Font-Size="X-Large"
                    Text="Email"></asp:Label>
                <asp:TextBox ID="TxtEmail" runat="server" Font-Size="X-Large" TextMode="Email"></asp:TextBox>
                <asp:RegularExpressionValidator ID="valEmail" runat="server"
                    ControlToValidate="TxtEmail" ErrorMessage="Invalid email addresss" ForeColor="Red"
                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([
.]\w+)*">*</asp:RegularExpressionValidator>
                <br />
                <asp:Label ID="LblContactNo" runat="server" Font-Size="X-Large" Text="Contact 
No"></asp:Label>
                <asp:TextBox ID="TxtContactNo" runat="server" Font-Size="X-Large"></asp:TextBox>
                <asp:RegularExpressionValidator ID="valContactNo" runat="server"
                    ControlToValidate="TxtContactNo" ErrorMessage="Invalid Contact No" ForeColor="Red"
                    ValidationExpression="^[6-9]\d{9}$">*</asp:RegularExpressionValidator>
                <br />
                <asp:Label ID="LblGender" runat="server" Font-Size="X-Large"
                    Text="Gender"></asp:Label>
                <asp:RadioButton ID="RadMale" runat="server" GroupName="Gender" Text="Male" />
                <asp:RadioButton ID="RadFemale" runat="server" GroupName="Gender" Text="Female" />
                <br />
                <asp:Label ID="LblDate" runat="server" Font-Size="X-Large" Text="Date Of 
Birth"></asp:Label>
                <asp:TextBox ID="TxtDob" runat="server" Font-Size="X-Large"
                    TextMode="Date" OnTextChanged="TxtDob_TextChanged"></asp:TextBox>
                <asp:CustomValidator ID="ValDOB" runat="server" ControlToValidate="TxtDob"
                    ErrorMessage="Invalid Date" ForeColor="Red" OnServerValidate="ValDOB_ServerValidate">*</asp:CustomValidator>
                <br />
                <asp:Label ID="LblCap" runat="server" Font-Size="X-Large"
                    Text="Captcha"></asp:Label>
                <asp:Image ID="ImgCap" runat="server" Height="83px" ImageUrl="~/GenCaptcha.aspx"
                    Width="178px" />
                <br />
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
            <asp:TextBox ID="TxtCaptcha" runat="server" Font-Size="X-Large" OnTextChanged="TxtCaptcha_TextChanged"></asp:TextBox>
                <asp:RequiredFieldValidator ID="reqCaptcha" runat="server" 
    ControlToValidate="TxtCaptcha" 
    ErrorMessage="Captcha is required." ForeColor="Red" />
                <asp:CustomValidator ID="valCaptcha" runat="server"
                    ControlToValidate="TxtCaptcha" ErrorMessage="Invalid Captcha" ForeColor="Red" OnServerValidate="valCaptcha_ServerValidate">*</asp:CustomValidator>
                <asp:Label ID="LblCaptchaResult" runat="server" ForeColor="Blue">*</asp:Label>
              
                <br />
                <asp:Button ID="BtnRegisister" runat="server" Text="Register"
                    OnClick="BtnRegisister_Click" />
                <br />
                <asp:ValidationSummary ID="ValidationSummary1" runat="server" ForeColor="Red" />
            </div>
    </form>
</body>
</html>
