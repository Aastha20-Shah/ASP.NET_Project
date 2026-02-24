<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="feedback.aspx.cs" Inherits="BloodDonation.feedback" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Feedback - Blood Bank</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"/>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet"/>
    <style>
        /* General Body Styles (Same as other pages) */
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

        /* Header and Navigation (Same as other pages) */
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
            gap: 1rem;
        }

        .header-top-bar .asp-button {
            font-weight: bold;
            padding: 0.25rem 0.75rem;
            font-size: 0.875rem;
            border-radius: 0.375rem;
            transition: all 0.3s ease-in-out;
            box-shadow: 0 1px 3px 0 rgba(0, 0, 0, 0.1), 0 1px 2px 0 rgba(0, 0, 0, 0.06);
            border: none;
            cursor: pointer;
            color: white;
            text-decoration:none;
        }

        .header-top-bar .bg-green-500 {
            background-color: #22c55e;
        }

        .header-top-bar .bg-green-500:hover {
            background-color: #16a34a;
        }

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
            flex-wrap: wrap;
            justify-content: center;
            gap: 1.5rem;
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .header-main-nav nav ul li a {
            color: #4b5563;
            font-weight: 600;
            transition: color 0.3s ease-in-out;
            padding: 0.5rem 0.75rem;
            border-radius: 0.375rem;
            text-decoration: none;
            display: flex;
            align-items: center;
        }

        .header-main-nav nav ul li a:hover {
            color: #dc2626;
        }

        .header-main-nav nav ul li.group {
            position: relative;
        }
        
        .header-main-nav nav ul li.group .fa-caret-down { margin-left: 0.25rem; }

        .header-main-nav nav ul li.group ul {
            position: absolute; display: none; background-color: white;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
            border-radius: 0.375rem; padding: 0.5rem 0; width: 10rem; z-index: 10;
            top: 100%; left: 0; margin-top: 0.25rem; flex-direction: column; gap: 0;
        }

        .header-main-nav nav ul li.group:hover ul { display: block; }
        .header-main-nav nav ul li.group ul li a { padding: 0.5rem 1rem; color: #1f2937; display: block; }
        .header-main-nav nav ul li.group ul li a:hover { background-color: #f3f4f6; }


        /* NEW: Feedback Section */
        .feedback-section {
            background-color: #ffffff;
            padding: 3rem 1.5rem;
            margin: 2rem auto;
            border-radius: 0.75rem;
            max-width: 800px; /* Centered and not too wide */
            width: 90%;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
        }

        .feedback-section h2 {
            font-size: 2.25rem;
            font-weight: bold;
            text-align: center;
            color: #1f2937;
            margin-bottom: 2.5rem;
            position: relative;
        }

        .feedback-section h2 span {
            display: block;
            width: 6rem;
            height: 0.25rem;
            background-color: #ef4444;
            margin: 1rem auto 0;
            border-radius: 9999px;
        }
        
        .form-group {
            margin-bottom: 1.75rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.75rem;
            font-weight: 600;
            color: #374151;
            font-size: 1.1rem;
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
            box-sizing: border-box;
        }
        
        .form-control:focus {
            outline: none;
            border-color: #ef4444;
            box-shadow: 0 0 0 3px rgba(239, 68, 68, 0.2);
        }

        /* Star Rating Styles */
        .rating-group {
            display: flex;
            justify-content: center;
            align-items: center;
            flex-direction: row-reverse; /* To make hover effect work from left to right */
        }
        .rating-group input {
            display: none;
        }
        .rating-group label {
            font-size: 2.5rem; /* Larger stars */
            color: #d1d5db; /* Inactive color */
            cursor: pointer;
            transition: color 0.2s;
            padding: 0 0.2rem;
            margin-bottom: 0;
        }
        .rating-group input:checked ~ label,
        .rating-group label:hover,
        .rating-group label:hover ~ label {
            color: #f59e0b; /* Gold color for active/hovered stars */
        }
        
        .btn-submit {
            background-color: #ef4444;
            color: white;
            font-weight: bold;
            padding: 0.85rem 2.5rem;
            border: none;
            border-radius: 0.375rem;
            cursor: pointer;
            transition: background-color 0.3s;
            font-size: 1.1rem;
            display: block;
            width: 100%;
            margin-top: 1rem;
        }

        .btn-submit:hover {
            background-color: #dc2626;
        }
        
        /* Footer Section */
        .footer {
            background-color: #374151;
            color: white;
            padding: 2rem 0;
            text-align: center;
            margin-top: auto;
            border-top-left-radius: 0.75rem;
            border-top-right-radius: 0.75rem;
            box-shadow: inset 0 2px 4px 0 rgba(0, 0, 0, 0.06);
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
                    <li><a href="Contact.aspx">CONTACT US</a></li>
                    <li><a href="Feedback.aspx" style="color: #ef4444;">FEEDBACK</a></li>
                </ul>
            </nav>
        </header>

        <main>
            <section class="feedback-section">
                <h2>
                    WE VALUE YOUR FEEDBACK
                    <span></span>
                </h2>
                
                <div class="form-group">
                    <label>How would you rate your overall experience?</label>
                    <div class="rating-group">
                        <asp:RadioButton ID="rating5" runat="server" GroupName="rating" Text="<i class='fas fa-star'></i>" /><label for="<%= rating5.ClientID %>"><i class="fas fa-star"></i></label>
                        <asp:RadioButton ID="rating4" runat="server" GroupName="rating" Text="<i class='fas fa-star'></i>" /><label for="<%= rating4.ClientID %>"><i class="fas fa-star"></i></label>
                        <asp:RadioButton ID="rating3" runat="server" GroupName="rating" Text="<i class='fas fa-star'></i>" /><label for="<%= rating3.ClientID %>"><i class="fas fa-star"></i></label>
                        <asp:RadioButton ID="rating2" runat="server" GroupName="rating" Text="<i class='fas fa-star'></i>" /><label for="<%= rating2.ClientID %>"><i class="fas fa-star"></i></label>
                        <asp:RadioButton ID="rating1" runat="server" GroupName="rating" Text="<i class='fas fa-star'></i>" /><label for="<%= rating1.ClientID %>"><i class="fas fa-star"></i></label>
                    </div>
                </div>

                <div class="form-group">
                    <label for="txtName">Full Name</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter your full name"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="txtEmail">Email Address</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="Enter your email address"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="ddlFeedbackType">Type of Feedback</label>
                    <asp:DropDownList ID="ddlFeedbackType" runat="server" CssClass="form-control">
                        <asp:ListItem>Suggestion</asp:ListItem>
                        <asp:ListItem>Compliment</asp:ListItem>
                        <asp:ListItem>Complaint</asp:ListItem>
                        <asp:ListItem>Other</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <label for="txtComments">Comments</label>
                    <asp:TextBox ID="txtComments" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="6" placeholder="Please provide details here..."></asp:TextBox>
                </div>
                <asp:Button ID="btnSubmit" runat="server" Text="Submit Feedback" CssClass="btn-submit" OnClick="btnSubmit_Click" />
            </section>
        </main>

        <footer class="footer">
            <p>&copy; <%= DateTime.Now.Year %> All rights reserved</p>
        </footer>
    </form>
</body>
</html>