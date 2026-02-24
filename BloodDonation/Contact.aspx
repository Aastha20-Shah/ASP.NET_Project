<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="BloodDonation.Contact" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Contact Us - Blood Bank</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"/>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet"/>
    <style>
        /* General Body Styles */
        body {
            font-family: 'Inter', sans-serif;
            background-color: rgb(232, 241, 244);
            margin: 0;
            padding: 0;
            line-height: 1.5;
            color: #333;
        }

        /* Container for the entire form */
        #form1 {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        /* Header Top Bar */
        .header-top-bar {
            background-color: #374151;
            padding: 0.5rem 1.5rem;
            display: flex;
            justify-content: flex-end;
            align-items: center;
            border-bottom: 1px solid #d1d5db;
        }

        .header-top-bar > div {
            display: flex;
            flex-direction: column;
            gap: 0.5rem; /* Equivalent to space-y-2 */
        }

        @media (min-width: 640px) { /* Equivalent to sm breakpoint */
            .header-top-bar > div {
                flex-direction: row;
                gap: 1rem; /* Equivalent to sm:space-x-4 */
            }
        }

        .header-top-bar .asp-button {
            font-weight: bold;
            padding: 0.25rem 0.75rem; /* py-1 px-3 */
            font-size: 0.875rem; /* text-sm */
            border-radius: 0.375rem; /* rounded-md */
            transition: all 0.3s ease-in-out;
            box-shadow: 0 1px 3px 0 rgba(0, 0, 0, 0.1), 0 1px 2px 0 rgba(0, 0, 0, 0.06); /* shadow-md */
            border: none;
            cursor: pointer;
            color: white;
            text-decoration:none;
        }

        .header-top-bar .bg-green-500 {
            background-color: #22c55e;
        }

        .header-top-bar .bg-green-500:hover {
            background-color: #16a34a; /* hover:bg-green-600 */
        }

        /* Main Header */
        .header-main-nav {
            background-color: white;
            padding: 1rem 1.5rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            border-bottom-left-radius: 0.75rem;
            border-bottom-right-radius: 0.75rem;
            flex-wrap: wrap;
        }

        .header-main-nav .logo-section {
            display: flex;
            align-items: center;
            margin-bottom: 1rem; /* Added for mobile spacing */
        }

        @media (min-width: 768px) { /* md breakpoint */
            .header-main-nav .logo-section {
                margin-bottom: 0;
            }
        }

        .header-main-nav .logo-section img {
            margin-right: -1rem;
        }

        .header-main-nav nav {
            flex-grow: 1;
            display: flex;
            justify-content: flex-end;
        }

        .header-main-nav nav ul {
            display: flex;
            flex-direction: column; /* flex-col */
            flex-wrap: wrap;
            justify-content: center;
            gap: 1rem;
            list-style: none; /* Remove bullet points */
            padding: 0;
            margin: 0;
        }

        @media (min-width: 768px) { /* md breakpoint */
            .header-main-nav nav ul {
                flex-direction: row; /* md:flex-row */
                justify-content: flex-end;
                gap: 1.5rem;
            }
        }

        .header-main-nav nav ul li a {
            color: #4b5563; /* text-gray-700 */
            font-weight: 600; /* font-semibold */
            transition: all 0.3s ease-in-out;
            padding: 0.5rem 0.75rem; /* py-2 px-3 */
            border-radius: 0.375rem; /* rounded-md */
            text-decoration: none;
            display: flex; /* For search icon alignment */
            align-items: center;
        }

        .header-main-nav nav ul li a:hover {
            color: #dc2626; /* hover:text-red-600 */
        }

        /* Dropdown specific styles */
        .header-main-nav nav ul li.group {
            position: relative;
        }

        .header-main-nav nav ul li.group .fa-caret-down {
            margin-left: 0.25rem; /* ml-1 */
        }

        .header-main-nav nav ul li.group ul {
            position: absolute;
            display: none; /* hidden */
            background-color: white;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05); /* shadow-lg */
            border-radius: 0.375rem; /* rounded-md */
            padding: 0.5rem 0; /* py-2 */
            width: 10rem; /* w-40 */
            z-index: 10;
            top: 100%;
            left: 0;
            margin-top: 0.25rem;
            flex-direction: column; /* Ensure dropdown items stack vertically */
            gap: 0; /* Remove gap for dropdown items */
        }

        .header-main-nav nav ul li.group:hover ul {
            display: block; /* group-hover:block */
        }

        .header-main-nav nav ul li.group ul li a {
            padding: 0.5rem 1rem; /* px-4 py-2 */
            color: #1f2937; /* text-gray-800 */
            transition: all 0.2s ease;
            display: block; /* Make links block level for full clickable area */
        }

        .header-main-nav nav ul li.group ul li a:hover {
            background-color: #f3f4f6; /* hover:bg-gray-100 */
        }

        /* NEW: Contact Section */
        .contact-section {
            background-color: #f3f4f6;
            padding: 4rem 1.5rem;
            margin: 2rem auto;
            border-radius: 0.75rem;
            max-width: 1200px;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
        }

        .contact-section h2 {
            font-size: 2.25rem;
            font-weight: bold;
            text-align: center;
            color: #1f2937;
            margin-bottom: 3rem;
            position: relative;
        }

        .contact-section h2 span {
            display: block;
            width: 6rem;
            height: 0.25rem;
            background-color: #ef4444;
            margin: 1rem auto 0;
            border-radius: 9999px;
        }
        
        .contact-container {
            display: flex;
            flex-direction: column;
            gap: 3rem;
        }

        @media (min-width: 1024px) { /* lg breakpoint */
            .contact-container {
                flex-direction: row;
            }
        }
        
        .contact-form-container, .contact-info-container {
            background-color: white;
            padding: 2.5rem;
            border-radius: 0.75rem;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
        }

        @media (min-width: 1024px) { /* lg breakpoint */
            .contact-form-container {
                flex: 2; /* Takes 2/3 width */
            }
            .contact-info-container {
                flex: 1; /* Takes 1/3 width */
            }
        }
        
        .contact-form-container h3, .contact-info-container h3 {
            font-size: 1.75rem;
            font-weight: bold;
            color: #1f2937;
            margin-top: 0;
            margin-bottom: 1.5rem;
            border-bottom: 2px solid #ef4444;
            padding-bottom: 0.5rem;
            display: inline-block;
        }
        
        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 600;
            color: #374151;
        }

        .form-control {
            width: 100%;
            padding: 0.75rem 1rem;
            border: 1px solid #d1d5db;
            border-radius: 0.375rem;
            font-family: 'Inter', sans-serif;
            font-size: 1rem;
            color: #374151;
            transition: border-color 0.2s, box-shadow 0.2s;
            box-sizing: border-box; /* Important for padding and width calculation */
        }
        
        .form-control:focus {
            outline: none;
            border-color: #ef4444;
            box-shadow: 0 0 0 3px rgba(239, 68, 68, 0.2);
        }

        .btn-submit {
            background-color: #ef4444;
            color: white;
            font-weight: bold;
            padding: 0.75rem 2rem;
            border: none;
            border-radius: 0.375rem;
            cursor: pointer;
            transition: background-color 0.3s;
            font-size: 1rem;
        }

        .btn-submit:hover {
            background-color: #dc2626;
        }
        
        .contact-info-item {
            display: flex;
            align-items: center;
            margin-bottom: 1.5rem;
            font-size: 1.125rem; /* text-lg */
            color: #4b5563;
        }

        .contact-info-item i {
            font-size: 1.5rem;
            color: #ef4444;
            width: 40px; /* Fixed width for icon alignment */
            text-align: center;
            margin-right: 1rem;
        }
        
        /* Footer Section */
        .footer {
            background-color: #374151;
            color: white;
            padding: 2rem 0;
            text-align: center;
            margin-top: auto; /* Push footer to the bottom */
            border-top-left-radius: 0.75rem; /* rounded-t-xl */
            border-top-right-radius: 0.75rem; /* rounded-t-xl */
            box-shadow: inset 0 2px 4px 0 rgba(0, 0, 0, 0.06); /* shadow-inner */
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
                    <li><a href="AboutUs.aspx">ABOUT</a></li>
                   <li id="liDonateBlood" runat="server" visible="false"><a href="DonateBlood.aspx">DONATE BLOOD</a></li>
                    <li id="liDonorSearch" runat="server" visible="false"><a href="DonorSearch.aspx">FIND DONOR</a></li>
                    <li class="relative group">
                        <a href="#">
                            SEARCH <i class="fas fa-caret-down"></i>
                        </a>
                        <ul>
                            <li><a href="BloodCamp.aspx" >Blood Camp</a></li>
                            <li><a href="BloodBank.aspx" >Blood Bank</a></li>
                        </ul>
                    </li>
                    <li><a href="ContactUs.aspx" style="color: #ef4444;">CONTACT US</a></li>
                    <li><a href="feedback.aspx">FEEDBACK</a></li>
                </ul>
            </nav>
        </header>

        <main>
            <section class="contact-section">
                <h2>
                    GET IN TOUCH
                    <span></span>
                </h2>
                <div class="contact-container">
                    <div class="contact-form-container">
                        <h3>Send us a Message</h3>
                        <div class="form-group">
                            <label for="txtName">Name</label>
                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter your full name"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="txtEmail">Email</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="Enter your email address"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="txtSubject">Subject</label>
                            <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" placeholder="What is the subject of your message?"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label for="txtMessage">Message</label>
                            <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="6" placeholder="Please write your message here..."></asp:TextBox>
                        </div>
                        <asp:Button ID="btnSubmit" runat="server" Text="Send Message" CssClass="btn-submit" OnClick="btnSubmit_Click" />
                    </div>

                    
                    <div class="contact-info-container">
                        <h3>Contact Information</h3>
                        <div class="contact-info-item">
                            <i class="fas fa-map-marker-alt"></i>
                            <div>
                                <strong>Address</strong><br/>
                                LifeBlood Center, 123 Health Ave,<br />Rajkot, Gujarat, 360001
                            </div>
                        </div>
                        <div class="contact-info-item">
                            <i class="fas fa-phone"></i>
                             <div>
                                <strong>Phone</strong><br/>
                                +91 98765 43210
                            </div>
                        </div>
                        <div class="contact-info-item">
                            <i class="fas fa-envelope"></i>
                             <div>
                                <strong>Email</strong><br/>
                                contact@lifeblood.org
                            </div>
                        </div>
                        <div class="contact-info-item">
                            <i class="fas fa-clock"></i>
                            <div>
                                <strong>Hours of Operation</strong><br/>
                                Mon - Fri: 9:00 AM - 6:00 PM
                            </div>
                        </div>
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
