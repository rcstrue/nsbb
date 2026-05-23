using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;

namespace BRRPayrollApplication.Admin
{
    public partial class EmployeeMaster : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Load initial data
                LoadClientNames();
                LoadEmployeeData();
            }
        }

        private void LoadClientNames()
        {
            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["ConnStr"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string query = "SELECT CenterCode, CenterName FROM PayrollCenter ORDER BY CenterName";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            ddlClientName.DataSource = dt;
                            ddlClientName.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log error
                Console.WriteLine("Error loading client names: " + ex.Message);
            }
        }

        protected void ddlClientName_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadDepartments();
        }

        private void LoadDepartments()
        {
            try
            {
                string centerCode = ddlClientName.SelectedValue;
                string connStr = ConfigurationManager.ConnectionStrings["ConnStr"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string query = "SELECT PYSchoolCode, PYSchoolName FROM PayrollSchool WHERE CenterCode = @CenterCode ORDER BY PYSchoolName";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@CenterCode", centerCode);
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            ddlDeaprtName.DataSource = dt;
                            ddlDeaprtName.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log error
                Console.WriteLine("Error loading departments: " + ex.Message);
            }
        }

        protected void ddlDeaprtName_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadRoutes();
        }

        private void LoadRoutes()
        {
            try
            {
                string centerCode = ddlClientName.SelectedValue;
                string schoolCode = ddlDeaprtName.SelectedValue;
                string connStr = ConfigurationManager.ConnectionStrings["ConnStr"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string query = "SELECT RootCode, RootName FROM Mast_Root WHERE CenterCode = @CenterCode AND SchoolCode = @SchoolCode ORDER BY RootName";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@CenterCode", centerCode);
                        cmd.Parameters.AddWithValue("@SchoolCode", schoolCode);
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            ddlRouteName.DataSource = dt;
                            ddlRouteName.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log error
                Console.WriteLine("Error loading routes: " + ex.Message);
            }
        }

        protected void ddlRouteName_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadStations();
        }

        private void LoadStations()
        {
            try
            {
                string rootCode = ddlRouteName.SelectedValue;
                string connStr = ConfigurationManager.ConnectionStrings["ConnStr"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string query = "SELECT StationCode, StationName FROM Mast_Station WHERE RootCode = @RootCode ORDER BY StationName";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@RootCode", rootCode);
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            ddlStationName.DataSource = dt;
                            ddlStationName.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log error
                Console.WriteLine("Error loading stations: " + ex.Message);
            }
        }

        protected void ddlStationName_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadShifts();
        }

        private void LoadShifts()
        {
            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["ConnStr"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string query = "SELECT ShiftCode, ShiftName FROM Mast_Shift ORDER BY ShiftName";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            ddlShiftName.DataSource = dt;
                            ddlShiftName.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log error
                Console.WriteLine("Error loading shifts: " + ex.Message);
            }
        }

        private void LoadEmployeeData()
        {
            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["ConnStr"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string query = "SELECT EmpCode, EFirstName + ' ' + ISNULL(EMiddleName, '') + ' ' + ISNULL(ELastName, '') AS EmployeeName, MobileNo, EmailID FROM Mast_Employee ORDER BY EFirstName";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            gridEmployee.DataSource = dt;
                            gridEmployee.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log error
                Console.WriteLine("Error loading employee data: " + ex.Message);
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                // Validate input
                if (string.IsNullOrEmpty(txtFirstName.Text) || string.IsNullOrEmpty(txtLastName.Text) || string.IsNullOrEmpty(txtMobileNo.Text))
                {
                    // Display error message
                    ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Please fill all required fields.');", true);
                    return;
                }

                string connStr = ConfigurationManager.ConnectionStrings["ConnStr"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    
                    string empCode = hidEmpCode.Value;
                    string query;
                    SqlCommand cmd;
                    
                    if (string.IsNullOrEmpty(empCode))
                    {
                        // Insert new employee
                        query = @"INSERT INTO Mast_Employee (CenterCode, SchoolCode, EFirstName, EMiddleName, ELastName, MobileNo, ContactNo, EmailID, DepartCode, DesigCode, RootCode, StationCode, ShiftCode, CreatedBy, CreatedDate) 
                                VALUES (@CenterCode, @SchoolCode, @FirstName, @MiddleName, @LastName, @MobileNo, @ContactNo, @EmailID, @DepartCode, @DesigCode, @RootCode, @StationCode, @ShiftCode, @CreatedBy, GETDATE())";
                        
                        cmd = new SqlCommand(query, conn);
                    }
                    else
                    {
                        // Update existing employee
                        query = @"UPDATE Mast_Employee SET 
                                CenterCode = @CenterCode, 
                                SchoolCode = @SchoolCode, 
                                EFirstName = @FirstName, 
                                EMiddleName = @MiddleName, 
                                ELastName = @LastName, 
                                MobileNo = @MobileNo, 
                                ContactNo = @ContactNo, 
                                EmailID = @EmailID, 
                                DepartCode = @DepartCode, 
                                DesigCode = @DesigCode, 
                                RootCode = @RootCode, 
                                StationCode = @StationCode, 
                                ShiftCode = @ShiftCode, 
                                ModifiedBy = @CreatedBy, 
                                ModifiedDate = GETDATE() 
                                WHERE EmpCode = @EmpCode";
                        
                        cmd = new SqlCommand(query, conn);
                        cmd.Parameters.AddWithValue("@EmpCode", empCode);
                    }
                    
                    // Add parameters
                    cmd.Parameters.AddWithValue("@CenterCode", ddlClientName.SelectedValue);
                    cmd.Parameters.AddWithValue("@SchoolCode", ddlDeaprtName.SelectedValue);
                    cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text.Trim());
                    cmd.Parameters.AddWithValue("@MiddleName", txtMiddleName.Text.Trim());
                    cmd.Parameters.AddWithValue("@LastName", txtLastName.Text.Trim());
                    cmd.Parameters.AddWithValue("@MobileNo", txtMobileNo.Text.Trim());
                    cmd.Parameters.AddWithValue("@ContactNo", txtContactNo.Text.Trim());
                    cmd.Parameters.AddWithValue("@EmailID", txtEmailID.Text.Trim());
                    cmd.Parameters.AddWithValue("@DepartCode", ddlEmpDepartment.SelectedValue);
                    cmd.Parameters.AddWithValue("@DesigCode", ddlEmpDesignation.SelectedValue);
                    cmd.Parameters.AddWithValue("@RootCode", ddlRouteName.SelectedValue);
                    cmd.Parameters.AddWithValue("@StationCode", ddlStationName.SelectedValue);
                    cmd.Parameters.AddWithValue("@ShiftCode", ddlShiftName.SelectedValue);
                    cmd.Parameters.AddWithValue("@CreatedBy", Session["UserID"].ToString());
                    
                    cmd.ExecuteNonQuery();
                    
                    // Clear form
                    ClearForm();
                    
                    // Reload employee data
                    LoadEmployeeData();
                    
                    // Display success message
                    ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Employee saved successfully.');", true);
                }
            }
            catch (Exception ex)
            {
                // Display error message
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Error: " + ex.Message.Replace("'", "\\''") + "');", true);
            }
        }

        private void ClearForm()
        {
            hidEmpCode.Value = "";
            txtFirstName.Text = "";
            txtMiddleName.Text = "";
            txtLastName.Text = "";
            txtMobileNo.Text = "";
            txtContactNo.Text = "";
            txtEmailID.Text = "";
        }

        protected void gridEmployee_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                string empCode = gridEmployee.SelectedDataKey.Value.ToString();
                hidEmpCode.Value = empCode;
                
                string connStr = ConfigurationManager.ConnectionStrings["ConnStr"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string query = "SELECT * FROM Mast_Employee WHERE EmpCode = @EmpCode";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@EmpCode", empCode);
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                // Set form values
                                ddlClientName.SelectedValue = reader["CenterCode"].ToString();
                                LoadDepartments();
                                ddlDeaprtName.SelectedValue = reader["SchoolCode"].ToString();
                                LoadRoutes();
                                ddlRouteName.SelectedValue = reader["RootCode"].ToString();
                                LoadStations();
                                ddlStationName.SelectedValue = reader["StationCode"].ToString();
                                LoadShifts();
                                ddlShiftName.SelectedValue = reader["ShiftCode"].ToString();
                                
                                txtFirstName.Text = reader["EFirstName"].ToString();
                                txtMiddleName.Text = reader["EMiddleName"].ToString();
                                txtLastName.Text = reader["ELastName"].ToString();
                                txtMobileNo.Text = reader["MobileNo"].ToString();
                                txtContactNo.Text = reader["ContactNo"].ToString();
                                txtEmailID.Text = reader["EmailID"].ToString();
                                
                                ddlEmpDepartment.SelectedValue = reader["DepartCode"].ToString();
                                ddlEmpDesignation.SelectedValue = reader["DesigCode"].ToString();
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Display error message
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Error: " + ex.Message.Replace("'", "\\''") + "');", true);
            }
        }

        protected void gridEmployee_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gridEmployee.PageIndex = e.NewPageIndex;
            LoadEmployeeData();
        }

        protected void btnFind_Click(object sender, EventArgs e)
        {
            try
            {
                string searchText = txtFindEmpname.Text.Trim();
                if (string.IsNullOrEmpty(searchText))
                {
                    LoadEmployeeData();
                    return;
                }
                
                string connStr = ConfigurationManager.ConnectionStrings["ConnStr"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string query = "SELECT EmpCode, EFirstName + ' ' + ISNULL(EMiddleName, '') + ' ' + ISNULL(ELastName, '') AS EmployeeName, MobileNo, EmailID FROM Mast_Employee WHERE EFirstName LIKE @SearchText OR EMiddleName LIKE @SearchText OR ELastName LIKE @SearchText OR MobileNo LIKE @SearchText ORDER BY EFirstName";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@SearchText", "%" + searchText + "%");
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);
                            
                            gridEmployee.DataSource = dt;
                            gridEmployee.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Display error message
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Error: " + ex.Message.Replace("'", "\\''") + "');", true);
            }
        }

        protected void btnExport_Click(object sender, EventArgs e)
        {
            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["ConnStr"].ConnectionString;
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    conn.Open();
                    string query = "SELECT EmpCode, EFirstName, EMiddleName, ELastName, MobileNo, ContactNo, EmailID FROM Mast_Employee ORDER BY EFirstName";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);
                            
                            // Export to Excel
                            Response.Clear();
                            Response.Buffer = true;
                            Response.AddHeader("content-disposition", "attachment;filename=EmployeeData.xls");
                            Response.Charset = "";
                            Response.ContentType = "application/vnd.ms-excel";
                            
                            StringWriter sw = new StringWriter();
                            HtmlTextWriter hw = new HtmlTextWriter(sw);
                            
                            // Create a table for the data
                            GridView gridView = new GridView();
                            gridView.DataSource = dt;
                            gridView.DataBind();
                            
                            // Export the GridView to Excel
                            gridView.RenderControl(hw);
                            Response.Output.Write(sw.ToString());
                            Response.Flush();
                            Response.End();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Display error message
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Error: " + ex.Message.Replace("'", "\\''") + "');", true);
            }
        }
    }
}