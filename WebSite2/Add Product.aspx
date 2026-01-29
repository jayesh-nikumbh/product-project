<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Add Product.aspx.cs" Inherits="Add_Product" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <style type="text/css">
        .container {
            margin-top:20px;
            font-size: 20px;
            padding: 10px;
            text-align:center;
            background-color:#fff;
        }
        .button{
            color: white;
            background-color:#ff979a;
            height: 55px;
            width: 200px;
            border: none;
            border-radius: 12px;
            margin-top: 30px;
            font-family: 'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif;
            transition: 0.6s;
            font-size: 20px;
            cursor: pointer;
            border: 2px solid white;
        }
        .button:hover{
            background-color:#ff7276;
            font-size: 25px;
        }
        .input {
            border-radius:20px;
            height:35px;
            width:300px;
        }
        .rdb {
            padding:5px;
        }
    </style>

    <div class="container" style="font-size: 30px; font-family: 'Arial Black'; font-weight: 800;">
        <h1 aria-posinset="center">Add a Product</h1><br />
        <asp:Label ID="Label6" runat="server" Text="Product Number">Product Number: &nbsp;&nbsp;&nbsp;</asp:Label>
        <asp:TextBox ID="txtSrno" runat="server" BorderColor="Aqua" Font-Bold="True" Font-Size="25px" CssClass="input"></asp:TextBox><br />
        <asp:Label ID="Label1" runat="server" Text="Product Name">Product Name: &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</asp:Label>
        <asp:TextBox ID="txtName" runat="server"  BorderColor="Aqua" Font-Bold="True" Font-Size="25px" CssClass="input"></asp:TextBox><br />
        <asp:Label ID="Label2" runat="server" Text="Quantity">Quantity: &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</asp:Label>
        <asp:TextBox ID="txtQuantity" runat="server"  BorderColor="Aqua"  Font-Bold="True" TextMode="Number" Font-Size="25px" CssClass="input"></asp:TextBox><br />
        <asp:Label ID="Label3" runat="server" Text="Price">Price: &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</asp:Label>
        <asp:TextBox ID="txtPrice" runat="server" BorderColor="Aqua"  Font-Bold="True" TextMode="Number" Font-Size="25px" CssClass="input"></asp:TextBox><br />
        <asp:Label ID="Label4" runat="server" Text="Description">Description:  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</asp:Label>
        <asp:TextBox ID="txtDescription" runat="server" BorderColor="Aqua" Font-Bold="True" Font-Size="25px" CssClass="input"></asp:TextBox><br />
        <asp:Label ID="Label5" runat="server" Text="IsAvailable">IsAvailable: &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:RadioButton ID="rdbYes" runat="server" GroupName="IsAvailable" CssClass="rdb" EnableTheming="True" />Yes<asp:RadioButton ID="rdbNo" runat="server" GroupName="IsAvailable" Width="50px" CssClass="rdb" />No<br /><br />
        <asp:Button ID="btnNew" runat="server" Text="New" OnClick="btnNew_Click" cssClass="button"/>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Button ID="btnCancel" runat="server" Text="Cancel" cssClass="button" OnClick="btnCancel_Click"/>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Button ID="Button3" runat="server" Text="Save" OnClick="btnSave_Click" cssClass="button" />
    </div>
</asp:Content>

