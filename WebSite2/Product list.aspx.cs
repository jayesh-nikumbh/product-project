using System;
using System.Data;
using System.Data.OleDb;


public partial class Default2 : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindGrid();
        }
    }
    private void BindGrid()
    {
        string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["AccessConn"].ConnectionString;

        using (OleDbConnection conn = new OleDbConnection(connStr))
        {
            try
            {    
                conn.Open();

                // Replace "Products" with the name of your actual table
                OleDbCommand cmd = new OleDbCommand("SELECT * FROM productList", conn);
                OleDbDataAdapter da = new OleDbDataAdapter(cmd);

                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
            catch (Exception ex)
            {
                Response.Write("Error: " + ex.Message);
            }
        }
    }
    protected void Search_Click(object sender, EventArgs e)
    {
        string searchTerm = txtProduct.Text.Trim();
        string selectedField = DropDownList1.SelectedValue;

        if (string.IsNullOrEmpty(selectedField) || string.IsNullOrEmpty(searchTerm))
        {
            BindGrid(); // Show all if input is invalid
            return;
        }

        string connStr = System.Configuration.ConfigurationManager.ConnectionStrings["AccessConn"].ConnectionString;

        using (OleDbConnection conn = new OleDbConnection(connStr))
        {
            try
            {
                conn.Open();

                string query = "SELECT * FROM productList WHERE " + selectedField + " LIKE ?";
                OleDbCommand cmd = new OleDbCommand(query, conn);
                cmd.Parameters.AddWithValue("?", "%" + searchTerm + "%");

                OleDbDataAdapter da = new OleDbDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
            catch (Exception ex)
            {
                Response.Write("Error: " + ex.Message);
            }
        }
    }
}