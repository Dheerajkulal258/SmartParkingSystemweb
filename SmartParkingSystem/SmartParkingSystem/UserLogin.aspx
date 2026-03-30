<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserLogin.aspx.cs" Inherits="SmartParkingSystem.UserLogin" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>User Login</title>

<style>
body {
    margin:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: linear-gradient(135deg, #667eea, #764ba2);
    font-family: Arial;
}

.glass {
    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(15px);
    padding:40px;
    border-radius:15px;
    width:300px;
    color:white;
    text-align:center;
}

input {
    width:100%;
    padding:10px;
    margin-top:10px;
    border:none;
    border-radius:8px;
}

.btn {
    background:#00c6ff;
    color:white;
    padding:10px;
    border:none;
    margin-top:15px;
    cursor:pointer;
    border-radius:8px;
}
</style>

</head>

<body>

<form runat="server">

<div class="glass">

<h2>Login</h2>

<asp:TextBox ID="txtEmail" runat="server" placeholder="Email"></asp:TextBox>
<asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Password"></asp:TextBox>

<asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn" OnClick="btnLogin_Click"/>
    <br />

<asp:Label runat="server" Text="Not registered? " ForeColor="White"></asp:Label>

<asp:HyperLink 
    ID="lnkRegister" 
    runat="server" 
    NavigateUrl="UserRegister.aspx"
    ForeColor="#00ffff"
    Font-Bold="true">
    Register
</asp:HyperLink>

<asp:Label ID="lblMsg" runat="server" ForeColor="Yellow"></asp:Label>

</div>

</form>

</body>
</html>