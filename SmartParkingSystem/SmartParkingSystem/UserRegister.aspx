<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserRegister.aspx.cs" Inherits="SmartParkingSystem.Register" UnobtrusiveValidationMode="None" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Register</title>

<style>
body {
    margin:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:#f06292;
    font-family: Arial;
}

.box {
    background: rgba(255,255,255,0.1);
    padding:40px;
    border-radius:15px;
    width:300px;
    text-align:center;
    color:white;
}

input {
    width:100%;
    padding:10px;
    margin-top:10px;
    border:none;
    border-radius:8px;
}

.btn {
    background:#ff1744;
    color:white;
    padding:10px;
    border:none;
    margin-top:15px;
    cursor:pointer;
    border-radius:8px;
}

.error {
    color:#ffcccb;
    font-size:12px;
}
</style>

</head>

<body>

<form runat="server">

<div class="box">

<h2>Register</h2>

<!-- NAME -->
<asp:TextBox ID="txtName" runat="server" placeholder="Name"></asp:TextBox>
<asp:RequiredFieldValidator ControlToValidate="txtName"
    ErrorMessage="Enter Name" CssClass="error" runat="server" />

<!-- EMAIL -->
<asp:TextBox ID="txtEmail" runat="server" placeholder="Email"></asp:TextBox>
<asp:RequiredFieldValidator ControlToValidate="txtEmail"
    ErrorMessage="Enter Email" CssClass="error" runat="server" />
<asp:RegularExpressionValidator ControlToValidate="txtEmail"
    ValidationExpression="^\w+([.-]?\w+)*@\w+([.-]?\w+)*(\.\w{2,3})+$"
    ErrorMessage="Invalid Email" CssClass="error" runat="server" />

<!-- PASSWORD -->
<asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Password"></asp:TextBox>
<asp:RequiredFieldValidator ControlToValidate="txtPassword"
    ErrorMessage="Enter Password" CssClass="error" runat="server" />
<asp:RegularExpressionValidator ControlToValidate="txtPassword"
    ValidationExpression="^.{6,}$"
    ErrorMessage="Min 6 characters" CssClass="error" runat="server" />

<!-- CONFIRM PASSWORD -->
<asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" placeholder="Confirm Password"></asp:TextBox>
<asp:CompareValidator ControlToCompare="txtPassword"
    ControlToValidate="txtConfirmPassword"
    ErrorMessage="Passwords do not match"
    CssClass="error" runat="server" />

<!-- PHONE -->
<asp:TextBox ID="txtPhone" runat="server" placeholder="Phone"></asp:TextBox>
<asp:RequiredFieldValidator ControlToValidate="txtPhone"
    ErrorMessage="Enter Phone" CssClass="error" runat="server" />
<asp:RegularExpressionValidator ControlToValidate="txtPhone"
    ValidationExpression="^[0-9]{10}$"
    ErrorMessage="Enter valid 10-digit phone"
    CssClass="error" runat="server" />

<!-- BUTTON -->
<asp:Button ID="btnRegister" runat="server"
    Text="Register"
    CssClass="btn"
    OnClick="btnRegister_Click"
    CausesValidation="true" />

<br /><br />

<asp:Label ID="lblMsg" runat="server"></asp:Label>

</div>

</form>

</body>
</html>