using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace FirstProject
{
    public partial class CSDB_INSERT_EMP : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        SqlDataReader dr;


        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                txtEname.Focus();

            con = new SqlConnection("Data Source=.\\SQLEXPRESS;Database=CSDB;Integrated Security=SSPI");
            cmd = new SqlCommand();
            cmd.Connection = con;
            con.Open();
            LoadData();
        }
        private void LoadData()
        {
            cmd.CommandText = ("Select Eno, Ename, Job, Salary, Status From Employee Where Status=1 Order By Eno");
            dr = cmd.ExecuteReader();
            ShowData();
        }

        private void ShowData()
        {
            if (dr.Read())
            {
                txtEno.Text = dr[0].ToString();
                txtEname.Text = dr[1].ToString();
                txtJob.Text = dr[2].ToString();
                txtSalary.Text = dr[3].ToString();
                ChkStatus.Checked = (bool)dr[4];
            }

        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            ShowData();
        }

        protected void btnNew_Click(object sender, EventArgs e)
        {
            foreach (Control ctrl in this.Controls)
            {
                if (ctrl is TextBox)
                {
                    TextBox tb = ctrl as TextBox;
                    tb.Text = string.Empty;
                }
            }
            ChkStatus.Checked = false;
            dr.Close();
            cmd.CommandText = "Select IsNull(Max(Eno), 1000) + 1 From Employee";
            txtEno.Text = cmd.ExecuteScalar().ToString();
            ChkStatus.Enabled = btnInsert.Enabled = true;
            txtEname.Focus();
        }

        protected void btnInsert_Click(object sender, EventArgs e)
        {
            cmd.CommandText = $"Insert Into Employee (Eno, Ename, Job, Salary, Status) Values ({txtEno.Text},'{txtEname.Text}', '{txtJob.Text}',{txtSalary.Text}, {Convert.ToInt32(ChkStatus.Checked)})";
            if (cmd.ExecuteNonQuery() > 0)
            {
              //  MessageBox.Show("Insert operations is successful.", "Success", MessageBoxButtons.OK,
              //MessageBoxIcon.Information);
                Response.Write("<script>alert('Insert operations is successful'</script>)");
                LoadData();
                
              ChkStatus.Enabled = btnInsert.Enabled = false;
            }
            else
            {
                Response.Write("<script>alert('Insert operations is successful'</script>)");
            }
        }
    }
}