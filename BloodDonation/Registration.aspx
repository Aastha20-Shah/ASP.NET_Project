<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="BloodDonation.Registration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Become a Donor - Blood Bank Registration</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Lato:wght@400;700;900&display=swap" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet" />

    <style>
        /* --- NEW HEADER STYLES --- */
        .header {
            background-color: #ffffff;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
            border-bottom: 1px solid #f0f0f0;
            padding: 0.95rem 0;
            position: fixed;
            width: 100%;
            top: 0;
            left: 0;
            z-index: 1000;
        }

        .header .container {
            width: 90%;
            max-width: 1100px;
            margin: 0 auto;
        }

        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .navbar-brand {
            display: flex;
            align-items: center;
            gap: 0.25rem;
            text-decoration: none;
        }

        .navbar-brand img.logo1 {
            height: 70px;
            margin-left: -30px;
        }
        .navbar-brand img.logo2 {
            height: 50px;
            margin-left: -15px;
            margin-bottom: 5px;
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
            border-bottom: 3px solid transparent;
        }
        .nav-menu a:hover, .nav-menu a.active {
            color: #d9534f;
            border-bottom-color: #d9534f;
        }

        /* --- REGISTRATION FORM STYLES (UNCHANGED) --- */
        body {
            font-family: 'Lato', sans-serif;
            background-color: rgb(232, 241, 244);
            margin: 0;
            padding-top: 2rem;
            padding-bottom: 2rem;
            color: #374151;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            box-sizing: border-box;
        }

        .main-content {
            padding-top: 100px; /* Adjust padding to prevent content from hiding under the fixed header */
        }
        
        .page-container {
            display: flex;
            width: 100%;
            max-width: 1200px;
            background-color: white;
            border-radius: 0.75rem;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
            overflow: hidden;
            margin: 0 auto;
        }

        .info-panel {
            flex: 2;
            padding: 2.5rem;
            background-color: #f9fafb;
        }
        
        .info-panel h2 {
            font-size: 1.75rem;
            font-weight: 700;
            color: #1f2937;
            margin-top: 0;
            margin-bottom: 1rem;
        }

        .info-panel p.subtitle {
            font-size: 1rem;
            line-height: 1.6;
            margin-bottom: 2rem;
            color: #4b5563;
        }

        .info-benefits {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .info-benefits li {
            display: flex;
            align-items: flex-start;
            margin-bottom: 1.5rem;
        }
        
        .info-benefits .icon {
            flex-shrink: 0;
            margin-right: 1rem;
            color: #ef4444;
            font-size: 1.5rem;
            width: 32px;
            height: 32px;
            display: grid;
            place-items: center;
            margin-top: 5px;
        }
        
        .info-benefits h3 {
            font-size: 1.1rem;
            font-weight: 600;
            color: #1f2937;
            margin: 0 0 0.25rem 0;
        }

        .info-benefits p {
            font-size: 0.9rem;
            color: #4b5563;
            margin: 0;
            line-height: 1.5;
        }

        .form-panel {
            flex: 3;
            padding: 2.5rem;
            border-left: 1px solid #e5e7eb;
        }

        .form-panel h2 {
            font-size: 2rem;
            font-weight: 700;
            text-align: left;
            color: #1f2937;
            margin-top: 0;
            margin-bottom: 2rem;
        }
        
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1.25rem;
        }

        .form-group {
            margin-bottom: 0;
        }
        
        .form-group.full-width {
            grid-column: span 2;
        }

        .form-group label {
            display: block;
            font-weight: 600;
            color: #374151;
            margin-bottom: 0.5rem;
            font-size: 0.9rem;
        }

        .form-group .asp-textbox,
        .form-group .asp-dropdown {
            width: 100%;
            padding: 0.75rem 1rem;
            border: 1px solid #d1d5db;
            border-radius: 0.375rem;
            font-size: 1rem;
            color: #374151;
            transition: border-color 0.3s, box-shadow 0.3s;
            box-sizing: border-box;
            font-family: 'Lato', sans-serif;
        }

        .form-group .asp-textbox:focus,
        .form-group .asp-dropdown:focus {
            outline: none;
            border-color: #3b82f6;
            box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.25);
        }
        
        .radio-group-container { display: flex; gap: 1rem; align-items: center; height: 48px; }
        .asp-radio-button { display: flex; align-items: center; }
        .asp-radio-button label { margin: 0 0 0 0.5rem; font-weight: 500; }
        .asp-radio-button input { width: 1.2em; height: 1.2em; }

        .asp-button-submit {
            display: block;
            width: 100%;
            padding: 0.85rem 1rem;
            background-color: #c9302c;
            color: white;
            font-weight: 600;
            border: none;
            border-radius: 0.375rem;
            cursor: pointer;
            font-size: 1rem;
            transition: background-color 0.3s, box-shadow 0.3s;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
        }

        .asp-button-submit:hover {
            background-color: #dc2626;
            box-shadow: 0 6px 10px -1px rgba(0, 0, 0, 0.15);
        }
        
        .login-link { text-align: center; margin-top: 1.5rem; color: #4b5563; font-size: 0.9rem; }
        .login-link a { color: #ef4444; font-weight: 600; text-decoration: none; }
        .login-link a:hover { text-decoration: underline; }

        /* Responsive adjustments */
        @media (max-width: 992px) {
            .page-container { flex-direction: column; }
            .form-panel {
                border-left: none;
                border-top: 1px solid #e5e7eb;
            }
            body { padding: 0; }
        }
        
        @media (max-width: 768px) {
            .info-panel, .form-panel { padding: 1.5rem; }
            .form-grid { grid-template-columns: 1fr; }
            .form-group.full-width { grid-column: span 1; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <header class="header">
            <div class="container">
                <div class="navbar">
                    <a class="navbar-brand" href="home.aspx">
                        <img src="logo1.png" alt="Blood Bank Logo" class="logo1" onerror="this.onerror=null;"/>
                        <img src="logo2.png" alt="Blood Bank Name" class="logo2" onerror="this.onerror=null;"/>
                    </a>
                    <nav class="nav-menu">
                        <ul>
                            <li><a href="home.aspx">Home</a></li>
                            <li><a class="active" href="Registration.aspx">Register</a></li>
                            <li><a href="Login.aspx">Login</a></li>
                        </ul>
                    </nav>
                </div>
            </div>
        </header>

        <main class="main-content">
            <div class="page-container">
                <div class="info-panel">
                    <h2>A Lifeline for Donors & Patients</h2>
                    <p class="subtitle">Whether you wish to give the gift of life or are in urgent need of it, our platform connects you. Register to join our lifesaving network in Rajkot.</p>
                    <ul class="info-benefits">
                        <li>
                            <div class="icon"><i class="fas fa-magnifying-glass-location"></i></div>
                            <div>
                                <h3>Find Blood, Fast</h3>
                                <p>Quickly search for verified donors by blood group and location across Rajkot when every second counts.</p>
                            </div>
                        </li>
                        <li>
                            <div class="icon"><i class="fas fa-hand-holding-heart"></i></div>
                            <div>
                                <h3>Give the Gift of Life</h3>
                                <p>Your single, safe donation can save up to three lives and make an immense impact in our community.</p>
                            </div>
                        </li>
                        <li>
                            <div class="icon"><i class="fas fa-users-rays"></i></div>
                            <div>
                                <h3>A Trusted Community</h3>
                                <p>Join a secure and reliable network dedicated to efficiently connecting donors with patients in need.</p>
                                <img src="https://plus.unsplash.com/premium_photo-1723187718985-365f798692f0?q=80&w=1169&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D" height="350px" width="450px" style="margin-top:40px" />
                            </div>
                        </li>
                    </ul>
                </div>
                
                <div class="form-panel">
                    <h2>Create Your Account</h2>
                    <div class="form-grid">
                        <div class="form-group full-width">
                            <label for="<%= txtFullName.ClientID %>">Full Name</label>
                            <asp:TextBox ID="txtFullName"  runat="server" CssClass="asp-textbox" Placeholder="Enter your full name"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label>Gender</label>
                            <div class="radio-group-container">
                                <span class="asp-radio-button"><asp:RadioButton ID="rbMale" runat="server" GroupName="Gender" /><label for="<%= rbMale.ClientID %>">Male</label></span>
                                <span class="asp-radio-button"><asp:RadioButton ID="rbFemale" runat="server" GroupName="Gender" /><label for="<%= rbFemale.ClientID %>">Female</label></span>
                                <span class="asp-radio-button"><asp:RadioButton ID="rbOther" runat="server" GroupName="Gender" /><label for="<%= rbOther.ClientID %>">Other</label></span>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="<%= ddlBloodGroup.ClientID %>">Blood Group</label>
                            <asp:DropDownList ID="ddlBloodGroup" runat="server" CssClass="asp-dropdown">
                                <asp:ListItem Text="-- Select --" Value=""></asp:ListItem>
                                <asp:ListItem Text="A+" Value="A+"></asp:ListItem>
                                <asp:ListItem Text="A-" Value="A-"></asp:ListItem>
                                <asp:ListItem Text="B+" Value="B+"></asp:ListItem>
                                <asp:ListItem Text="B-" Value="B-"></asp:ListItem>
                                <asp:ListItem Text="AB+" Value="AB+"></asp:ListItem>
                                <asp:ListItem Text="AB-" Value="AB-"></asp:ListItem>
                                <asp:ListItem Text="O+" Value="O+"></asp:ListItem>
                                <asp:ListItem Text="O-" Value="O-"></asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="form-group">
                            <label for="<%= txtAge.ClientID %>">Age</label>
                            <asp:TextBox ID="txtAge" runat="server" CssClass="asp-textbox" TextMode="Number" Placeholder="e.g., 25"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label for="<%= txtWeight.ClientID %>">Weight (kg)</label>
                            <asp:TextBox ID="txtWeight" runat="server" CssClass="asp-textbox" TextMode="Number" Placeholder="e.g., 65"></asp:TextBox>
                        </div>

                        <div class="form-group full-width">
                            <label for="<%= txtEmail.ClientID %>">Email Address</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="asp-textbox" TextMode="Email" Placeholder="you@example.com"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label for="<%= txtPassword.ClientID %>">Password</label>
                            <asp:TextBox ID="txtPassword" runat="server" CssClass="asp-textbox" TextMode="Password" Placeholder="Create a strong password"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label for="<%= txtConfirmPassword.ClientID %>">Confirm Password</label>
                            <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="asp-textbox" TextMode="Password" Placeholder="Confirm your password"></asp:TextBox>
                        </div>
                        
                        <div class="form-group full-width">
                            <label for="<%= txtContactNumber.ClientID %>">Contact Number</label>
                            <asp:TextBox ID="txtContactNumber" runat="server" CssClass="asp-textbox" TextMode="Phone" Placeholder="Enter your contact number"></asp:TextBox>
                        </div>

                        <div class="form-group full-width">
                            <label for="<%= txtAddress.ClientID %>">Address</label>
                            <asp:TextBox ID="txtAddress" runat="server" CssClass="asp-textbox" TextMode="MultiLine" Rows="4" Placeholder="Enter your full address"></asp:TextBox>
                        </div>
                        
                        <div class="form-group full-width">
                            <asp:Button ID="btnRegister" runat="server" Text="Register Now" CssClass="asp-button-submit" OnClick="btnRegister_Click" />
                            <asp:Label ID="lblStatus" runat="server" CssClass="status-message"></asp:Label>
                        </div>
                        
                        <div class="form-group full-width login-link">
                            <span>Already have an account? <a href="Login.aspx">Login here</a></span>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </form>
</body>
</html>