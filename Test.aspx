<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Test.aspx.cs" Inherits="Webforms_demo.Test" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:Label ID="Name" runat="server">Name</asp:Label>
        <asp:TextBox ID="NameTxt" runat="server"></asp:TextBox>
        <br />
        <asp:Label ID="Email" runat="server">Email</asp:Label>
        <asp:TextBox ID="EmailTxt" runat="server"></asp:TextBox>
        <asp:RegularExpressionValidator ID="valEmail" runat="server" controlToValidate="EmailTxt"
            ErrorMessage="Invalid Email"
            ForeColor ="Red"
            ValidationExpression="^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"
            Display="Dynamic"></asp:RegularExpressionValidator>
        <br />
        <asp:Label ID="Password" runat="server">Password</asp:Label>
        <asp:TextBox ID="PasswordTxt" runat="server"></asp:TextBox>
        
        <br />
        <br />
        
        <asp:Button ID="Submit" runat="server" Text="Submit" OnClick="Submit_Click" />
        <p>
        <asp:Label ID="Output" runat="server"></asp:Label> 
        </p>
        <p>
            &nbsp;</p>
        
    </form>
</body>
</html>
