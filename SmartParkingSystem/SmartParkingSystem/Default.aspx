<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Smart Parking System</title>

    <style>

        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
            height: 100vh;
            color: white;
        }

        /* Navbar */

        .navbar {
            padding: 15px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: rgba(255,255,255,0.05);
            backdrop-filter: blur(10px);
            box-shadow: 0 4px 20px rgba(0,0,0,0.4);
        }

        .logo {
            font-size: 22px;
            font-weight: bold;
            color: #00e5ff;
        }

        .nav-links a {
            color: white;
            text-decoration: none;
            margin-left: 20px;
            font-size: 15px;
            transition: 0.3s;
        }

        .nav-links a:hover {
            color: #00e5ff;
        }

        /* Hero */

        .hero {
            text-align: center;
            padding: 50px 20px;
        }

        .hero h1 {
            font-size: 40px;
            margin-bottom: 10px;
        }

        .hero p {
            color: #ddd;
        }

        /* Container */

        .container {
            display: flex;
            justify-content: center;
            gap: 30px;
            flex-wrap: wrap;
            padding: 30px;
        }

        /* Glass Cards */

        .card {
            width: 270px;
            padding: 30px;
            border-radius: 20px;
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(15px);
            border: 1px solid rgba(255,255,255,0.2);
            box-shadow: 0 8px 32px rgba(0,0,0,0.4);
            text-align: center;
            transition: 0.4s;
            position: relative;
            overflow: hidden;
        }

        /* Color Glow Inside Cards */

        .card::before {
            content: "";
            position: absolute;
            width: 150%;
            height: 150%;
            background: linear-gradient(45deg, #00e5ff, #0072ff, #00ffcc);
            top: -50%;
            left: -50%;
            opacity: 0.2;
            transform: rotate(25deg);
        }

        .card:hover {
            transform: translateY(-12px) scale(1.05);
            box-shadow: 0 0 25px rgba(0,255,255,0.4);
        }

        .card h2 {
            margin-bottom: 15px;
            position: relative;
        }

        .card p {
            color: #ccc;
            font-size: 14px;
            margin-bottom: 20px;
            position: relative;
        }

        /* Buttons */

        .btn {
            padding: 10px 22px;
            border-radius: 25px;
            border: none;
            background: linear-gradient(45deg, #00e5ff, #0072ff);
            color: white;
            cursor: pointer;
            font-size: 14px;
            transition: 0.4s;
            position: relative;
        }

        .btn:hover {
            box-shadow: 0 0 15px #00e5ff;
        }

        /* Footer */

        .footer {
            text-align: center;
            padding: 15px;
            color: #ddd;
            margin-top: 20px;
        }

    </style>

</head>

<body>

<form id="form1" runat="server">

    <!-- Navbar -->
    <div class="navbar">
        <div class="logo">Smart Parking</div>

        <div class="nav-links">
            <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="Default.aspx">Home</asp:HyperLink>
            <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="UserLogin.aspx">User Login</asp:HyperLink>
            <asp:HyperLink ID="HyperLink3" runat="server" NavigateUrl="AdminLogin.aspx">Admin</asp:HyperLink>
        </div>
    </div>

    <!-- Hero -->
    <div class="hero">
        <h1>Smart Parking Management System</h1>
        <p>Modern • Secure • Efficient Parking Solution</p>
    </div>

    <!-- Glass Cards -->
    <div class="container">

        <div class="card">
            <h2>User Login</h2>
            <p>Access your account to book and manage parking slots.</p>
            <asp:Button ID="btnUser" runat="server" Text="Login"
                CssClass="btn" PostBackUrl="UserLogin.aspx" />
        </div>

        <div class="card">
            <h2>Register</h2>
            <p>Create a new account and start using the system.</p>
            <asp:Button ID="btnRegister" runat="server" Text="Register"
                CssClass="btn" PostBackUrl="UserRegister.aspx" />
        </div>

        <div class="card">
            <h2>Admin Panel</h2>
            <p>Manage users, parking slots and system reports.</p>
            <asp:Button ID="btnAdmin" runat="server" Text="Admin Login"
                CssClass="btn" PostBackUrl="AdminLogin.aspx" />
        </div>

    </div>

    <div class="footer">
        © 2026 Smart Parking System | ASP.NET Project
    </div>

</form>

</body>
</html>