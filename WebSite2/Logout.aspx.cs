using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.OleDb;
using System.Data;

public partial class Logout : System.Web.UI.Page
{

    static string Id;

    OleDbConnection con = new OleDbConnection();
    OleDbCommand cmd = new OleDbCommand();
    OleDbDataReader rdr;

    string connStr = ConfigurationManager.ConnectionStrings["AccessUser"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindGrid();
        }
        con.ConnectionString = "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=C:\\Users\\jniku\\OneDrive\\Desktop\\product project\\usersaccdb.accdb";
    }

    void BindGrid()
    {
        using (OleDbConnection conn = new OleDbConnection(connStr))
        {
            OleDbDataAdapter da = new OleDbDataAdapter("SELECT * FROM Users", conn);
            DataTable dt = new DataTable();
            da.Fill(dt);
            GridView1.DataSource = dt;
            GridView1.DataBind();
        }
    }
    protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
    {
        GridView1.EditIndex = e.NewEditIndex;
        BindGrid();  
    }
    protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        GridView1.EditIndex = -1;
        BindGrid();
    }

    protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        int id = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value.ToString());
        string email = ((TextBox)GridView1.Rows[e.RowIndex].Cells[1].Controls[0]).Text;
        string password = ((TextBox)GridView1.Rows[e.RowIndex].Cells[2].Controls[0]).Text;

        string connStr = ConfigurationManager.ConnectionStrings["AccessUser"].ConnectionString;
        
        using (OleDbConnection conn = new OleDbConnection(connStr))
        {
            string query = "UPDATE Users SET Email = ?, [Password] = ? WHERE ID = ?";
            OleDbCommand cmd = new OleDbCommand(query, conn);
            cmd.Parameters.AddWithValue("?", email);
            cmd.Parameters.AddWithValue("?", password);
            cmd.Parameters.AddWithValue("?", id);

            conn.Open();
            cmd.ExecuteNonQuery();
            conn.Close();
        }

        GridView1.EditIndex = -1;
        BindGrid();
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();

        Response.Redirect("Default.aspx");                                                                                                                                                                                                                                                                                                                                                                          
    }


    protected void AddUSer_Click(object sender, EventArgs e)
    {

        if (txtEmail.Text == "")
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Enter the Email.');", true);
            return;
        }
        if (txtPassword.Text == "")
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Enter the password.');", true);
            return;
        }

        newId();

        cmd.CommandType = CommandType.Text;
        cmd.CommandText = "insert into Users(ID,Email,[Password]) values(" + Id + ",'" + txtEmail.Text + "','" + txtPassword.Text + "')";
        cmd.Connection = con;

        try
        {
            con.Open();
            cmd.ExecuteNonQuery();
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('User has been added successfully.');", true);
        }
        catch (Exception ex)
        {
            Response.Write("Error: " + ex.Message);
        }
        finally
        {
            con.Close();
            txtEmail.Text = "";
            txtPassword.Text = "";
        }
        BindGrid();

    }
    protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        int id = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);

        if(id==1){
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('The Admin cannot be deleted..');", true);
            return;
        }

        string connStr = ConfigurationManager.ConnectionStrings["AccessUser"].ConnectionString;
        using (OleDbConnection conn = new OleDbConnection(connStr))
        {
            string query = "DELETE FROM Users WHERE ID = ?";
            OleDbCommand cmd = new OleDbCommand(query, conn);
            cmd.Parameters.AddWithValue("?", id);

            conn.Open();
            cmd.ExecuteNonQuery();
            conn.Close();
        }

        // Refresh the GridView
        BindGrid();
    }
    void newId()
    {

        cmd = new OleDbCommand("select max(ID) from Users", con);
        con.Open();
        rdr = cmd.ExecuteReader();
        rdr.Read();
        if ((!object.ReferenceEquals(rdr[0], DBNull.Value)))
        {
            int x = (int)rdr[0] + 1;
            Id = x.ToString();
        }
        else
        {
            Id = "1";
        }
        con.Close();
    }

}