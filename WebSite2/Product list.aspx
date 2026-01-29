<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Product list.aspx.cs" Inherits="Default2" %>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <style type="text/css">
        .center-grid {
            margin-top:50px;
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

        }
    </style>
    <div class="center-grid">
     
    <asp:TextBox ID="txtProduct" runat="server" Height="35px" BorderColor="Aqua" Width="450px" Font-Bold="True" Font-Size="20px" Placeholder="   Enter search term..." CssClass="input" Font-Names="'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif"></asp:TextBox>
    
    <asp:DropDownList ID="DropDownList1" runat="server" Height="35px" BorderColor="Aqua" Font-Bold="True" Font-Size="25px" Font-Names="'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif" CssClass="input">
        <asp:ListItem Text="  Select Field" Value="" />
        <asp:ListItem Text="  Product Name" Value="ProductName" />
        <asp:ListItem Text="  Price" Value="Price" />
        <asp:ListItem Text="  Quantity" Value="Quantity" />
        
    </asp:DropDownList>
    
    <asp:Button ID="Search" runat="server" Text="Search" CssClass="button" OnClick="Search_Click" />

    <p>&nbsp;</p>
    <asp:GridView ID="GridView1" runat="server" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="20"  ForeColor="Black" GridLines="Horizontal"  Width="90%" HorizontalAlign="Center">
        <FooterStyle BackColor="#CCCC99" ForeColor="Black" />
        <HeaderStyle BackColor="#333333" Font-Bold="True" ForeColor="White" />
        <PagerStyle BackColor="White" ForeColor="Black" HorizontalAlign="Right" />
        <SelectedRowStyle BackColor="#CC3333" Font-Bold="True" ForeColor="White" />
        <SortedAscendingCellStyle BackColor="#F7F7F7" />
        <SortedAscendingHeaderStyle BackColor="#4B4B4B" />
        <SortedDescendingCellStyle BackColor="#E5E5E5" />
        <SortedDescendingHeaderStyle BackColor="#242121" />
    </asp:GridView>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>



