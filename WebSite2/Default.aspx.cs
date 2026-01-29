using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.OleDb;

public partial class _Default : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        string email = txtEmail.Text.Trim();
        string password = txtPassword.Text.Trim();

        string connStr = @"Provider=Microsoft.ACE.OLEDB.12.0;Data Source=C:\\Users\\jniku\\OneDrive\\Desktop\\product project\\usersaccdb.accdb";

        string query = "SELECT Password FROM Users WHERE Email = @Email";

        using (OleDbConnection conn = new OleDbConnection(connStr))
        {
            using (OleDbCommand cmd = new OleDbCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@Email", email);
                conn.Open();
                var result = cmd.ExecuteScalar();

                if (result != null)
                {
                    string dbPassword = result.ToString();
                    if (dbPassword == password)
                    {
                        Response.Redirect("Product list.aspx");
                    }
                    else
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Incorrect Password');", true);
                    }
                }
                else
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Email not found');", true);
                }
            }
        }
    }
}