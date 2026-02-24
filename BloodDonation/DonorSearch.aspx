<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DonorSearch.aspx.cs" Inherits="BloodDonation.DonorSearch" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
 <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Find a Donor - Blood Bank</title>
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
            background-color: #374151; padding: 0.5rem 1.5rem; display: flex;
            justify-content: flex-end; align-items: center; border-bottom: 1px solid #d1d5db;
        }
        .header-top-bar .asp-button {
            font-weight: bold; padding: 0.25rem 0.75rem; font-size: 0.875rem; border-radius: 0.375rem;
            transition: all 0.3s ease-in-out; box-shadow: 0 1px 3px 0 rgba(0,0,0,0.1), 0 1px 2px 0 rgba(0,0,0,0.06);
            border: none; cursor: pointer; color: white; text-decoration: none;
        }
        .header-top-bar .bg-green-500 { background-color: #22c55e; }
        .header-top-bar .bg-green-500:hover { background-color: #16a34a; }
        .header-main-nav {
            background-color: white; padding: 1rem 1.5rem; display: flex; justify-content: space-between;
            align-items: center; box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1), 0 2px 4px -1px rgba(0,0,0,0.06);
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
        .header-main-nav nav ul li a.active, .header-main-nav nav ul li a:hover { color: #dc2626; }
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

        /* NEW STYLES for Find Donor page */
        .main-container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 1.5rem;
        }
        .request-section {
            background-color: #f3f4f6;
            padding: 2rem;
            border-radius: 0.75rem;
            box-shadow: 0 20px 25px -5px rgba(0,0,0,0.1), 0 10px 10px -5px rgba(0,0,0,0.04);
        }
        @media (min-width: 768px) {
            .request-section { padding: 3rem; }
        }
        .request-layout {
            display: grid;
            grid-template-columns: 1fr;
            gap: 2rem;
        }
        @media (min-width: 1024px) {
             .request-layout {
                grid-template-columns: 2fr 1fr;
                gap: 3rem;
            }
        }
        
        .form-container {
            background-color: #fff;
            padding: 2rem;
            border-radius: 0.75rem;
            box-shadow: 0 10px 15px -3px rgba(0,0,0,0.1);
        }
        .form-container h2 {
            font-size: 2rem;
            font-weight: bold;
            color: #1f2937;
            margin-top: 0;
            margin-bottom: 0.5rem;
            border-bottom: 3px solid #ef4444;
            padding-bottom: 0.5rem;
            display: inline-block;
        }
        .form-container p {
            margin-bottom: 2rem;
            color: #4b5563;
        }
        .form-group {
            margin-bottom: 1.5rem;
        }
        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 600;
        }
        .form-control {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #d1d5db;
            border-radius: 0.375rem;
            font-size: 1rem;
            font-family: 'Inter', sans-serif;
            box-sizing: border-box;
        }
        .submit-btn {
            width: 100%;
            padding: 0.85rem;
            font-size: 1.1rem;
            font-weight: bold;
            color: white;
            background-color: #ef4444;
            border: none;
            border-radius: 0.375rem;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
        .submit-btn:hover { background-color: #dc2626; }
        
        .info-sidebar .info-card {
            background-color: #fff;
            padding: 2rem;
            border-radius: 0.75rem;
            box-shadow: 0 10px 15px -3px rgba(0,0,0,0.1);
        }
        .info-sidebar img {
            width: 100%;
            height: auto;
            border-radius: 0.5rem;
            margin-bottom: 1.5rem;
        }
        .info-sidebar h3 {
            font-size: 1.5rem;
            color: #1f2937;
            margin-top: 0;
            margin-bottom: 1rem;
        }
        .info-sidebar ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        .info-sidebar li {
            display: flex;
            align-items: flex-start;
            gap: 1rem;
            margin-bottom: 1rem;
        }
        .info-sidebar .icon {
            color: #ef4444;
            font-size: 1.25rem;
            margin-top: 4px;
        }

        /* Footer */
        .footer {
            background-color: #374151;
            color: white;
            padding: 2rem 0;
            text-align: center;
            margin-top: auto;
            border-top-left-radius: 0.75rem;
            border-top-right-radius: 0.75rem;
        }
        .table {}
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
                    <li><a href="FindDonor.aspx" class="active">FIND DONOR</a></li>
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

        <main class="main-container">
            <section class="request-section">
                <div class="request-layout">
                    <div class="form-container">
                        <h2>Urgent Blood Request</h2>
                        <p>To find a donor, please submit the patient's details below. Our system will confidentially match your request with our network of voluntary donors.</p>
                        
                        <div class="form-group">
                            <label for="txtPatientName">Patient Full Name</label>
                            <asp:TextBox ID="txtPatientName" runat="server" CssClass="form-control" placeholder="Enter patient's full name"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label for="ddlBloodGroup">Required Blood Group</label>
                            <asp:DropDownList ID="ddlBloodGroup" runat="server" CssClass="form-control">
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

                        <div class="form-group">
                            <label for="txtCity">City & State</label>
                            <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" placeholder="e.g. Rajkot, Gujarat"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label for="txtContactNumber">Your Contact Number</label>
                            <asp:TextBox ID="txtContactNumber" runat="server" CssClass="form-control" placeholder="Enter a valid contact number"></asp:TextBox>
                        </div>

                         <div class="form-group">
                            <asp:Button ID="btnSubmitRequest" runat="server" Text="Find a Donor Now" CssClass="submit-btn" OnClick="btnSubmitRequest_Click" />
                        </div>
                        <asp:GridView ID="gvDonors" runat="server" AutoGenerateColumns="false" CssClass="table"
        OnRowCommand="gvDonors_RowCommand" Height="16px" Width="509px">
        <Columns>
            <asp:BoundField DataField="FullName" HeaderText="Name" />
            <asp:BoundField DataField="BloodGroup" HeaderText="Blood Group" />
            <asp:BoundField DataField="CityState" HeaderText="City" />
            <asp:BoundField DataField="ContactNumber" HeaderText="Contact" />
            <asp:TemplateField>
                <ItemTemplate>
                    <asp:Button ID="btnMarkDonated" runat="server" Text="Mark as Donated" 
                        CommandName="Donate" CommandArgument='<%# Eval("DonorID") %>' CssClass="submit-btn"/>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
                    </div>

                    <aside class="info-sidebar">
                        <div class="info-card">
                            <img src="https://plus.unsplash.com/premium_photo-1661962834814-2086d028cda1?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjF8fGZpbmQlMjBkb25vcnxlbnwwfHwwfHx8MA%3D%3D" alt="A doctor talking kindly to a patient."/>
                            <h3>Our Process</h3>
                            <ul>
                                <li>
                                    <i class="fas fa-1 icon"></i>
                                    <div><strong>Submit Your Request</strong><br />Provide accurate patient details through this secure form.</div>
                                </li>
                                <li>
                                    <i class="fas fa-2 icon"></i>
                                    <div><strong>System Matching</strong><br />Our system instantly searches our private donor database for a match.</div>
                                </li>
                                <li>
                                    <i class="fas fa-3 icon"></i>
                                    <div><strong>Confidential Contact</strong><br />We contact the matched donor on your behalf to arrange the donation.</div>
                                </li>
                            </ul>
                        </div>
                    </aside>
                </div>
            </section>
        </main>

        <footer class="footer">
            <p>&copy; <%= DateTime.Now.Year %> All rights reserved</p>
        </footer>
    </form>
</body>
</html>
