using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace BRRPayrollApplication
{
    public partial class login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Clear any existing session
                Session.Clear();
                Session.Abandon();
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            try
            {
                string username = txtUserName.Text.Trim();
                string password = txtPassword.Text.Trim();

                if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
                {
                    lblError.Text = "Please enter username and password.";
                    return;
                }

                // Get connection string from web.config
                string connStr = ConfigurationManager.ConnectionStrings["ConnStr"].ConnectionString;
                
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    
                    // Check if user exists
                    string query = "SELECT * FROM Mast_Employee WHERE EmpCode = @Username AND EmpPassword = @Password";
                    
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Username", username);
                        cmd.Parameters.AddWithValue("@Password", password);
                        
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                // User authenticated successfully
                                Session["UserID"] = reader["EmpCode"].ToString();
                                Session["UserName"] = reader["EFirstName"].ToString() + " " + reader["ELastName"].ToString();
                                Session["UserType"] = reader["DesigCode"].ToString();
                                Session["CenterCode"] = reader["CenterCode"].ToString();
                                Session["SchoolCode"] = reader["SchoolCode"].ToString();
                                
                                // Redirect to home page
                                Response.Redirect("~/Admin/Home.aspx");
                            }
                            else
                            {
                                lblError.Text = "Invalid username or password.";
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblError.Text = "An error occurred: " + ex.Message;
            }
        }
    }
}