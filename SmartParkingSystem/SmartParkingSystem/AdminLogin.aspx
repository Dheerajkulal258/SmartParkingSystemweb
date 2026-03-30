<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs" Inherits="SmartParkingSystem.AdminLogin" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Admin Login</title>

<style>
body {
    margin:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: linear-gradient(135deg, #ff512f, #dd2476);
    font-family: Arial;
}

/* Glass box */
.glass {
    background: rgba(255,255,255,0.15);
    backdrop-filter: blur(15px);
    padding:40px;
    border-radius:15px;
    width:300px;
    text-align:center;
    color:white;
    box-shadow: 0 0 20px rgba(0,0,0,0.3);
}

/* Inputs */
input {
    width:100%;
    padding:10px;
    margin-top:10px;
    border:none;
    border-radius:8px;
}

/* Button */
.btn {
    background:#ff416c;
    color:white;
    padding:10px;
    border:none;
    margin-top:15px;
    cursor:pointer;
    border-radius:8px;
}

.btn:hover {
    background:#ff4b2b;
}
</style>

</head>

<body>

<form id="form1" runat="server">

<div class="glass">

<h2>🔐 Admin Login</h2>

<asp:TextBox ID="txtAdmin" runat="server" placeholder="Username"></asp:TextBox>

<asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Password"></asp:TextBox>

<asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn" OnClick="btnLogin_Click" />

<br /><br />

<asp:Label ID="lblMsg" runat="server" ForeColor="Yellow"></asp:Label>

</div>

</form>

</body>
</html>