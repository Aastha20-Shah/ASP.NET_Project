<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="home.aspx.cs" Inherits="BloodDonation.home" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Blood Bank</title>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"/>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Lato:wght@400;700;900&display=swap" rel="stylesheet"/>

    <style>
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Lato', sans-serif;
            background-color: #f9f9f9;
            color: #555;
            line-height: 1.6;
        }

        .container {
            width: 90%;
            max-width: 1100px;
            margin: 0 auto;
        }

        /* --- UPDATED Header / Navbar --- */
        .header {
            background-color: #ffffff;
            /* Softer shadow and a bottom border for a cleaner look */
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
            border-bottom: 1px solid #f0f0f0;
            padding: 0.95rem 0; /* Adjusted padding */
            position: sticky;
            top: 0;
            z-index: 1000;
        }
        
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

       
        .navbar-brand {
            display: flex;
            align-items: center;
            gap: 0.25rem; /* Use gap for spacing instead of negative margin */
            text-decoration: none;
        }

        .navbar-brand img.logo1 {
            height: 70px;
            margin-left:-30px;
        }
        .navbar-brand img.logo2 {
            height:50px;
            margin-left:-15px;
            margin-bottom:5px;
        }

        .nav-menu ul { list-style: none; display: flex; }
        .nav-menu li { margin-left: 2.5rem; }
        .nav-menu a {
            text-decoration: none;
            font-weight: 700;
            font-size: 0.9rem;
            color: #333;
            transition: color 0.3s, border-color 0.3s;
            text-transform: uppercase;
            padding: 1rem 0; 
            border-bottom: 3px solid transparent; /* Prepare for hover effect */
        }
        /* New hover effect */
        .nav-menu a:hover, .nav-menu a.active {
            color: #d9534f;
            border-bottom-color: #d9534f;
        }

        .hero-main {
            position: relative;
            background: url('https://images.unsplash.com/photo-1615461065929-4f8ffed6ca40?q=80&w=1329&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D') center/cover no-repeat;
            padding: 7rem 0;
            text-align: center;
            color: white;
        }
        .hero-main::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: linear-gradient(to top, rgba(0,0,0,0.6), rgba(0,0,0,0.3));
        }
        .hero-content {
            position: relative;
        }
        .hero-content h1 {
            font-size: 3.5rem;
            font-weight: 900;
            text-shadow: 2px 2px 5px rgba(0,0,0,0.5);
            margin-bottom: 1rem;
        }
        .hero-content p {
            font-size: 1.2rem;
            max-width: 600px;
            margin: 0 auto 2rem auto;
        }
        .hero-button {
            display: inline-block;
            text-decoration: none;
            background-color: #d9534f;
            color: white;
            padding: 15px 40px;
            font-weight: 700;
            font-size: 1rem;
            border-radius: 5px;
            transition: all 0.3s ease;
            text-transform: uppercase;
        }
        .hero-button:hover {
            background-color: #c9302c;
            transform: translateY(-3px);
        }

        /* --- General Section Styling --- */
        .section { padding: 5rem 0; }
        .section-gray { background-color: #ffffff; }
        .section-title {
            text-align: center;
            font-size: 2.2rem;
            font-weight: 900;
            color: #333;
            margin-bottom: 1rem;
        }
        .section-underline {
            display: block;
            width: 60px;
            height: 4px;
            background-color: #d9534f;
            margin: 0 auto 3rem auto;
            border-radius: 2px;
        }

        /* --- Feature Section --- */
        .feature-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 2rem;
        }
        .feature-card {
            text-align: center;
            padding: 1.5rem;
        }
        .feature-card .icon {
            font-size: 3rem;
            color: #d9534f;
            margin-bottom: 1.5rem;
        }
        .feature-card h4 {
            font-size: 1.2rem;
            font-weight: 700;
            color: #333;
            margin-bottom: 0.5rem;
        }

        /* --- How It Works Section --- */
        .step-card {
            background-color: #fff;
            padding: 2rem;
            border-radius: 8px;
            box-shadow: 0 5px 25px rgba(0,0,0,0.07);
            text-align: center;
        }
        .step-card .step-number {
            display: inline-block;
            width: 50px;
            height: 50px;
            line-height: 50px;
            border-radius: 50%;
            background-color: #d9534f;
            color: white;
            font-weight: 700;
            font-size: 1.5rem;
            margin-bottom: 1rem;
        }

        /* --- Footer --- */
        .footer {
            background-color: #333;
            color: #f0f0f0;
            padding: 3rem 0;
            text-align: center;
        }
        .footer p {
            font-size: 0.9rem;
        }

       
        @media (max-width: 900px) {
            .feature-grid { grid-template-columns: 1fr; }
        }
        @media (max-width: 768px) {
            .hero-content h1 { font-size: 2.5rem; }
            .nav-menu { display: none; } /* Basic responsive menu handling */
        }

    </style>
