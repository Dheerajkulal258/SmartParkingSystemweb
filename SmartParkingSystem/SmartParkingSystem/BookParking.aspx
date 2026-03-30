<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BookParking.aspx.cs" Inherits="SmartParkingSystem.BookParking" UnobtrusiveValidationMode="None" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Book Parking</title>

<style>
body {
    margin:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: linear-gradient(135deg, #43cea2, #185a9d);
    font-family: Arial;
}

.glass {
    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(15px);
    padding:40px;
    border-radius:15px;
    width:320px;
    color:white;
    text-align:center;
}

input, select {
    width:100%;
    padding:10px;
    margin-top:10px;
    border:none;
    border-radius:8px;
}

.btn {
    background:#00dbde;
    color:white;
    padding:10px;
    border:none;
    margin-top:15px;
    cursor:pointer;
    border-radius:8px;
}

/* Validation text */
.error {
    color: #ffcccb;
    font-size: 12px;
}
</style>

</head>

<body>

<form runat="server">

<div class="glass">

<h2>Book Parking</h2>

<!-- Vehicle -->
<asp:TextBox ID="txtVehicle" runat="server" 
    placeholder="Vehicle Number"
    onkeyup="this.value = this.value.toUpperCase();">
</asp:TextBox>

<asp:RequiredFieldValidator 
    ControlToValidate="txtVehicle"
    ErrorMessage="Enter vehicle number"
    CssClass="error"
    runat="server" />

<asp:RegularExpressionValidator
    ControlToValidate="txtVehicle"
    ValidationExpression="^[A-Z]{2}[0-9]{2}[A-Z]{2}[0-9]{4}$"
    ErrorMessage="Format: KA01AB1234"
    CssClass="error"
    runat="server" />

<!-- Vehicle Type -->
<asp:DropDownList ID="ddlType" runat="server" AutoPostBack="true"
    OnSelectedIndexChanged="ddlType_SelectedIndexChanged">

    <asp:ListItem Text="Select Type" Value="" />
    <asp:ListItem Text="Bike" Value="Bike" />
    <asp:ListItem Text="Car" Value="Car" />
</asp:DropDownList>

<asp:RequiredFieldValidator 
    ControlToValidate="ddlType"
    InitialValue=""
    ErrorMessage="Select vehicle type"
    CssClass="error"
    runat="server" />

<!-- Site -->
<asp:DropDownList ID="ddlSite" runat="server" AutoPostBack="true"
    OnSelectedIndexChanged="ddlSite_SelectedIndexChanged">
</asp:DropDownList>

<asp:RequiredFieldValidator 
    ControlToValidate="ddlSite"
    InitialValue=""
    ErrorMessage="Select site"
    CssClass="error"
    runat="server" />

<br /><br />

<!-- Slots -->
<asp:DropDownList ID="ddlSlot" runat="server">
</asp:DropDownList>

<asp:RequiredFieldValidator 
    ControlToValidate="ddlSlot"
    InitialValue=""
    ErrorMessage="Select slot"
    CssClass="error"
    runat="server" />

<!-- Button -->
<asp:Button ID="btnBook" runat="server" 
    Text="Book" 
    CssClass="btn" 
    OnClick="btnBook_Click"
    CausesValidation="true" />

<br /><br />

<!-- Message -->
<asp:Label ID="lblMsg" runat="server" ForeColor="Yellow"></asp:Label>

</div>

</form>

</body>
</html>