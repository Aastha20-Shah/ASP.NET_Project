<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AboutUs.aspx.cs" Inherits="BloodDonation.AboutUs" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>About Us - Blood Bank</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"/>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet"/>
    <style>
        /* General Body Styles from index.aspx */
        body {
            font-family: 'Inter', sans-serif;
            background-color: rgb(232, 241, 244);
            margin: 0;
            padding: 0;
            line-height: 1.5;
            color: #333;
        }

        #form1 {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        /* Header Styles from index.aspx */
        .header-top-bar {
            background-color: #374151;
            padding: 0.5rem 1.5rem;
            display: flex;
            justify-content: flex-end;
            align-items: center;
            border-bottom: 1px solid #d1d5db;
        }
        .header-top-bar > div { display: flex; flex-direction: column; gap: 0.5rem; }
        @media (min-width: 640px) { .header-top-bar > div { flex-direction: row; gap: 1rem; } }
        .header-top-bar .asp-button {
            font-weight: bold; padding: 0.25rem 0.75rem; font-size: 0.875rem; border-radius: 0.375rem;
            transition: all 0.3s ease-in-out; box-shadow: 0 1px 3px 0 rgba(0, 0, 0, 0.1), 0 1px 2px 0 rgba(0, 0, 0, 0.06);
            border: none; cursor: pointer; color: white; text-decoration:none;
        }
        .header-top-bar .bg-green-500 { background-color: #22c55e; }
        .header-top-bar .bg-green-500:hover { background-color: #16a34a; }

        .header-main-nav {
            background-color: white; padding: 1rem 1.5rem; display: flex; justify-content: space-between;
            align-items: center; box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            border-bottom-left-radius: 0.75rem; border-bottom-right-radius: 0.75rem; flex-wrap: wrap;
        }
        .header-main-nav .logo-section { display: flex; align-items: center; margin-bottom: 1rem; }
        @media (min-width: 768px) { .header-main-nav .logo-section { margin-bottom: 0; } }
        .header-main-nav .logo-section img { margin-right: -1rem; }
        .header-main-nav nav { flex-grow: 1; display: flex; justify-content: flex-end; }
        .header-main-nav nav ul { display: flex; flex-direction: column; flex-wrap: wrap; justify-content: center; gap: 1rem; list-style: none; padding: 0; margin: 0; }
        @media (min-width: 768px) { .header-main-nav nav ul { flex-direction: row; justify-content: flex-end; gap: 1.5rem; } }
        .header-main-nav nav ul li a {
            color: #4b5563; font-weight: 600; transition: all 0.3s ease-in-out; padding: 0.5rem 0.75rem;
            border-radius: 0.375rem; text-decoration: none; display: flex; align-items: center;
        }
        .header-main-nav nav ul li a:hover, .header-main-nav nav ul li a.active { color: #dc2626; }
        .header-main-nav nav ul li.group { position: relative; }
        .header-main-nav nav ul li.group .fa-caret-down { margin-left: 0.25rem; }
        .header-main-nav nav ul li.group ul {
            position: absolute; display: none; background-color: white; box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
            border-radius: 0.375rem; padding: 0.5rem 0; width: 10rem; z-index: 10; top: 100%; left: 0; margin-top: 0.25rem;
            flex-direction: column; gap: 0;
        }
        .header-main-nav nav ul li.group:hover ul { display: block; }
        .header-main-nav nav ul li.group ul li a { padding: 0.5rem 1rem; color: #1f2937; display: block; }
        .header-main-nav nav ul li.group ul li a:hover { background-color: #f3f4f6; }

        /* MODIFIED & NEW STYLES FOR ABOUT US PAGE CONTENT */
        .main-content {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 1.5rem;
            display: flex;
            flex-direction: column;
            gap: 2.5rem;
        }
        .about-section, .mission-vision-section, .impact-section, .team-section, .what-we-do-section {
            background-color: #ffffff;
            padding: 2.5rem;
            border-radius: 0.75rem;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
        }
        .section-title {
            font-size: 2.25rem; font-weight: bold; color: #1f2937; margin-bottom: 1.5rem;
            padding-bottom: 0.5rem; border-bottom: 3px solid #ef4444; display: inline-block;
        }
         .section-title i { margin-right: 1rem; color: #ef4444; }
        
        /* Two-column layout for the main 'About Us' section */
        .about-layout {
            display: flex;
            align-items: center;
            gap: 2.5rem;
        }
        .about-text, .about-image { flex: 1; }
        .about-image img {
            width: 100%;
            height: auto;
            border-radius: 0.75rem;
            box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1), 0 2px 4px -1px rgba(0,0,0,0.06);
        }
         /* Responsive stacking for about layout */
        @media (max-width: 768px) {
            .about-layout { flex-direction: column; }
        }

        .about-text p { font-size: 1.1rem; color: #4b5563; line-height: 1.7; margin-bottom: 1rem; }
        .about-text .founded-text { font-style: italic; color: #6b7280; margin-top: 1.5rem; }

        .mission-vision-container { display: flex; flex-direction: column; gap: 2rem; }
        @media (min-width: 768px) { .mission-vision-container { flex-direction: row; gap: 2.5rem; } }
        .mission-box, .vision-box {
            flex: 1; background-color: #f9fafb; padding: 1.5rem;
            border-left: 5px solid #ef4444; border-radius: 0.5rem;
        }
        .mission-box h3, .vision-box h3 { font-size: 1.5rem; font-weight: 700; color: #1f2937; margin-bottom: 0.5rem; }
        .mission-box p, .vision-box p { font-size: 1.1rem; color: #4b5563; line-height: 1.7; }
        
        .impact-grid, .what-we-do-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 1.5rem; margin-top: 2rem; }
        .impact-card, .what-we-do-card {
            background-color: #f9fafb; padding: 1.5rem; border-radius: 0.5rem;
            text-align: center; border: 1px solid #e5e7eb;
        }
        .impact-card .icon { font-size: 2.5rem; color: #ef4444; margin-bottom: 1rem; }
        .impact-card .stat { font-size: 2rem; font-weight: bold; color: #1f2937; }
        .impact-card .label { font-size: 1rem; color: #4b5563; }
        .what-we-do-card h4 { font-size: 1.2rem; font-weight: 600; color: #1f2937; }

        .team-section p { font-size: 1.1rem; color: #4b5563; line-height: 1.7; margin-bottom: 1rem; text-align: center; }
        .team-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 2rem; margin-top: 2rem; }
        .team-member-card {
            background-color: #f9fafb; padding: 2rem; border-radius: 0.5rem;
            text-align: center; border: 1px solid #e5e7eb;
        }
        /* Style for team member photos */
        .team-member-photo {
            width: 150px;
            height: 150px;
            border-radius: 50%; /* Makes the image circular */
            object-fit: cover; /* Ensures the image covers the area without distortion */
            margin: 0 auto 1.5rem auto;
            border: 4px solid #fff;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        .team-member-card h4 { font-size: 1.25rem; font-weight: 700; color: #1f2937; margin: 0; }
        .team-member-card .role { font-size: 1rem; color: #ef4444; font-weight: 500; }

        /* Footer Styles from index.aspx */
        .footer {
            background-color: #374151; color: white; padding: 2rem 0;
            text-align: center; margin-top: auto; border-top-left-radius: 0.75rem;
            border-top-right-radius: 0.75rem; box-shadow: inset 0 2px 4px 0 rgba(0, 0, 0, 0.06);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header-top-bar">
            <div>
                <asp:Button ID="btnLogin" runat="server" Text="LOGOUT" CssClass="asp-button bg-green-500" />
            </div>
        </div>
        <header class="header-main-nav">
             <div class="logo-section">
                <img src="logo1.png" alt="Blood Bank Logo" height="85px" width="85px"/>
                <img src="logo2.png" alt="Blood Bank Logo" height="52px" width="200px" style="margin-top:-9px"/>
            </div>
            <nav>
                <ul>
                    <li><a href="index.aspx">HOME</a></li>
                    <li><a href="AboutUs.aspx" class="active">ABOUT</a></li>
                    <li id="liDonateBlood" runat="server" visible="false"><a href="DonateBlood.aspx">DONATE BLOOD</a></li>
                    <li id="liDonorSearch" runat="server" visible="false"><a href="DonorSearch.aspx">FIND DONOR</a></li>
                    <li class="relative group">
                        <a href="#">SEARCH <i class="fas fa-caret-down"></i></a>
                        <ul>
                            <li><a href="BloodCamp.aspx">Blood Camp</a></li>
                            <li><a href="BloodBank.aspx">Blood Bank</a></li>
                        </ul>
                    </li>
                    <li><a href="Contact.aspx">CONTACT US</a></li>
                    <li><a href="feedback.aspx">FEEDBACK</a></li>
                </ul>
            </nav>
        </header>

        <main class="main-content">
            
            <section class="about-section">
                <div class="about-layout">
                    <div class="about-text">
                        <h2 class="section-title">About Us</h2>
                        <p>
                            <strong>DonateBlood.org</strong> is an initiative developed by the <strong>Jeevan Daan Foundation</strong>, a non-profit organization dedicated to saving lives through voluntary blood donation.
                        </p>
                        <p>
                            This website has been created to digitally connect voluntary donors with those in urgent need of blood, and to provide real-time information about our upcoming blood donation camps.
                        </p>
                        <p class="founded-text">
                            Founded in <strong>2018</strong>, our foundation aims to bridge the gap between blood donors and patients in need.
                        </p>
                    </div>
                    <div class="about-image">
                        <img src="https://images.unsplash.com/photo-1712232415633-095dc9e03c5d?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NDc4fHxibG9vZCUyMGRvbmF0aW9ufGVufDB8fDB8fHww" alt="A volunteer donating blood at a camp."/>
                    </div>
                </div>
            </section>

            <section class="mission-vision-section">
                 <div class="mission-vision-container">
                    <div class="mission-box">
                        <h3><i class="fas fa-bullseye"></i> Our Mission</h3>
                        <p>To ensure that no one loses their life due to a lack of blood. We strive to make blood donation a regular practice in communities through education, accessibility, and trust-building.</p>
                    </div>
                    <div class="vision-box">
                        <h3><i class="fas fa-eye"></i> Our Vision</h3>
                        <p>A future where safe, voluntary blood donation becomes a part of everyone's social responsibility, and every patient in need receives blood on time, every time.</p>
                    </div>
                </div>
            </section>
            
             <section class="what-we-do-section">
                <h2 class="section-title"><i class="fas fa-cogs"></i>What We Do</h2>
                 <div class="what-we-do-grid">
                    <div class="what-we-do-card"><h4>Organize Donation Camps</h4></div>
                    <div class="what-we-do-card"><h4>Build Donor Networks</h4></div>
                    <div class="what-we-do-card"><h4>Partner with Hospitals</h4></div>
                    <div class="what-we-do-card"><h4>Run Awareness Campaigns</h4></div>
                </div>
            </section>

            <section class="impact-section">
                <h2 class="section-title"><i class="fas fa-chart-line"></i>Our Impact So Far</h2>
                <div class="impact-grid">
                    <div class="impact-card">
                        <div class="icon"><i class="fas fa-tint"></i></div>
                        <div class="stat">12,500+</div>
                        <div class="label">Units of Blood Collected</div>
                    </div>
                    <div class="impact-card">
                        <div class="icon"><i class="fas fa-hospital"></i></div>
                        <div class="stat">45+</div>
                        <div class="label">Hospitals Supported</div>
                    </div>
                    <div class="impact-card">
                        <div class="icon"><i class="fas fa-users"></i></div>
                        <div class="stat">300+</div>
                        <div class="label">Volunteers Nationwide</div>
                    </div>
                    <div class="impact-card">
                        <div class="icon"><i class="fas fa-map-marker-alt"></i></div>
                        <div class="stat">20+</div>
                        <div class="label">Cities with Camps Held</div>
                    </div>
                </div>
            </section>

            <section class="team-section">
                <h2 class="section-title" style="display: table; margin-left: auto; margin-right: auto;"><i class="fas fa-user-friends"></i>Our Team</h2>
                <p>
                    Behind DonateBlood.org is a passionate group of volunteers, doctors, social workers, and students working towards one shared goal – to save lives through blood donation.
                </p>
                <div class="team-grid">
                    <div class="team-member-card">
                        <img src="https://images.unsplash.com/photo-1556157382-97eda2d62296?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D" alt="Photo of Amit Sharma" class="team-member-photo"/>
                        <h4>Amit Sharma</h4>
                        <p class="role">Founder & Director</p>
                    </div>
                    <div class="team-member-card">
                        <img src="https://images.unsplash.com/photo-1751399566443-a07d07344bdf?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Nnx8ZmVtYWxlJTIwaW4lMjBwcm9mZXNzaW9uYWwlMjB3ZWFyfGVufDB8fDB8fHww" alt="Photo of Neha Joshi" class="team-member-photo"/>
                        <h4>Neha Joshi</h4>
                        <p class="role">Head of Operations</p>
                    </div>
                    <div class="team-member-card">
                        <img src="https://media.istockphoto.com/id/1399565382/photo/young-happy-mixed-race-businessman-standing-with-his-arms-crossed-working-alone-in-an-office.webp?a=1&b=1&s=612x612&w=0&k=20&c=jdNlxvWfyg_3TeA9YIc5g-bySd-gedAdnifCMFUvNII=" alt="Photo of Ravi Kumar" class="team-member-photo"/>
                        <h4>Ravi Kumar</h4>
                        <p class="role">Volunteer Coordinator</p>
                    </div>
                </div>
            </section>

        </main>

        <footer class="footer">
            <p>&copy; <%= DateTime.Now.Year %> All rights reserved</p>
        </footer>
    </form>
</body>
</html>