</head>
<body>
<form id="form1" runat="server">
    <!-- HEADER -->
    <header class="header">
        <div class="container">
            <div class="navbar">
                <a class="navbar-brand" href="#">
                    <img src="logo1.png" alt="Blood Bank Logo" class="logo1" onerror="this.onerror=null;"/>
                    <img src="logo2.png" alt="Blood Bank Name" class="logo2" onerror="this.onerror=null;"/>
                </a>
                <nav class="nav-menu">
                    <ul>
                        <li><a class="active" href="home.aspx">Home</a></li>
                        <li><a href="Registration.aspx">Register</a></li>
                        <li><a href="Login.aspx">Login</a></li>
                    </ul>
                </nav>
            </div>
        </div>
    </header>

    <!-- HERO SECTION -->
    <section class="hero-main">
        <div class="hero-content container">
            <h1>Donate Blood, Save a Life</h1>
            <p>Your contribution is a beacon of hope. Join our mission to ensure a safe and sufficient blood supply for all.</p>
            <a href="Login.aspx" class="hero-button">Donor or Recevier</a>
        </div>
    </section>

    <!-- FEATURES SECTION -->
    <section class="section">
        <div class="container">
            <h2 class="section-title">Why Donate With Us?</h2>
            <span class="section-underline"></span>
            <div class="feature-grid">
                <div class="feature-card">
                    <div class="icon"><i class="fas fa-heart-pulse"></i></div>
                    <h4>Save Lives</h4>
                    <p>Every single donation can help save up to three lives, making a direct impact on families in your community.</p>
                </div>
                <div class="feature-card">
                    <div class="icon"><i class="fas fa-shield-alt"></i></div>
                    <h4>Safe & Simple</h4>
                    <p>Our process is designed to be safe, simple, and comfortable, with trained professionals guiding you at every step.</p>
                </div>
                <div class="feature-card">
                    <div class="icon"><i class="fas fa-users"></i></div>
                    <h4>Join a Community</h4>
                    <p>Become part of a compassionate community of donors dedicated to making a difference in the world.</p>
                </div>
            </div>
        </div>
    </section>

   
    <section class="section section-gray">
        <div class="container">
            <h2 class="section-title">A Simple 3-Step Process</h2>
            <span class="section-underline"></span>
            <div class="feature-grid">
                <div class="step-card">
                    <div class="step-number">1</div>
                    <h4>Register Online</h4>
                    <p>Quickly sign up on our platform. Your information is secure and it only takes a few minutes to create a profile.</p>
                </div>
                <div class="step-card">
                    <div class="step-number">2</div>
                    <h4>Find a Location</h4>
                    <p>Easily find a convenient donation center or a mobile blood drive happening near you and book your slot.</p>
                </div>
                <div class="step-card">
                    <div class="step-number">3</div>
                    <h4>Donate & Inspire</h4>
                    <p>Complete your donation and inspire others by sharing your experience. You are a true hero!</p>
                </div>
            </div>
        </div>
    </section>

    <!-- FOOTER -->
    <footer class="footer">
        <div class="container">
            <p>&copy; <%= DateTime.Now.Year %> LifeStream Connect. All Rights Reserved.</p>
        </div>
    </footer>
</form>

</body>
</html>
