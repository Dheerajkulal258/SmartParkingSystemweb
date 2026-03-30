<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="Home" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Smart Parking System</title>

    <style>

        body {
            margin: 0;
            font-family: 'Segoe UI';
            color: white;
            overflow-x: hidden;
        }

        /* Animated Background */

        body {
            background: linear-gradient(-45deg, #667eea, #764ba2, #ff758c, #36d1dc);
            background-size: 400% 400%;
            animation: gradientBG 12s ease infinite;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* Navbar */

        .navbar {
            padding: 15px 40px;
            font-size: 22px;
            font-weight: bold;
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            box-shadow: 0 4px 15px rgba(0,0,0,0.3);
        }

        /* Hero */

        .hero {
            text-align: center;
            padding: 60px 20px;
        }

        .hero h1 {
            font-size: 50px;
            margin-bottom: 10px;
        }

        .hero p {
            font-size: 18px;
            opacity: 0.9;
        }

        /* Stats */

        .stats {
            display: flex;
            justify-content: center;
            gap: 40px;
            flex-wrap: wrap;
            padding: 30px;
        }

        .stat-box {
            width: 200px;
            padding: 25px;
            border-radius: 20px;
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(15px);
            text-align: center;
            box-shadow: 0 8px 30px rgba(0,0,0,0.3);
            transition: 0.4s;
        }

        .stat-box:hover {
            transform: translateY(-10px) scale(1.05);
        }

        .number {
            font-size: 34px;
            font-weight: bold;
        }

        /* Info Cards */

        .info {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 25px;
            padding: 40px;
        }

        .card {
            width: 260px;
            padding: 25px;
            border-radius: 20px;
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(15px);
            box-shadow: 0 8px 30px rgba(0,0,0,0.3);
            transition: 0.4s;
        }

        .card:hover {
            transform: scale(1.05);
        }

        /* Dashboard */

        .dashboard {
            text-align: center;
            padding: 50px 20px;
        }

        .dash-container {
            display: flex;
            justify-content: center;
            gap: 30px;
            flex-wrap: wrap;
        }

        .dash-card {
            width: 250px;
            padding: 25px;
            border-radius: 20px;
            background: rgba(255,255,255,0.2);
            backdrop-filter: blur(15px);
            transition: 0.4s;
        }

        .dash-card:hover {
            transform: translateY(-12px) scale(1.05);
        }

        .btn {
            padding: 10px 20px;
            border-radius: 25px;
            border: none;
            background: white;
            color: #764ba2;
            font-weight: bold;
            cursor: pointer;
            margin-top: 10px;
        }

        .btn:hover {
            background: #f1f1f1;
        }

        /* Footer */

        .footer {
            text-align: center;
            padding: 20px;
            background: rgba(0,0,0,0.3);
            margin-top: 30px;
        }

    </style>

</head>

<body>

<form id="form1" runat="server">

    <!-- Navbar -->
    <div class="navbar">
        🚗 Smart Parking Management System
    </div>

    <!-- Hero -->
    <div class="hero">
        <h1>Smart Parking Solution</h1>
        <p>Real-Time Parking • Easy Booking • Secure Management</p>
    </div>

    <!-- Statistics -->
    <div class="stats">

        <div class="stat-box">
            <div class="number" id="sites">0</div>
            Parking Sites
        </div>

        <div class="stat-box">
            <div class="number" id="slots">0</div>
            Parking Slots
        </div>

        <div class="stat-box">
            <div class="number" id="users">0</div>
            Registered Users
        </div>

    </div>

    <!-- Info -->
    <div class="info">

        <div class="card">
            <h2>Multiple Sites</h2>
            <p>Parking available across different city locations.</p>
        </div>

        <div class="card">
            <h2>Live Tracking</h2>
            <p>Know slot availability before you arrive.</p>
        </div>

        <div class="card">
            <h2>Secure Parking</h2>
            <p>Safe monitored areas with automated booking.</p>
        </div>

        <div class="card">
            <h2>Online Booking</h2>
            <p>Reserve your slot instantly anytime.</p>
        </div>

    </div>

    <!-- Dashboard -->
    <div class="dashboard">

        <h1>Dashboard Access</h1>

        <div class="dash-container">

            <div class="dash-card">
                <h2>User Login</h2>
                <asp:Button ID="btnUser" runat="server" Text="Login"
                    CssClass="btn" PostBackUrl="UserLogin.aspx" />
            </div>

            <div class="dash-card">
                <h2>User Registration</h2>
                <asp:Button ID="btnRegister" runat="server" Text="Register"
                    CssClass="btn" PostBackUrl="UserRegister.aspx" />
            </div>

            <div class="dash-card">
                <h2>Admin Panel</h2>
                <asp:Button ID="btnAdmin" runat="server" Text="Admin Login"
                    CssClass="btn" PostBackUrl="AdminLogin.aspx" />
            </div>

        </div>

    </div>

    <!-- Footer -->
    <div class="footer">
        © 2026 Smart Parking System | ASP.NET Project
    </div>

</form>

<!-- Counter Animation Script -->

<script>

    function animateValue(id, start, end, duration) {
        let range = end - start;
        let current = start;
        let increment = end > start ? 1 : -1;
        let stepTime = Math.abs(Math.floor(duration / range));
        let obj = document.getElementById(id);

        let timer = setInterval(function () {
            current += increment;
            obj.innerHTML = current + "+";
            if (current == end) {
                clearInterval(timer);
            }
        }, stepTime);
    }

    window.onload = function () {
        animateValue("sites", 0, 12, 1500);
        animateValue("slots", 0, 250, 1500);
        animateValue("users", 0, 500, 1500);
    };

</script>

</body>
</html>