<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyBookings.aspx.cs" Inherits="SmartParkingSystem.MyBookings" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>My Bookings</title>

<style>
body {
    font-family: Arial;
    background: linear-gradient(135deg, #36d1dc, #5b86e5);
    margin:0;
    padding:0;
}

h2 {
    text-align:center;
    color:white;
    margin-top:30px;
}

.table-box {
    width:95%;
    margin:auto;
    margin-top:30px;
    background:white;
    padding:30px;
    border-radius:20px;
}

/* Make table full width */
table, .aspNetGridView {
    width:100%;
    border-collapse:collapse;
}

/* Header */
th {
    background:#1976d2;
    color:white;
    padding:15px;
    font-size:16px;
}

/* Rows */
td {
    padding:15px;
    font-size:15px;
    text-align:center;
}

/* Bigger table */
.aspNetGridView {
    width:100%;
}

/* Optional hover effect */
tr:hover {
    background:#f5f5f5;
}

/* Status Colors */
.pending { color:orange; font-weight:bold; }
.accepted { color:green; font-weight:bold; }
.rejected { color:red; font-weight:bold; }
.cancelled { color:gray; font-weight:bold; }

/* Buttons */
.btn-cancel {
    background:red;
    color:white;
    border:none;
    padding:6px 12px;
    border-radius:6px;
    cursor:pointer;
}

.btn-disabled {
    background:gray;
    color:white;
    border:none;
    padding:6px 12px;
    border-radius:6px;
    cursor:not-allowed;
}
</style>

</head>

<body>

<form runat="server">

<h2>My Bookings</h2>

<div class="table-box">

<asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="false"
    OnRowCommand="GridView1_RowCommand">

    <Columns>

        <asp:BoundField DataField="BookingId" HeaderText="ID" />
        <asp:BoundField DataField="Vehicle" HeaderText="Vehicle" />
        <asp:BoundField DataField="Type" HeaderText="Type" />
        <asp:BoundField DataField="Site" HeaderText="Site" />
        <asp:BoundField DataField="Slot" HeaderText="Slot" />
        <asp:TemplateField HeaderText="Status">
            <ItemTemplate>
                <asp:Label ID="lblStatus" runat="server"
                    Text='<%# Eval("Status") %>'
                    CssClass='<%# 
                        Eval("Status").ToString() == "Pending" ? "pending" :
                        Eval("Status").ToString() == "Accepted" ? "accepted" :
                        Eval("Status").ToString() == "Rejected" ? "rejected" :
                        "cancelled"
                    %>'>
                </asp:Label>
            </ItemTemplate>
        </asp:TemplateField>

        <asp:BoundField DataField="Date" HeaderText="Date" />

        
        <asp:TemplateField HeaderText="Action">
            <ItemTemplate>

                <asp:Button ID="btnCancel" runat="server"
                    Text="Cancel"
                    CommandName="CancelBooking"
                    CommandArgument='<%# Eval("BookingId") %>'
                    CssClass='<%# Eval("Status").ToString() == "Cancelled" ? "btn-disabled" : "btn-cancel" %>'
                    Enabled='<%# Eval("Status").ToString() != "Cancelled" %>' />

            </ItemTemplate>
        </asp:TemplateField>

    </Columns>

</asp:GridView>

</div>

</form>

</body>
</html>