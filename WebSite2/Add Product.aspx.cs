using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Threading.Tasks;
using System.Data.OleDb;

public partial class Add_Product : System.Web.UI.Page
{
    OleDbConnection con = new OleDbConnection();
    OleDbCommand cmd = new OleDbCommand();
    OleDbDataReader rdr;

    protected void Page_Load(object sender, EventArgs e)
    {
        con.ConnectionString = "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=C:\\Users\\jniku\\OneDrive\\Desktop\\product project\\Database61.accdb";
    }
    protected void btnSave_Click(object sender, System.EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(txtSrno.Text) ||
            string.IsNullOrWhiteSpace(txtName.Text) ||
            string.IsNullOrWhiteSpace(txtQuantity.Text) ||
            string.IsNullOrWhiteSpace(txtPrice.Text) ||
            string.IsNullOrWhiteSpace(txtDescription.Text))
        {
            Response.Write("<script>alert('Please fill all fields');</script>");
            return;
        }


         bool isA = false;
         if (rdbYes.Checked)
             isA = true;
         else
             isA = false;

        

        cmd.CommandType = CommandType.Text;
        cmd.CommandText = "insert into productList(ProductID, ProductName,Quantity,Price,Description,IsAvailable) values(" + txtSrno.Text + ",'" + txtName.Text + "','" + txtQuantity.Text + "','" + txtPrice.Text + "','" + txtDescription.Text + "',"+ isA +")";
        cmd.Connection = con;

        txtSrno.Text = "";
        txtName.Text = "";
        txtQuantity.Text = "";
        txtPrice.Text = "";
        txtDescription.Text = "";
        rdbYes.Checked = false;
        rdbNo.Checked = false;


        ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Product added to the list..');", true);

        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();
    }
    protected void btnNew_Click(object sender, System.EventArgs e)
    {
        cmd = new OleDbCommand("select max(ProductID) from productList", con);
        con.Open();
        rdr = cmd.ExecuteReader();
        rdr.Read();
        if ((!object.ReferenceEquals(rdr[0], DBNull.Value)))
        {
            int x = (int)rdr[0] + 1;
            txtSrno.Text = x.ToString();
        }
        else
        {
            txtSrno.Text = "1";
        }
        con.Close();
    }
    protected void btnCancel_Click(object sender, System.EventArgs e)
    {
        txtSrno.Text = "";
        txtName.Text = "";
        txtQuantity.Text = "";
        txtPrice.Text = "";
        txtDescription.Text = "";
        rdbYes.Checked = false;
        rdbNo.Checked = false;
    }
}