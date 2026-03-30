<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="CarParking.Payment" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Parking Payment</title>

<style>

body{
font-family:Arial;
background:#f2f2f2;
}

.payment-box{
width:400px;
margin:auto;
margin-top:80px;
padding:30px;
background:white;
border-radius:10px;
box-shadow:0 0 10px gray;
text-align:center;
}

button{
padding:10px 20px;
background:#28a745;
border:none;
color:white;
font-size:16px;
border-radius:5px;
}

</style>

</head>

<body>

<form id="form1" runat="server">

<div class="payment-box">

<h2>Parking Payment</h2>

<p>Parking Fee : ₹50</p>

<asp:Button ID="btnPay" runat="server" Text="Pay Now" OnClick="btnPay_Click" />

<br /><br />

<asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label>

</div>

</form>

</body>
</html>