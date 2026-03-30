<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Notification.aspx.cs" Inherits="SmartParkingSystem.Notification" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Notifications</title>

<style>
body{
    font-family:Arial;
    background:#eef2f3;
}

.box{
    width:500px;
    margin:auto;
    margin-top:30px;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 10px gray;
}

.notification{
    background:#e7f3ff;
    padding:10px;
    margin-bottom:10px;
    border-left:5px solid blue;
}
</style>

</head>

<body>

<form id="form1" runat="server">

<div class="box">

<h2>Send Notification</h2>

<asp:TextBox ID="txtNotify" runat="server" Width="100%" Height="40px"></asp:TextBox>
<br /><br />

<asp:Button ID="btnSend" runat="server" Text="Send Notification" OnClick="btnSend_Click" />
<br /><br />

<asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label>

<hr />

<h2>Notifications</h2>

<div class="notification">
Your parking slot A12 will expire in 30 minutes.
</div>

<div class="notification">
Payment successful for Slot B3.
</div>

<div class="notification">
Reminder: Your parking time ends at 6:00 PM.
</div>

</div>

</form>

</body>
</html>