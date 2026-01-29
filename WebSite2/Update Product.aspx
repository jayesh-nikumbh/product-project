<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Update Product.aspx.cs" Inherits="Update_Product" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server" >

     <style type="text/css">
        .center-grid {
            margin-top:100px;
            font-size: 20px;
            border:1px solid #ccc;
            padding: 10px;
            text-align:center;
            background-color:#fff;
        }
        .btn {
            font-size: 14px;
            padding: 4px 10px;
            border-radius: 6px;
            margin: 2px;
            text-decoration: none;
            color: white;
            display: inline-block;
            border: none;
        }

        .edit-btn {
            background-color: #f0ad4e; /* orange */
        }

        .delete-btn {
            background-color: #d9534f; /* red */
        }

        .update-btn {
            background-color: #5cb85c; /* green */
        }

        .cancel-btn {
            background-color: #6c757d; /* grey */
        }
    </style>

   <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="ProductID" 
       OnRowDeleting="GridView1_RowDeleting"
    OnRowEditing="GridView1_RowEditing" OnRowUpdating="GridView1_RowUpdating" 
    OnRowCancelingEdit="GridView1_RowCancelingEdit" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="20"  ForeColor="Black" GridLines="Horizontal" CssClass="center-grid" Width="90%" HorizontalAlign="Center">
       <FooterStyle BackColor="#CCCC99" ForeColor="Black" />
        <HeaderStyle BackColor="#333333" Font-Bold="True" ForeColor="White" />
        <PagerStyle BackColor="White" ForeColor="Black" HorizontalAlign="Right" />
        <SelectedRowStyle BackColor="#CC3333" Font-Bold="True" ForeColor="White" />
        <SortedAscendingCellStyle BackColor="#F7F7F7" />
        <SortedAscendingHeaderStyle BackColor="#4B4B4B" />
        <SortedDescendingCellStyle BackColor="#E5E5E5" />
        <SortedDescendingHeaderStyle BackColor="#242121" />

    <Columns>
        <asp:TemplateField HeaderText="ID"><ItemTemplate><%# Container.DataItemIndex + 1 %></ItemTemplate></asp:TemplateField>
        <asp:BoundField DataField="ProductName" HeaderText="Name" />
        <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
        <asp:BoundField DataField="Price" HeaderText="Price" />
        <asp:BoundField DataField="Description" HeaderText="Description" />
        <asp:CheckBoxField DataField="IsAvailable" HeaderText="Available" />
        <asp:TemplateField HeaderText="Actions">
            <ItemTemplate>
                <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit"
                    CssClass="btn edit-btn" Text="✏️ Edit" />
                &nbsp;
                <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete"
                    CssClass="btn delete-btn" Text="🗑️ Delete"
                    OnClientClick="return confirm('Are you sure you want to delete this product?');" />
            </ItemTemplate>
            <EditItemTemplate>
                <asp:LinkButton ID="btnUpdate" runat="server" CommandName="Update"
                    CssClass="btn update-btn" Text="💾 Update" />
                &nbsp;
                <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel"
                    CssClass="btn cancel-btn" Text="❌ Cancel" />
            </EditItemTemplate>
        </asp:TemplateField>
    </Columns>
</asp:GridView>
</asp:Content>

