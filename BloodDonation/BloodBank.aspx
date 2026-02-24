<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BloodBank.aspx.cs" Inherits="BloodDonation.BloodBank" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Search Blood Banks - Blood Bank</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"/>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet"/>
    <style>
        /* --- General, Header, and Footer Styles (Consistent with previous design) --- */
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f4f7f9;
            margin: 0;
            padding: 0;
            line-height: 1.6;
            color: #4A5568;
        }
        #form1 { display: flex; flex-direction: column; min-height: 100vh; }
        .header-top-bar {
            background-color: #374151; padding: 0.5rem 1.5rem; display: flex;
            justify-content: flex-end; align-items: center; border-bottom: 1px solid #d1d5db;
        }
        .header-top-bar .asp-button {
            font-weight: bold; padding: 0.25rem 0.75rem; font-size: 0.875rem; border-radius: 0.375rem;
            transition: all 0.3s ease-in-out; box-shadow: 0 1px 3px 0 rgba(0,0,0,0.1);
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
        .header-main-nav nav ul li.group ul li a.active { font-weight: bold; color: #d93749; }
        .header-main-nav nav ul li.group ul li a:hover { background-color: #f3f4f6; }
        .footer {
            background-color: #374151; color: white; padding: 2rem 0;
            text-align: center; margin-top: auto; border-top-left-radius: 0.75rem;
            border-top-right-radius: 0.75rem; box-shadow: inset 0 2px 4px 0 rgba(0,0,0,0.06);
        }

        /* --- PROFESSIONAL PAGE STYLES (Adapted for Blood Bank) --- */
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
        .search-form .form-row {
            display: flex;
            gap: 1rem;
            margin-bottom: 1.25rem;
        }
        .search-form .form-group {
            flex: 1;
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
            margin-top:10px;
            font-size: 1.1rem;
            font-weight: 600;
            color: white;
            background-color: #d93749;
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
        .bank-card {
            background-color: #fff;
            border-radius: 0.75rem;
            margin-bottom: 1.5rem;
            box-shadow: 0 4px 20px rgba(0,0,0,0.06);
            overflow: hidden;
            border: 1px solid #e2e8f0;
            transition: box-shadow 0.3s ease;
        }
        .bank-card:hover { box-shadow: 0 8px 30px rgba(0,0,0,0.1); }
        .card-header {
            background-color: #e3f2fd; /* Professional Blue Header */
            padding: 1rem 1.5rem;
            border-bottom: 1px solid #bbdefb;
        }
        .card-header h3 {
            margin: 0;
            font-size: 1.4rem;
            color: #0d47a1;
        }
        .card-body {
            padding: 1.5rem;
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 2rem;
        }
        .card-details {
            display: flex;
            flex-direction: column;
            gap: 1rem;
        }
        .card-details > div {
            display: flex;
            align-items: flex-start;
            gap: 1rem;
        }
        .card-details i {
            font-size: 1.2rem;
            color: #1976d2;
            width: 20px;
            text-align: center;
            margin-top: 3px;
        }
        .blood-groups-container {
            border-left: 1px solid #e2e8f0;
            padding-left: 2rem;
        }
        .blood-groups-container h4 {
            margin: 0 0 1rem 0;
            font-size: 1.1rem;
            color: #1a202c;
        }
        .blood-group-tags {
            display: flex;
            flex-wrap: wrap;
            gap: 0.5rem;
        }
        .tag {
  display: inline-block;
  background: #d93749;
  padding: 5px 10px;
  margin: 3px;
  border-radius: 6px;
  color:white;
}

        @media (max-width: 992px) {
            .search-hero-section { grid-template-columns: 1fr; }
            .search-image-container { display: none; }
        }
        @media (max-width: 768px) {
            .search-form .form-row { flex-direction: column; }
            .card-body { grid-template-columns: 1fr; }
            .blood-groups-container { border-left: none; padding-left: 0; border-top: 1px solid #e2e8f0; padding-top: 1.5rem; }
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
                            <li><a href="BloodBank.aspx" class="active">Blood Bank</a></li>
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
                    <h1>Find a Blood Bank</h1>
                    <p>Search for certified blood banks in your area to check for blood availability, find a place to donate, or get other related services.</p>
                    <div class="search-form">
                        <div class="form-row">
                            <div class="form-group">
                                <label for="ddlState">State</label>
                                <asp:DropDownList ID="ddlState" runat="server" CssClass="form-control">
                                    <asp:ListItem Value="">-- Select State --</asp:ListItem>
                                    <asp:ListItem Value="Gujarat">Gujarat</asp:ListItem>
                                    <asp:ListItem Value="Gujarat">Rajasthan</asp:ListItem>
                                    <asp:ListItem Value="Gujarat">Maharashtra</asp:ListItem>
                                    <asp:ListItem Value="Gujarat">Uttar Pradresh</asp:ListItem>
                                    <asp:ListItem Value="Gujarat">Karnataka</asp:ListItem>
                                    <asp:ListItem Value="Gujarat">West Bengal</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="form-group">
                                <label for="txtCity">City</label>
                                <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" placeholder="e.g., Rajkot"></asp:TextBox>
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="ddlBloodGroup">Blood Group (Optional)</label>
                            <asp:DropDownList ID="ddlBloodGroup" runat="server" CssClass="form-control">
                                <asp:ListItem Value="">-- Any --</asp:ListItem>
                                <asp:ListItem>A+</asp:ListItem>
                                <asp:ListItem>A-</asp:ListItem>
                                <asp:ListItem>B+</asp:ListItem>
                                <asp:ListItem>B-</asp:ListItem>
                                <asp:ListItem>AB+</asp:ListItem>
                                <asp:ListItem>AB-</asp:ListItem>
                                <asp:ListItem>O+</asp:ListItem>
                                <asp:ListItem>O-</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <asp:Button ID="btnSearch" runat="server" Text="Find Blood Banks" CssClass="search-btn" OnClick="btnSearch_Click" />
                    </div>
                </div>
                <div class="search-image-container">
                     <img src="https://images.unsplash.com/photo-1581093450021-4a7360e9a6b5?q=80&w=1887&auto=format&fit=crop" alt="A medical professional working in a lab." />
                </div>
            </section>
            
            <section class="results-section">
                <h2>Blood Banks in Your Area</h2>

                <asp:Repeater ID="rptResults" runat="server">
        <ItemTemplate>
            <div class="bank-card">
                <div class="card-header">
                    <h3><%# Eval("BankName") %></h3>
                </div>
                <div class="card-body">
                    <div class="card-details">
                        <div>
                            <i class="fas fa-map-marker-alt"></i>
                            <span><%# Eval("Address") %></span>
                        </div>
                        <div>
                            <i class="fas fa-phone"></i>
                            <span><%# Eval("Phone") %></span>
                        </div>
                        <div>
                            <i class="fas fa-clock"></i>
                            <span><%# Eval("Timings") %></span>
                        </div>
                    </div>
                    <div class="blood-groups-container">
                        <h4>Available Groups</h4>
                        <div class="blood-group-tags">
                              <%# string.Join(" ", Eval("AvailableGroups").ToString().Split(',').Select(g => $"<span class='tag'>{g}</span>")) %>
                        </div>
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