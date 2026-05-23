using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace BRRPayrollApplication.Admin
{
    public partial class SiteAdmin : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if user is logged in
                if (Session["UserID"] == null)
                {
                    Response.Redirect("~/Admin/login.aspx");
                    return;
                }

                // Set user information
                lblUserName.Text = Session["UserName"].ToString();
                hidUserID.Value = Session["UserID"].ToString();
                hidEmpCode.Value = Session["UserID"].ToString();
                hidUserTypeCode.Value = Session["UserType"].ToString();

                // Load menu based on user type
                LoadMenu();
            }
        }

        private void LoadMenu()
        {
            try
            {
                string userType = Session["UserType"].ToString();
                string connStr = ConfigurationManager.ConnectionStrings["ConnStr"].ConnectionString;

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();

                    // Get menu items based on user type
                    string query = "SELECT * FROM Mast_Menu WHERE IsActive = 1 AND MenuTypeCode IN (0, @UserType) ORDER BY MenuOrder";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@UserType", userType);

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            if (dt.Rows.Count > 0)
                            {
                                // Bind menu items to repeater
                                rptMenu.DataSource = dt;
                                rptMenu.DataBind();
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log error
                Console.WriteLine("Error loading menu: " + ex.Message);
            }
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            // Clear session and redirect to login page
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Admin/login.aspx");
        }
    }
}