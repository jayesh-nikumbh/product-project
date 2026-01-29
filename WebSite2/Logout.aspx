<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="Logout.aspx.cs" Inherits="Logout" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">


    <script type="text/javascript">
        function confirmLogout() {
            return confirm("Are you sure you want to logout?");
        }
    </script>

    <style type="text/css">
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
        .box {
            margin-top:50px;
            font-size: 20px;
            padding: 10px;
            text-align:center;
            background-color:#fff;
        }
        .edit-button {
            color: white;
            background-color: orange;
            padding: 4px 8px;
            border-radius: 5px;
            text-decoration: none;
        }

        .delete-button {
            color: white;
            background-color: crimson;
            padding: 4px 8px;
            border-radius: 5px;
            text-decoration: none;
        }

        .update-button {
            color: white;
            background-color: green;
            padding: 4px 8px;
            border-radius: 5px;
        }

        .cancel-button {
            color: white;
            background-color: gray;
            padding: 4px 8px;
            border-radius: 5px;
        }
    </style>

    <div class="box">
       <asp:Button ID="Button1" runat="server" Text="Logout" CssClass="button"
    OnClientClick="return confirmLogout();" OnClick="Button1_Click" />


        <h1>Add a User</h1>
        <label for="email" style="font-size: 30px; font-weight: bold;">Email</label>&nbsp;&nbsp;&nbsp;
        <asp:TextBox ID="txtEmail" runat="server" AutoCompleteType="Email" TextMode="Email" Height="25px" BorderColor="Aqua" Width="250px" Font-Bold="True" Font-Size="25px"></asp:TextBox>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <label for="password" style="font-size: 30px; font-weight: bold;">password</label>&nbsp;&nbsp;&nbsp;
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" Height="25px" BorderColor="Aqua" Width="250px" Font-Bold="True" Font-Size="25px"></asp:TextBox>&nbsp;&nbsp;&nbsp;
        <asp:Button ID="AddUSer" runat="server" Text="Add"  cssClass="button" OnClick="AddUSer_Click"></asp:Button>
        <h1>Users of this website</h1>
   
       <asp:GridView ID="GridView1" runat="server"
        AutoGenerateColumns="False"
        DataKeyNames="ID"
        OnRowDeleting="GridView1_RowDeleting"
        OnRowEditing="GridView1_RowEditing"
        OnRowCancelingEdit="GridView1_RowCancelingEdit"
        OnRowUpdating="GridView1_RowUpdating" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="20"  ForeColor="Black" GridLines="Horizontal" CssClass="center-grid" Width="90%" HorizontalAlign="Center">
            <FooterStyle BackColor="#CCCC99" ForeColor="Black" />
            <HeaderStyle BackColor="#333333" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="White" ForeColor="Black" HorizontalAlign="Right" />
            <SelectedRowStyle BackColor="#CC3333" Font-Bold="True" ForeColor="White" />
            <SortedAscendingCellStyle BackColor="#F7F7F7" />
            <SortedAscendingHeaderStyle BackColor="#4B4B4B" />
            <SortedDescendingCellStyle BackColor="#E5E5E5" />
            <SortedDescendingHeaderStyle BackColor="#242121" />

        <Columns>
            <asp:TemplateField HeaderText="Id"><ItemTemplate><%# Container.DataItemIndex + 1 %></ItemTemplate></asp:TemplateField>
            <asp:BoundField DataField="Email" HeaderText="Email" />
            <asp:BoundField DataField="Password" HeaderText="Password" />
            <asp:TemplateField>
            <ItemTemplate>
                <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" Text="✏️ Edit"
                    CssClass="edit-button" />
                &nbsp;|&nbsp;
                <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" Text="🗑️ Delete"
                    CssClass="delete-button" OnClientClick="return confirm('Are you sure you want to delete this user?');" />
            </ItemTemplate>
            <EditItemTemplate>
                <asp:LinkButton ID="btnUpdate" runat="server" CommandName="Update" Text="💾 Update"
                    CssClass="update-button" />
                &nbsp;|&nbsp;
                <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel" Text="❌ Cancel"
                    CssClass="cancel-button" />
            </EditItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>
</div>
</asp:Content>

