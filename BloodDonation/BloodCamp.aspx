<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BloodCamp.aspx.cs" Inherits="BloodDonation.BloodCamp" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Search Blood Camps - Blood Bank</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"/>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet"/>
    <style>
        /* --- General, Header, and Footer Styles --- */
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f4f7f9; /* Softer background color */
            margin: 0;
            padding: 0;
            line-height: 1.6;
            color: #4A5568; /* Softer text color */
        }
        #form1 { display: flex; flex-direction: column; min-height: 100vh; }
        .header-top-bar {
            background-color: #374151; padding: 0.5rem 1.5rem; display: flex;
            justify-content: flex-end; align-items: center; border-bottom: 1px solid #d1d5db;
        }
        .header-top-bar .asp-button {
            font-weight: bold; padding: 0.25rem 0.75rem; font-size: 0.875rem; border-radius: 0.375rem;
            transition: all 0.3s ease-in-out; box-shadow: 0 1px 3px 0 rgba(0,0,0,0.1), 0 1px 2px 0 rgba(0,0,0,0.06);
            border: none; cursor: pointer; color: white; text-decoration:none; background-color: #22c55e;
        }
        .header-top-bar .asp-button:hover { background-color: #16a34a; }
        .header-main-nav {
            background-color: white; padding: 1rem 1.5rem; display: flex; justify-content: space-between;
            align-items: center; box-shadow: 0 4px 6px -1px rgba(0,0,0,0.05);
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
        .header-main-nav nav ul li a:hover, .header-main-nav nav ul li a.active { color: #d93749; }
        .header-main-nav nav ul li.group { position: relative; }
        .header-main-nav nav ul li.group .fa-caret-down { margin-left: 0.25rem; }
        .header-main-nav nav ul li.group ul {
            position: absolute; display: none; background-color: white; box-shadow: 0 10px 15px -3px rgba(0,0,0,0.1);
            border-radius: 0.375rem; padding: 0.5rem 0; width: 10rem; z-index: 10; top: 100%; left: 0; margin-top: 0.25rem;
            flex-direction: column; gap: 0;
        }
        .header-main-nav nav ul li.group:hover ul { display: block; }
        .header-main-nav nav ul li.group ul li a { padding: 0.5rem 1rem; color: #1f2937; display: block; }
        .header-main-nav nav ul li.group ul li a:hover { background-color: #f3f4f6; }
        .footer {
            background-color: #374151; color: white; padding: 2rem 0;
            text-align: center; margin-top: auto; border-top-left-radius: 0.75rem;
            border-top-right-radius: 0.75rem; box-shadow: inset 0 2px 4px 0 rgba(0,0,0,0.06);
        }
        
        /* --- PROFESSIONAL REDESIGN STYLES --- */
        .page-container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 1.5rem;
        }
        .search-hero-section {
            display: grid;
            grid-template-columns: 1fr 1fr;
            align-items: center;
            gap: 3rem;
            background-color: #ffffff;
            padding: 2rem;
            border-radius: 0.75rem;
            box-shadow: 0 10px 30px rgba(0,0,0,0.07);
        }
        .search-content h1 {
            font-size: 2.5rem;
            font-weight: 700;
            color: #1a202c;
            margin-top: 0;
            line-height: 1.2;
        }
        .search-content p {
            font-size: 1.1rem;
            margin-bottom: 2rem;
        }
        .search-form .form-group {
            margin-bottom: 1.25rem;
        }
        .search-form .form-group label {
            display: block;
            font-weight: 600;
            margin-bottom: 0.5rem;
        }
        .search-form .form-control {
            width: 100%;
            padding: 0.8rem 1rem;
            border-radius: 0.5rem;
            border: 1px solid #cbd5e0;
            font-size: 1rem;
            box-sizing: border-box;
            transition: border-color 0.2s, box-shadow 0.2s;
        }
        .search-form .form-control:focus {
            outline: none;
            border-color: #d93749;
            box-shadow: 0 0 0 3px rgba(217, 55, 73, 0.2);
        }
        .search-form .search-btn {
            width: 100%;
            padding: 0.9rem;
            font-size: 1.1rem;
            font-weight: 600;
            color: white;
            background-color: #d93749; /* Professional Red */
            border: none;
            border-radius: 0.5rem;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .search-form .search-btn:hover { background-color: #b72c3b; }
        
        .search-image-container img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 0.75rem;
        }
        
        .results-section { margin-top: 3rem; }
        .results-section h2 {
            text-align: center;
            font-size: 2rem;
            margin-bottom: 2rem;
            color: #1a202c;
        }
        .camp-card {
            background-color: #fff;
            border-radius: 0.75rem;
            margin-bottom: 1.5rem;
            box-shadow: 0 4px 20px rgba(0,0,0,0.06);
            overflow: hidden;
            border: 1px solid #e2e8f0;
            transition: box-shadow 0.3s ease;
        }
        .camp-card:hover {
             box-shadow: 0 8px 30px rgba(0,0,0,0.1);
        }
        .card-header {
            background-color: #fce8e9; /* Light red header */
            padding: 1rem 1.5rem;
            border-bottom: 1px solid #f6d1d4;
        }
        .card-header h3 {
            margin: 0;
            font-size: 1.4rem;
            color: #b72c3b;
        }
        .card-body {
            padding: 1.5rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .card-details {
            display: flex;
            flex-direction: column;
            gap: 1rem;
        }
        .card-details > div {
            display: flex;
            align-items: center;
            gap: 1rem;
        }
        .card-details i {
            font-size: 1.2rem;
            color: #d93749;
            width: 20px;
            text-align: center;
        }
        .card-action a {
            display: inline-block;
            padding: 0.6rem 1.2rem;
            background-color: #ffffff;
            border: 1px solid #d93749;
            color: #d93749;
            text-decoration: none;
            border-radius: 0.5rem;
            font-weight: 600;
            transition: all 0.3s;
        }
        .card-action a:hover {
            background-color: #d93749;
            color: #fff;
        }

        @media (max-width: 992px) {
            .search-hero-section { grid-template-columns: 1fr; }
            .search-image-container { display: none; } /* Hide image on smaller screens */
        }
        @media (max-width: 768px) {
            .card-body { flex-direction: column; align-items: flex-start; gap: 1.5rem; }
        }

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header-top-bar">
             <div><asp:Button ID="btnLogin" runat="server" Text="LOGOUT" CssClass="asp-button" /></div>
        </div>
        <header class="header-main-nav">
             <div class="logo-section">
                <img src="logo1.png" alt="Blood Bank Logo" height="85px" width="85px"/>
                <img src="logo2.png" alt="Blood Bank Logo" height="52px" width="200px" style="margin-top:-9px"/>
            </div>
            <nav>
                <ul>
                    <li><a href="index.aspx">HOME</a></li>
                    <li><a href="AboutUs.aspx">ABOUT</a></li>
                    <li id="liDonateBlood" runat="server" visible="false"><a href="DonateBlood.aspx">DONATE BLOOD</a></li>
                    <li id="liDonorSearch" runat="server" visible="false"><a href="DonorSearch.aspx">FIND DONOR</a></li>
                    <li class="relative group">
                        <a href="#" class="active">SEARCH <i class="fas fa-caret-down"></i></a>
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

        <main class="page-container">
            <section class="search-hero-section">
                <div class="search-content">
                    <h1>Find a Local Blood Drive</h1>
                    <p>Every pint of blood you donate can help save up to three lives. Use the form below to find a donation camp in your area and make a difference.</p>
                    <div class="search-form">
                        <div class="form-group">
                            <label for="ddlState">State</label>
                            <asp:DropDownList ID="ddlState" runat="server" CssClass="form-control">
                                <asp:ListItem Value="">-- Select State --</asp:ListItem>
                                <asp:ListItem Value="Gujarat">Gujarat</asp:ListItem>
                                <asp:ListItem Value="Maharashtra">Maharashtra</asp:ListItem>
                                <asp:ListItem Value="Rajasthan">Rajasthan</asp:ListItem>
                                <asp:ListItem Value="Delhi">Delhi</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="form-group">
                            <label for="txtCity">City</label>
                            <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" placeholder="e.g., Rajkot"></asp:TextBox>
                        </div>
                        <asp:Button ID="btnSearch" runat="server" Text="Find Camps" CssClass="search-btn" OnClick="btnSearch_Click" />
                    </div>
                </div>
                <div class="search-image-container">
                     <img src="https://plus.unsplash.com/premium_photo-1751969547647-61a76ca3a61f?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OXx8ZG9jdG9yJTIwcGFpdGVudCUyMGNvbnN1bHRhdGlvbnxlbnwwfHwwfHx8MA%3D%3D" alt="A doctor talking to a patient." />
                </div>
            </section>
            
            <section class="results-section">
                <h2>Available Camps</h2>

                <asp:Repeater ID="rptCamps" runat="server">
        <ItemTemplate>
            <div class="camp-card">
                <div class="card-header">
                    <h3><%# Eval("CampName") %></h3>
                </div>
                <div class="card-body">
                    <div class="card-details">
                        <div><i class="fas fa-calendar-alt"></i>
                            <span><%# Eval("Date") %> | <%# Eval("Timings") %></span>
                        </div>
                        <div><i class="fas fa-map-marker-alt"></i>
                            <span><%# Eval("Address") %>, <%# Eval("City") %>, <%# Eval("State") %></span>
                        </div>
                        <div><i class="fas fa-phone"></i>
                            <span>Contact: <%# Eval("Contact") %></span>
                        </div>
                    </div>
                    <div class="card-action">
                                   <a href='<%# Eval("MapLink") %>' target="_blank">
        <i class="fas fa-map-location-dot"></i> View on Map
            
    </a>
                    </div>
                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>

            </section>

        </main>

        <footer class="footer">
            <p>&copy; <%= DateTime.Now.Year %> All rights reserved</p>
        </footer>
    </form>
</body>
</html>