<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="BloodDonation.index" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Blood Bank</title>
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

        /* Hero Slider Section */
        .hero-slider-container {
            position: relative;
            width: 100%;
            max-width: 1200px;
            height: 500px;
            margin: 2rem auto;
            overflow: hidden;
            border-radius: 0.75rem;
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
        }

        .slider-slide {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-size: cover;
            background-position: center;
            display: none;
            opacity: 0;
            transition: opacity 0.5s ease-in-out;
            justify-content: center; /* Center content horizontally */
            align-items: center; /* Center content vertically */
            color: white;
            text-align: center;
            font-size: 3rem;
            font-weight: bold;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.7);
        }

        .slider-slide.active {
            display: flex;
            opacity: 1;
        }

        .slider-slide h2 {
            font-size: 3rem; /* text-5xl */
            font-weight: 800; /* font-extrabold */
            text-shadow: 0 4px 6px rgba(0, 0, 0, 0.25); /* drop-shadow-lg */
        }

        @media (min-width: 768px) { /* md breakpoint */
            .slider-slide h2 {
                font-size: 4.5rem; /* md:text-7xl */
            }
        }

        .slider-dots-container {
            position: absolute;
            bottom: 1rem;
            left: 50%;
            transform: translateX(-50%);
            z-index: 10;
            display: flex;
            gap: 0.5rem;
        }

        .slider-dot {
            height: 12px;
            width: 12px;
            margin: 0 2px;
            background-color: rgba(255, 255, 255, 0.5);
            border-radius: 50%;
            display: inline-block;
            transition: background-color 0.3s ease;
            cursor: pointer;
        }

        .slider-dot.active {
            background-color: white;
        }

        /* The Need for Blood Section */
        .need-for-blood-section {
            background-color: #f3f4f6; /* bg-gray-100 */
            padding: 4rem 1.5rem; /* py-16 px-6 */
            margin: 2rem auto; /* my-8 mx-auto */
            border-radius: 0.75rem; /* rounded-xl */
            max-width: 1200px; /* max-w-7xl */
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04); /* shadow-2xl */
        }

        .need-for-blood-section > div {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 2rem; /* space-y-8 */
        }

        @media (min-width: 768px) { /* md breakpoint */
            .need-for-blood-section > div {
                flex-direction: row; /* md:flex-row */
                gap: 3rem; /* md:space-x-12 */
            }
        }

        .need-for-blood-section .image-container {
            width: 100%; /* md:w-1/2 */
        }

        @media (min-width: 768px) { /* md breakpoint */
            .need-for-blood-section .image-container {
                width: 50%; /* md:w-1/2 */
            }
        }

        .need-for-blood-section img {
            border-radius: 0.75rem; /* rounded-xl */
            box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06); /* shadow-lg */
            width: 100%;
            height: auto;
            object-fit: cover;
        }

        .need-for-blood-section .text-content {
            width: 100%; /* md:w-1/2 */
            background-color: white;
            padding: 2rem; /* p-8 */
            border-radius: 0.75rem; /* rounded-xl */
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05); /* shadow-xl */
        }

        @media (min-width: 768px) { /* md breakpoint */
            .need-for-blood-section .text-content {
                width: 50%; /* md:w-1/2 */
            }
        }

        .need-for-blood-section h3 {
            font-size: 2.25rem; /* text-4xl */
            font-weight: bold;
            color: #1f2937; /* text-gray-800 */
            margin-bottom: 1rem;
            border-bottom: 2px solid #ef4444; /* border-b-2 border-red-500 */
            padding-bottom: 0.5rem; /* pb-2 */
            display: inline-block;
        }

        .need-for-blood-section p {
            font-size: 1.125rem; /* text-lg */
            color: #4b5563; /* text-gray-700 */
            line-height: 1.625; /* leading-relaxed */
            margin-top: 1rem;
        }


        /* Benefits of Blood Donations Section */
        .benefits-section {
            padding: 4rem 1.5rem; /* py-16 px-6 */
            margin: 2rem auto; /* my-8 mx-auto */
            border-radius: 0.75rem; /* rounded-xl */
            max-width: 1200px; /* max-w-7xl */
        }

        .benefits-section h2 {
            font-size: 2.25rem; /* text-4xl */
            font-weight: bold;
            text-align: center;
            color: #1f2937; /* text-gray-800 */
            margin-bottom: 3rem; /* mb-12 */
            position: relative;
        }

        .benefits-section h2 span {
            display: block;
            width: 6rem; /* w-24 */
            height: 0.25rem; /* h-1 */
            background-color: #ef4444; /* bg-red-500 */
            margin: 1rem auto 0; /* mx-auto mt-4 */
            border-radius: 9999px; /* rounded-full */
        }

        .benefits-section .grid-container {
            display: grid;
            grid-template-columns: 1fr; /* grid-cols-1 */
            gap: 2rem; /* gap-8 */
        }

        @media (min-width: 768px) { /* md breakpoint */
            .benefits-section .grid-container {
                grid-template-columns: repeat(2, 1fr); /* md:grid-cols-2 */
            }
        }

        @media (min-width: 1024px) { /* lg breakpoint */
            .benefits-section .grid-container {
                grid-template-columns: repeat(3, 1fr); /* lg:grid-cols-3 */
            }
        }

        .benefit-card {
            background-color: white;
            border-radius: 0.75rem;
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.15);
            padding: 1.5rem;
            text-align: center;
            transition: transform 0.3s ease-in-out, box-shadow 0.3s ease-in-out;
        }

        .benefit-card:hover {
            transform: translateY(-8px) scale(1.02);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
        }

        .benefit-icon {
            font-size: 3.5rem;
            color: #ef4444;
            margin-bottom: 1rem;
        }

        .benefit-card h4 {
            font-size: 1.25rem; /* text-xl */
            font-weight: 600; /* font-semibold */
            color: #1f2937; /* text-gray-800 */
            margin-bottom: 0.5rem;
        }

        .benefit-card p {
            color: #4b5563; /* text-gray-600 */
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
               <asp:HyperLink NavigateUrl="~/logout.aspx" runat="server" Text="LOGOUT" CssClass="asp-button bg-green-500" />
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
                    <li><a href="feedback.aspx">FEEDBACK</a></li>
                </ul>
            </nav>
        </header>

        <section class="hero-slider-container">
            <div class="slider-slide active" style="background-image: url('blood enhance2.jpg');">
                </div>
            <div class="slider-slide" style="background-image: url('https://images.unsplash.com/photo-1623852516990-b92586f7dd5c?q=80&w=1175&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D');">
                <h2>Be a Hero, Donate Today!</h2>
            </div>
            <div class="slider-slide" style="background-image: url('https://images.unsplash.com/photo-1578496479914-7ef3b0193be3?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Njh8fGJsb29kJTIwdGVzdHxlbnwwfHwwfHx8MA%3D%3D');">
                <h2>Be a Life Saver for Someone!</h2>
            </div>

            <div class="slider-dots-container">
                <span class="slider-dot active" onclick="currentSlide(1)"></span>
                <span class="slider-dot" onclick="currentSlide(2)"></span>
                <span class="slider-dot" onclick="currentSlide(3)"></span>
            </div>
        </section>

        <section class="need-for-blood-section">
            <div>
                <div class="image-container">
                    <img src="https://plus.unsplash.com/premium_photo-1658506671316-0b293df7c72b?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D" alt="Doctor"/>
                </div>
                <div class="text-content">
                    <h3>The need for blood</h3>
                    <p>
                        We need to make sure that we have enough supplies of all blood groups and blood types to treat all types of conditions. By giving blood, every donor helps us meet the challenge of providing life-saving products whenever and wherever they are needed.
                    </p>
                 
                </div>
            </div>
        </section>

        <section class="benefits-section">
            <h2>
                BENEFITS OF BLOOD DONATION
                <span></span>
            </h2>
            <div class="grid-container">
                <div class="benefit-card">
                    <i class="fas fa-heart benefit-icon"></i>
                    <h4>Prevents Hemochromatosis</h4>
                    <p>
                        Health benefits of blood donation include reduced risk of hemochromatosis. Regular blood donation may help in reducing iron overload.
                    </p>
                </div>
                <div class="benefit-card">
                    <i class="fas fa-shield-alt benefit-icon"></i>
                    <h4>Anti-Cancer Benefits</h4>
                    <p>
                        Blood donation is beneficial in lowering the risk of cancer. A reduction in the iron level in the body is linked with low cancer risk.
                    </p>
                </div>
                <div class="benefit-card">
                    <i class="fas fa-hand-holding-heart benefit-icon"></i>
                    <h4>Maintains Healthy Heart & Liver</h4>
                    <p>
                        Blood donation is beneficial in reducing the risk of heart and liver ailments caused by the iron overload in the body. To maintain the iron levels and reduces the risk of various health ailments.
                    </p>
                </div>
                <div class="benefit-card">
                    <i class="fas fa-weight-hanging benefit-icon"></i>
                    <h4>Weight Loss</h4>
                    <p>
                        Regular blood donation reduces the weight of the donors. This is helpful to those who are obese and are at higher risk of cardiovascular diseases and other health disorders.
                    </p>
                </div>
                <div class="benefit-card">
                    <i class="fas fa-syringe benefit-icon"></i>
                    <h4>Stimulates Blood Cell Production</h4>
                    <p>
                        After donating blood, the body works to replenish the blood loss. This stimulates the production of new blood cells and in turn, helps in maintaining good health.
                    </p>
                </div>
                <div class="benefit-card">
                    <i class="fas fa-fire benefit-icon"></i>
                    <h4>Burn Calories</h4>
                    <p>
                        Donating blood burns up to 650 calories per donation, according to the St. Mary's Medical Center, Blue Springs, MO. While giving blood should not be an alternative to exercise.
                    </p>
                </div>
            </div>
        </section>

        <footer class="footer">
            <p>&copy; <%= DateTime.Now.Year %> All rights reserved</p>
        </footer>
    </form>

    <script>
        let slideIndex = 1; // Start with the first slide
        let slides = [];
        let dots = [];
        let slideTimer; // To hold the timeout ID for auto-play

        // Function to display a specific slide
        function showSlide(n) {
            slides = document.getElementsByClassName("slider-slide");
            dots = document.getElementsByClassName("slider-dot");

            if (slides.length === 0 || dots.length === 0) return;

            // Loop around if index goes out of bounds
            if (n > slides.length) { slideIndex = 1 }
            if (n < 1) { slideIndex = slides.length }

            // Hide all slides and deactivate all dots
            for (let i = 0; i < slides.length; i++) {
                slides[i].classList.remove('active');
                dots[i].classList.remove('active');
            }

            // Show the current slide and activate the current dot
            slides[slideIndex - 1].classList.add('active');
            dots[slideIndex - 1].classList.add('active');
        }

        // Function for auto-play
        function autoPlaySlides() {
            slideIndex++;
            showSlide(slideIndex);
            slideTimer = setTimeout(autoPlaySlides, 5000); // Change image every 5 seconds
        }

        // Function to change slide manually (used by dots)
        function currentSlide(n) {
            clearTimeout(slideTimer); // Stop auto-play on manual interaction
            slideIndex = n;
            showSlide(slideIndex);
            slideTimer = setTimeout(autoPlaySlides, 5000); // Restart auto-play
        }

        // Initialize slider when the page is fully loaded
        window.onload = function () {
            // Initial display of the first slide
            showSlide(slideIndex);
            // Start auto-play
            slideTimer = setTimeout(autoPlaySlides, 5000);
        };
    </script>
</body>
</html>
