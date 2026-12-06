using System;
using System.Data.SqlClient;
namespace FirstProject
{
    public partial class CRUDDemo : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        SqlDataReader dr;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                TextBox1.Focus();
            con = new SqlConnection("Data Source=.\\SQLEXPRESS;Database=CSDB;integrated security=SSPI");
            cmd = new SqlCommand("Select Deptno, Dname, Location From Dept Order By Deptno ", con);
            con.Open();
            //the connection is open and now read the data
            dr = cmd.ExecuteReader();
            TextBox1.Text = dr.GetName(0);
            TextBox2.Text = dr.GetName(1);
            TextBox3.Text = dr.GetName(2);

        }

        private void ShowData()
        {
            if (dr.Read())
            {
                TextBox1.Text = dr.GetValue(0).ToString();
                TextBox2.Text = dr[1].ToString();
                TextBox3.Text = dr[2].ToString();
            }
            else
            {
                MessageBox.Text = dr.GetValue(0).ToString();
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            ShowData();
        }
    }
}
