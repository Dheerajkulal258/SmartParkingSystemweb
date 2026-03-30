<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserDashboard.aspx.cs" Inherits="SmartParkingSystem.UserDashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<title>User Dashboard</title>

<style>

body{
margin:0;
font-family:'Segoe UI';
background:linear-gradient(135deg,#36d1dc,#5b86e5);
color:white;
}

/* Sidebar */

.sidebar{
width:230px;
height:100vh;
background:rgba(0,0,0,0.35);
position:fixed;
padding-top:30px;
}

.sidebar h2{
text-align:center;
margin-bottom:30px;
}

.sidebar a{
display:block;
padding:15px;
color:white;
text-decoration:none;
transition:0.3s;
}

.sidebar a:hover{
background:rgba(255,255,255,0.2);
}

/* Main */

.main{
margin-left:230px;
padding:30px;
}

.topbar{
font-size:26px;
margin-bottom:30px;
}

/* Cards */

.cards{
display:flex;
flex-wrap:wrap;
gap:25px;
}

.card{
width:240px;
padding:25px;
border-radius:20px;
background:rgba(255,255,255,0.15);
backdrop-filter:blur(10px);
text-align:center;
transition:0.3s;
}

.card:hover{
transform:translateY(-8px);
}

.card h2{
margin-bottom:10px;
}

.btn{
padding:8px 20px;
border:none;
border-radius:20px;
background:white;
color:#5b86e5;
font-weight:bold;
cursor:pointer;
}

.btn:hover{
background:#f2f2f2;
}

</style>

</head>

<body>

<form id="form1" runat="server">

<!-- Sidebar -->

<div class="sidebar">

<h2>User Panel</h2>

<a href="#">Dashboard</a>
<a href="#">Book Parking</a>
<a href="#">My Bookings</a>

</div>


<!-- Main Section -->

<div class="main">

<div class="topbar">
Welcome,
<asp:Label ID="lblUser" runat="server"></asp:Label>
🚗
</div>


<div class="cards">

<div class="card">
<h2>Book Parking</h2>
<p>Reserve your parking slot</p>

<asp:Button ID="btnBook"
runat="server"
Text="Book Slot"
CssClass="btn"
OnClick="btnBook_Click"/>
</div>


<div class="card">
<h2>My Bookings</h2>
<p>View your reserved slots</p>

<asp:Button ID="btnView"
runat="server"
Text="View"
CssClass="btn"
OnClick="btnView_Click"/>
</div>


<div class="card">
<h2>Profile</h2>
<p>View user details</p>

<asp:Button ID="btnProfile"
runat="server"
Text="Profile"
CssClass="btn"
OnClick="btnProfile_Click"/>
</div>

<!--<div class="card">
<h2>Logout</h2>
<p>Exit the system</p>

<asp:Button ID="btnLogout"
runat="server"
Text="Logout"
CssClass="btn"
OnClick="btnLogout_Click"/>
</div>-->

</div>

</div>

</form>

</body>
</html>