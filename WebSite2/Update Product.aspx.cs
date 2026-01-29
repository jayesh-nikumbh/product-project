using System;
using System.Data;
using System.Data.OleDb;
using System.Configuration;
using System.Web.UI.WebControls;

public partial class Update_Product : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["AccessConn"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindGrid();
        }
    }

    void BindGrid()
    {
        using (OleDbConnection conn = new OleDbConnection(connStr))
        {
            OleDbDataAdapter da = new OleDbDataAdapter("SELECT * FROM productlist", conn);
            DataTable dt = new DataTable();
            da.Fill(dt);
            GridView1.DataSource = dt;
            GridView1.DataBind();
        }
    }

    protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        int id = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);

        string connStr = ConfigurationManager.ConnectionStrings["AccessConn"].ConnectionString;
        using (OleDbConnection conn = new OleDbConnection(connStr))
        {
            string query = "DELETE FROM productlist WHERE ProductID = ?";
            OleDbCommand cmd = new OleDbCommand(query, conn);
            cmd.Parameters.AddWithValue("?", id);

            conn.Open();
            cmd.ExecuteNonQuery();
            conn.Close();
        }

        // Refresh the GridView
        BindGrid();
    }

    protected void GridView1_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e)
    {
        GridView1.EditIndex = e.NewEditIndex;
        BindGrid();
    }

    protected void GridView1_RowCancelingEdit(object sender, System.Web.UI.WebControls.GridViewCancelEditEventArgs e)
    {
        GridView1.EditIndex = -1;
        BindGrid();
    }

    protected void GridView1_RowUpdating(object sender, System.Web.UI.WebControls.GridViewUpdateEventArgs e)
    {
        int productId = Convert.ToInt32(GridView1.DataKeys[e.RowIndex].Value);

        string name = ((TextBox)GridView1.Rows[e.RowIndex].Cells[1].Controls[0]).Text;
        string quantity = ((TextBox)GridView1.Rows[e.RowIndex].Cells[2].Controls[0]).Text;
        string price = ((TextBox)GridView1.Rows[e.RowIndex].Cells[3].Controls[0]).Text;
        string desc = ((TextBox)GridView1.Rows[e.RowIndex].Cells[4].Controls[0]).Text;
        CheckBox isAvailable = (CheckBox)GridView1.Rows[e.RowIndex].Cells[5].Controls[0];

        using (OleDbConnection conn = new OleDbConnection(connStr))
        {
            string query = "UPDATE productlist SET ProductName=?, Quantity=?, Price=?, Description=?, IsAvailable=? WHERE ProductID=?";
            using (OleDbCommand cmd = new OleDbCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("?", name);
                cmd.Parameters.AddWithValue("?", quantity);
                cmd.Parameters.AddWithValue("?", price);
                cmd.Parameters.AddWithValue("?", desc);
                cmd.Parameters.AddWithValue("?", isAvailable.Checked);
                cmd.Parameters.AddWithValue("?", productId);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }
        }

        GridView1.EditIndex = -1;
        BindGrid();
    }
}
