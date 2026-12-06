using System;
using System.Data.SqlClient;
using System.Text;

namespace FirstProject
{
    public partial class Northwind_Customers_Select : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            SqlConnection con=new SqlConnection("Data Source=.\\SQLEXPRESS;Database=CSDB;Integrated Security=SSPI");
            //SqlCommand cmd = new SqlCommand("SELECT CustomerID,CompanyName,ContactName,ContactTitle FROM Customers", con);
            SqlCommand cmd = new SqlCommand();
            cmd.CommandText = "SELECT * FROM Emp";
            cmd.Connection = con;
            con.Open();
            //sending the ststement for execution and that will be stored in dr to capture 
            SqlDataReader dr=cmd.ExecuteReader();

            StringBuilder sb= new StringBuilder();

            sb.Append("<table border='1' align='center'>");
            sb.Append("<caption>Customer Detail</caption>");
            sb.Append("<tr>");
            for (int i = 0; i < dr.FieldCount; i++)
            {
                sb.Append("<th>");
                sb.Append(dr.GetName(i)+" ");
                sb.Append("</th>");
            }
            sb.Append("</td>");

            while (dr.Read())
            {
                sb.Append("<tr>");
                for (int i = 0; i < dr.FieldCount; i++)
                {
                    sb.Append("<td>");
                    sb.Append(dr[i]);
                    sb.Append("</td>");
                }

                sb.Append("</tr>");
            }
            sb.Append("</table>");
            Response.Write(sb.ToString());
            if (dr.Read()) 


            con.Close();
        }
    }
}