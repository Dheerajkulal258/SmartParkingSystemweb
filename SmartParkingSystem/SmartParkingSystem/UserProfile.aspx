<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserProfile.aspx.cs" Inherits="SmartParkingSystem.UserProfile" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>User Profile</title>

<style>
body {
    font-family: Arial;
    background: linear-gradient(135deg, #36d1dc, #5b86e5);
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}

.card {
    background:white;
    padding:30px;
    border-radius:15px;
    width:350px;
    text-align:center;
    box-shadow:0 10px 20px rgba(0,0,0,0.2);
}

.info {
    text-align:left;
    margin:10px 0;
    font-size:16px;
}

.label {
    font-weight:bold;
}

input {
    width:100%;
    padding:8px;
    margin-top:10px;
    border-radius:6px;
    border:1px solid #ccc;
}

button, .btn {
    width:100%;
    padding:10px;
    margin-top:10px;
    border:none;
    border-radius:8px;
    cursor:pointer;
}

.update { background:#28a745; color:white; }
.back { background:#007bff; color:white; }
.logout { background:red; color:white; }
</style>

</head>

<body>

<form runat="server">

<div class="card">

<h2>👤 User Profile</h2>

<div class="info">
    <span class="label">Name:</span>
    <asp:Label ID="lblName" runat="server"></asp:Label>
</div>

<div class="info">
    <span class="label">Email:</span>
    <asp:Label ID="lblEmail" runat="server"></asp:Label>
</div>

<div class="info">
    <span class="label">Phone:</span>
    <asp:Label ID="lblPhone" runat="server"></asp:Label>
</div>

<hr />

<h3>Edit Profile</h3>

<asp:TextBox ID="txtName" runat="server" placeholder="New Name"></asp:TextBox>
<asp:TextBox ID="txtPhone" runat="server" placeholder="New Phone"></asp:TextBox>

<asp:Button ID="btnUpdate" runat="server" Text="Update Profile"
    CssClass="update" OnClick="btnUpdate_Click" />

<asp:Button ID="btnBack" runat="server" Text="⬅ Back"
    CssClass="back" OnClick="btnBack_Click" />

<asp:Button ID="btnLogout" runat="server" Text="Logout"
    CssClass="logout" OnClick="btnLogout_Click" />

</div>

</form>

</body>
</html>