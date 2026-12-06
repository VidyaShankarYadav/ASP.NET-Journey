using System;
using System.Data.Odbc;
using System.Data.OleDb;
using System.Data.SqlClient;

namespace FirstProject
{
    public partial class DBExample : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            OdbcConnection con = new OdbcConnection("Dsn=SqlDsn");
            con.Open();
            Response.Write($"<script>alert('connection is {con.State}')</script>");
            con.Close();
            Response.Write($"<script>alert('connection is {con.State}')</script>");
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            OleDbConnection con = new OleDbConnection(
    "Provider=SQLOLEDB;Data Source=.\\SQLEXPRESS;Database=Northwind;Integrated Security=SSPI;");
            con.Open();
            Response.Write($"<script>alert('oledb connection is {con.State}')</script>");
            con.Close();
            Response.Write($"<script>alert('oledb connection is {con.State}')</script>");
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection("Data Source=.\\SQLEXPRESS;Database=Northwind;Integrated Security=SSPI");
            con.Open();
            Response.Write($"<script>alert('SQL connection is {con.State}')</script>");
            con.Close();
            Response.Write($"<script>alert('SQL connection is {con.State}')</script>");
        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            OdbcConnection con = new OdbcConnection("Dsn=ExcelDsn");
            con.Open();
            Response.Write($"<script>alert('Excel connection is {con.State}')</script>");
            con.Close();
            Response.Write($"<script>alert('Excel connection is {con.State}')</script>");
        }

        protected void Button5_Click(object sender, EventArgs e)
        {
            OleDbConnection con = new OleDbConnection();
            con.ConnectionString = ("Provider=Microsoft.Ace.Oledb.12.0;Data Source=C:\\ExcelFile\\TestData.xlsx;Extended Properties=Excel 8.0");
            con.Open();
            Response.Write($"<script>alert('oledb connection is {con.State}')</script>");
            con.Close();
            Response.Write($"<script>alert('oledb connection is {con.State}')</script>");
        }

        protected void Button6_Click(object sender, EventArgs e)
        {

        }

        protected void Button7_Click(object sender, EventArgs e)
        {

        }

        protected void Button8_Click(object sender, EventArgs e)
        {

        }
    }
}