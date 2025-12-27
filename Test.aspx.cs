using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Webforms_demo
{
    public partial class Test : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Submit_Click(object sender, EventArgs e)
        {
            string Name = NameTxt.Text;
            string Email_ID = EmailTxt.Text;
            string Password = PasswordTxt.Text;
            string conStr = System.Configuration.ConfigurationManager.ConnectionStrings["MyDB"].ConnectionString;
            using (SqlConnection conn = new SqlConnection(conStr))
            {
                string query = "INSERT INTO Info(name,email,password) VALUES(@Name,@Email_ID,@Password)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@Name", Name);
                cmd.Parameters.AddWithValue("@Email_ID", Email_ID);
                cmd.Parameters.AddWithValue("@Password", Password);
                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();

                Output.Text = "Added Successfully";
            }

        }
    }
}