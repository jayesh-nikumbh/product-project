<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="pro.aspx.cs" Inherits="pro" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #e0eafc, #cfdef3);
            margin: 0;
            padding: 0;
        }

        .scroll-wrapper {
            max-height: 700px;
            overflow-y: auto;
            padding: 20px;
        }

        .profile-container {
            max-width: 800px;
            margin: 50px auto;
            background: #ffffff;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
            padding: 30px;
            transition: all 0.3s ease-in-out;
        }

        .profile-container:hover {
            box-shadow: 0 12px 25px rgba(0, 0, 0, 0.2);
        }

        .profile-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .profile-img {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            object-fit: cover;
            border: 5px solid #007BFF;
            box-shadow: 0 4px 15px rgba(0, 123, 255, 0.4);
            margin-bottom: 15px;
        }

        .profile-header h2 {
            margin: 10px 0 5px;
            font-size: 28px;
            color: #333;
        }

        .profile-header p {
            font-size: 16px;
            color: #555;
        }

        .profile-info {
            padding: 10px 20px;
        }

        .profile-info label {
            font-weight: 600;
            color: #007BFF;
            display: block;
            margin-top: 20px;
            font-size: 20px;
        }

        .profile-info p {
            margin: 5px 0 0;
            color: #333;
            font-size: 20px;
            font-weight:bold;
        }

        .center-grid {
            margin-top: 50px;
            font-size: 20px;
            padding: 20px;
            text-align: center;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }

        iframe {
            width: 80%;
            height: 400px;
            border: 0;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s ease;
        }

        iframe:hover {
            transform: scale(1.01);
        }

        @media (max-width: 768px) {
            .profile-container, .center-grid {
                margin: 20px;
                padding: 20px;
            }

            iframe {
                width: 100%;
            }

            .profile-img {
                width: 120px;
                height: 120px;
            }
        }
    </style>

    <div class="scroll-wrapper">
        <div class="profile-container">
            <div class="profile-header">
                <img src="images/jc.webp" alt="Shop Logo" class="profile-img" />
                <h2>JC Electronics</h2>
                <p>Your one-stop electronics destination</p>
            </div>

            <div class="profile-info">
                <label>Email:</label>
                <p>contact@techzone.com</p>

                <label>Phone:</label>
                <p>+1 800 555 1234</p>

                <label>Address:</label>
                <p>456 Gadget Street, Silicon Valley, CA 94043</p>

                <label>About Us:</label>
                <p>
                    JC Electronics is a leading electronics store specializing in the latest gadgets, smartphones, laptops,
                    accessories, and home appliances. We aim to deliver cutting-edge products at unbeatable prices, backed by excellent customer service.
                </p>
            </div>
        </div>

        <div class="center-grid">
            <h1>Our Location</h1>
            <iframe 
                src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d29890.98891936521!2d75.02980025749027!3d20.53188878371551!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3bd95407ee3a301b%3A0xbebd8efad7aaf155!2sNhave%2C%20Maharashtra!5e0!3m2!1sen!2sin!4v1752950726825!5m2!1sen!2sin" 
                allowfullscreen="" 
                loading="lazy" 
                referrerpolicy="no-referrer-when-downgrade">
            </iframe>
        </div>
    </div>
</asp:Content>





