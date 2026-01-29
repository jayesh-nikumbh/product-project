<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Login Page</title>
    <style>
        body, html {
            margin: 0;
            padding: 0;
            height: 100%;
            overflow: hidden;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        video#bgVideo {
            position: fixed;
            right: 0;
            bottom: 0;
            min-width: 100%;
            min-height: 100%;
            z-index: -1;
            object-fit: cover;
        }

        .container {
            width: 400px;
            padding: 40px;
            background-color: rgba(255, 255, 255, 0.1); /* semi-transparent */
            backdrop-filter: blur(10px);
            border-radius: 20px;
            border: 2px solid rgba(255, 255, 255, 0.3);
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.3);
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
        }

        h2 {
            margin: 0 0 20px;
            font-size: 40px;
            color: white;
            text-align: center;
        }

        label {
            font-size: 20px;
            color: white;
            font-weight: 600;
        }

        .inputs {
            width: 100%;
            height: 35px;
            margin-top: 5px;
            margin-bottom: 20px;
            border-radius: 8px;
            border: none;
            padding-left: 10px;
            font-size: 16px;
            border: 1px solid #fff;
        }

        .button {
            width: 100%;
            height: 45px;
            border-radius: 10px;
            border: none;
            background-color: #ff7280;
            color: white;
            font-size: 20px;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.4s ease;
        }

        .button:hover {
            background-color: green;
        }
    </style>
</head>
<body>
    <!-- Background Video -->
    <video autoplay muted loop id="bgVideo">
        <source src="video/third.mp4" type="video/mp4">
        Your browser does not support HTML5 video.
    </video>

    <form id="form1" runat="server">
        <div class="container">
            <h2>Login</h2>
            <label for="email">Email</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="inputs" AutoCompleteType="Email" TextMode="Email"></asp:TextBox>

            <label for="password">Password</label>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="inputs" TextMode="Password"></asp:TextBox>

            <asp:Button ID="Button1" runat="server" Text="Login" OnClick="Button1_Click" CssClass="button" />
        </div>
    </form>
</body>
</html>
