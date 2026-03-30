<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="SmartParkingSystem.AdminDashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Admin Dashboard</title>

<style>
body {
    font-family: 'Segoe UI';
    background: #f4f6f9;
    margin:0;
}

.header {
    background:#1e293b;
    color:white;
    padding:15px;
    text-align:center;
    font-size:24px;
}

.container {
    width:90%;
    margin:30px auto;
    background:white;
    padding:20px;
    border-radius:10px;
    box-shadow:0 5px 15px rgba(0,0,0,0.1);
}
    .cards {
    display:flex;
    justify-content:space-around;
    margin:20px;
}

.card {
    background:white;
    color:black;
    padding:20px;
    border-radius:10px;
    width:200px;
    text-align:center;
    box-shadow:0 5px 15px rgba(0,0,0,0.3);
}

table {
    width:100%;
    border-collapse: collapse;
}

th {
    background:#111827;
    color:white;
    padding:12px;
}

td {
    padding:10px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

.status-pending { color:orange; font-weight:bold; }
.status-accepted { color:green; font-weight:bold; }
.status-rejected { color:red; font-weight:bold; }

.btn {
    padding:6px 12px;
    border:none;
    border-radius:5px;
    cursor:pointer;
}

.btn-accept {
    background:green;
    color:white;
}

.btn-reject {
    background:red;
    color:white;
}

.btn:hover {
    opacity:0.8;
}
</style>
</head>

<body>

<form id="form1" runat="server">

<div class="header">🚗 Admin Dashboard</div>
        <div class="cards">
    <div class="card">
        <h3>Pending</h3>
        <asp:Label ID="lblPending" runat="server" Text="0"></asp:Label>
    </div>

    <div class="card">
        <h3>Accepted</h3>
        <asp:Label ID="lblAccepted" runat="server" Text="0"></asp:Label>
    </div>

    <div class="card">
        <h3>Rejected</h3>
        <asp:Label ID="lblRejected" runat="server" Text="0"></asp:Label>
    </div>
</div>

<div class="container">

<asp:GridView ID="GridView1" runat="server"
    AutoGenerateColumns="False"
    OnRowCommand="GridView1_RowCommand">

<Columns>

    <asp:BoundField DataField="BookingId" HeaderText="ID" />
    <asp:BoundField DataField="Vehicle" HeaderText="Vehicle" />
    <asp:BoundField DataField="Type" HeaderText="Type" />
    <asp:BoundField DataField="Site" HeaderText="Site" />
    <asp:BoundField DataField="Slot" HeaderText="Slot" />
    <asp:BoundField DataField="Date" HeaderText="Date" />

    <asp:TemplateField HeaderText="Status">
        <ItemTemplate>
            <span class='<%# "status-" + Eval("Status").ToString().ToLower() %>'>
                <%# Eval("Status") %>
            </span>
        </ItemTemplate>
    </asp:TemplateField>

    <asp:TemplateField HeaderText="Actions">
        <ItemTemplate>

            <asp:Button ID="btnAccept" runat="server"
                Text="Accept"
                CssClass="btn btn-accept"
                CommandName="Accept"
                CommandArgument='<%# Eval("IdString") %>' />

            <asp:Button ID="btnReject" runat="server"
                Text="Reject"
                CssClass="btn btn-reject"
                CommandName="Reject"
                CommandArgument='<%# Eval("IdString") %>' />

        </ItemTemplate>
    </asp:TemplateField>
</Columns>
</asp:GridView>

</div>

</form>

</body>
</html>