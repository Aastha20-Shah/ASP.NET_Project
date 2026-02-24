<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="BloodDonation.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Login - Blood Bank</title>

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Lato:wght@400;700;900&display=swap" rel="stylesheet"/>

    <style>
        /* --- Global Styles & Header from home.aspx --- */
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Lato', sans-serif;
            background-color: rgb(232, 241, 244); /* Consistent background */
            color: #555;
            line-height: 1.6;
        }

        .container {
            width: 90%;
            max-width: 1100px;
            margin: 0 auto;
        }

        .header {
            background-color: #ffffff;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.04);
            border-bottom: 1px solid #f0f0f0;
            padding: 0.95rem 0;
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

        

        .login-section {
            padding: 4rem 1rem; /* Added padding to give space from the header */
        }
        
        .page-container {
            display: flex;
            width: 100%;
            max-width: 1100px;
            background-color: white;
            border-radius: 0.75rem;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
            overflow: hidden;
            margin: 0 auto; /* Center the container horizontally */
        }

        .info-panel {
            flex: 1;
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
            margin-bottom: 2.5rem;
            color: #4b5563;
        }

        .info-benefits { list-style: none; padding: 0; margin: 0; }
        .info-benefits li { display: flex; align-items: flex-start; margin-bottom: 1.5rem; }
        .info-benefits .icon {
            flex-shrink: 0; margin-right: 1rem; color: #d9534f; font-size: 1.25rem;
            width: 32px; text-align: center; margin-top: 5px;
        }
        .info-benefits h3 { font-size: 1.1rem; font-weight: 700; color: #333; margin: 0 0 0.25rem 0; }
        .info-benefits p { font-size: 0.9rem; color: #555; margin: 0; line-height: 1.5; }

        .form-panel {
            flex: 1;
            padding: 2.5rem 3rem;
            border-left: 1px solid #e5e7eb;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .form-panel h2 {
            font-size: 2rem; font-weight: 900; color: #333;
            margin-top: 0; margin-bottom: 1rem;
        }
        
        .form-panel p.subtitle {
            font-size: 1rem; color: #6b7280; margin-bottom: 2rem;
        }
        
        .role-toggle {
            display: grid; grid-template-columns: 1fr 1fr; border: 1px solid #dee2e6;
            border-radius: 0.375rem; margin-bottom: 1.5rem; overflow: hidden;
        }
        .role-selector-label { font-weight: 700; color: #333; margin-bottom: 0.5rem; font-size: 0.9rem; }
        .role-toggle button { padding: 0.75rem; font-weight: 700; font-size: 0.9rem; border: none; background-color: transparent; color: #495057; cursor: pointer; transition: all 0.3s ease; border-left: 1px solid #dee2e6; }
        .role-toggle button:first-child { border-left: none; }
        .role-toggle button.active { background-color: #d9534f; color: white; }

        .form-group { margin-bottom: 1.5rem; }
        .form-group label { display: block; font-weight: 700; color: #333; margin-bottom: 0.5rem; font-size: 0.9rem; }
        .form-group .asp-textbox {
            width: 100%; padding: 0.75rem; border: 1px solid #d1d5db; border-radius: 4px;
            font-size: 1rem; color: #374151; transition: border-color 0.3s, box-shadow 0.3s;
            box-sizing: border-box; font-family: 'Lato', sans-serif;
        }
        .form-group .asp-textbox:focus { 
            outline: none; border-color: #d9534f; 
            box-shadow: 0 0 0 3px rgba(217, 83, 79, 0.2);
        }
        
        .asp-button-submit {
            display: block; width: 100%; padding: 0.85rem 1rem; background-color: #d9534f; color: white;
            font-weight: 700; border: none; border-radius: 4px; cursor: pointer; font-size: 1rem;
            transition: background-color 0.3s, transform 0.3s; margin-top: 1rem; text-transform:uppercase;
        }
        .asp-button-submit:hover { background-color: #c9302c; transform: translateY(-2px); }
        .forgot-password-link { text-align: right; font-size: 0.9rem; margin-top: -1rem; margin-bottom: 1rem; }
        .forgot-password-link a { color: #d9534f; font-weight: 500; text-decoration: none; }
        .forgot-password-link a:hover { text-decoration: underline; }
        .register-link { text-align: center; margin-top: 1.5rem; color: #4b5563; font-size: 0.9rem; }
        .register-link a { color: #d9534f; font-weight: 700; text-decoration: none; }
        .register-link a:hover { text-decoration: underline; }
        .error-message { color: #c9302c; font-size: 0.875rem; margin-top: 0.5rem; }
        .status-message { text-align: center; margin-top: 1rem; font-weight: 500; }

        /* Responsive adjustments */
        @media (max-width: 992px) { .page-container { flex-direction: column; } }
        @media (max-width: 768px) {
             .nav-menu { display: none; } /* Basic responsive menu handling for smaller screens */
        }

    </style>
    
    <script type="text/javascript">
        function setRole(role) {
            document.getElementById('<%= hiddenRole.ClientID %>').value = role;
            document.getElementById("btnDonor").classList.remove("active");
            document.getElementById("btnReceiver").classList.remove("active");
            document.getElementById("btn" + role).classList.add("active");
            return false;
        }
        window.onload = function () {
            const currentRole = document.getElementById('<%= hiddenRole.ClientID %>').value;
            if (currentRole) { setRole(currentRole); } else { setRole('Donor'); }
        }
    </script>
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
                            <li><a href="Registration.aspx">Register</a></li>
                            <li><a class="active" href="Login.aspx">Login</a></li>
                        </ul>
                    </nav>
                </div>
            </div>
        </header>

        <main class="login-section">
            <div class="page-container">
                <div class="info-panel">
                    <h2>Welcome Back, Hero!</h2>
                    <p class="subtitle">
                        Thank you for being part of our lifesaving network in Rajkot. Your continued support helps us achieve our mission.
                    </p>
                    <ul class="info-benefits">
                        <li>
                            <div class="icon"><i class="fas fa-bell"></i></div>
                            <div>
                                <h3>Urgent Local Requests</h3>
                                <p>Log in to see real-time blood requests in Rajkot and receive alerts when your blood type is critically needed.</p>
                            </div>
                        </li>
                        <li>
                            <div class="icon"><i class="fas fa-calendar-check"></i></div>
                            <div>
                                <h3>Track Your Lifesaving Impact</h3>
                                <p>View your donation history, check your eligibility for your next donation, and manage your contact information with ease.</p>
                            </div>
                        </li>
                        <li>
                            <div class="icon"><i class="fas fa-shield-heart"></i></div>
                            <div>
                                <h3>Strengthen Our Community</h3>
                                <p>By keeping your profile active, you make our network stronger, ensuring a reliable response for patients across our city.</p>
                            </div>
                        </li>
                    </ul>
                </div>
                
                <div class="form-panel">
                    <h2>Account Login</h2>
                    <p class="subtitle">Sign in to manage your profile.</p>

                    <div class="role-selector-label">I am a...</div>
                    <div class="role-toggle">
                        <button type="button" id="btnDonor" onclick="return setRole('Donor');">Donor</button>
                        <button type="button" id="btnReceiver" onclick="return setRole('Receiver');">Receiver</button>
                    </div>
                    
                    <asp:HiddenField ID="hiddenRole" runat="server" Value="Donor" />

                    <div class="form-group">
                        <label for="<%= txtEmail.ClientID %>">Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="asp-textbox" TextMode="Email" placeholder="you@example.com"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ErrorMessage="Email is required." ControlToValidate="txtEmail" Display="Dynamic" CssClass="error-message" />
                        <asp:RegularExpressionValidator ID="revEmail" runat="server" ErrorMessage="Please enter a valid email format." ControlToValidate="txtEmail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" Display="Dynamic" CssClass="error-message" />
                    </div>

                    <div class="form-group">
                        <label for="<%= txtPassword.ClientID %>">Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="asp-textbox" TextMode="Password" placeholder="Enter your password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ErrorMessage="Password is required." ControlToValidate="txtPassword" Display="Dynamic" CssClass="error-message" />
                    </div>
                    
                    <div class="forgot-password-link">
                        <a href="ForgotPassword.aspx">Forgot Password?</a>
                    </div>

                    <asp:Button ID="btnLogin" runat="server" Text="Log In" CssClass="asp-button-submit" OnClick="btnLogin_Click" />
                    <asp:Label ID="lblStatus" runat="server" CssClass="status-message" ForeColor="Red"></asp:Label>
                    
                    <div class="register-link">
                        <span>Don't have an account? <a href="Registration.aspx">Register here</a></span>
                    </div>
                </div>
            </div>
        </main>
    </form>
</body>
</html>