using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace FloristApp
{
    public partial class FloristStaffPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null)
                {
                    Response.Redirect("Login.aspx");
                    return;
                }

                LoadUsers();
                LoadShippingCost();
            }
        }

        private void LoadUsers()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT UserID, 
                           CONCAT(FirstName, ' ', LastName) as FullName,
                           Email, PhoneNumber, UserRole
                    FROM Users
                    ORDER BY UserRole, FirstName, LastName", con))
                {
                    try
                    {
                        con.Open();
                        gvUsers.DataSource = cmd.ExecuteReader();
                        gvUsers.DataBind();
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error loading users: " + ex.Message;
                    }
                }
            }
        }

        protected void btnAddUser_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddUser.aspx");
        }

        protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int userId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditUser")
            {
                Response.Redirect($"EditUser.aspx?userId={userId}");
            }
            else if (e.CommandName == "DeleteUser")
            {
                DeleteUser(userId);
            }
        }

        private void DeleteUser(int userId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                using (SqlTransaction transaction = con.BeginTransaction())
                {
                    try
                    {
                        string userRole;
                        using (SqlCommand cmd = new SqlCommand("SELECT UserRole FROM Users WHERE UserID = @UserID", con, transaction))
                        {
                            cmd.Parameters.AddWithValue("@UserID", userId);
                            userRole = (string)cmd.ExecuteScalar();
                        }

                        string roleDeleteQuery = "";
                        switch (userRole)
                        {
                            case "Customer":
                                roleDeleteQuery = "DELETE FROM Customers WHERE UserID = @UserID";
                                break;
                            case "DeliveryDriver":
                                roleDeleteQuery = "DELETE FROM deliveryDrivers WHERE UserID = @UserID";
                                break;
                            case "FloristStaff":
                                roleDeleteQuery = "DELETE FROM floristStaff WHERE UserID = @UserID";
                                break;
                        }

                        if (!string.IsNullOrEmpty(roleDeleteQuery))
                        {
                            using (SqlCommand cmd = new SqlCommand(roleDeleteQuery, con, transaction))
                            {
                                cmd.Parameters.AddWithValue("@UserID", userId);
                                cmd.ExecuteNonQuery();
                            }
                        }


                        using (SqlCommand cmd = new SqlCommand("DELETE FROM Users WHERE UserID = @UserID", con, transaction))
                        {
                            cmd.Parameters.AddWithValue("@UserID", userId);
                            cmd.ExecuteNonQuery();
                        }

                        transaction.Commit();
                        lblMessage.CssClass = "text-success";
                        lblMessage.Text = "User deleted successfully!";
                        LoadUsers(); // Refresh the grid
                    }
                    catch (Exception ex)
                    {
                        transaction.Rollback();
                        lblMessage.CssClass = "text-danger";
                        lblMessage.Text = "Error deleting user: " + ex.Message;
                    }
                }
            }
        }

        protected void btnProductManagement_Click(object sender, EventArgs e)
        {
            Response.Redirect("ProductManagement.aspx");
        }

        private void LoadShippingCost()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT ShippingCost
                    FROM florists 
                    WHERE FloristID = @FloristID", con))
                {
                    cmd.Parameters.AddWithValue("@FloristID", Session["FloristID"]);
                    try
                    {
                        con.Open();
                        object result = cmd.ExecuteScalar();
                        if (result != null && result != DBNull.Value)
                        {
                            txtShippingCost.Text = Convert.ToDecimal(result).ToString("F2");
                        }
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error loading shipping cost: " + ex.Message;
                    }
                }
            }
        }

        protected void btnUpdateShipping_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtShippingCost.Text))
            {
                lblMessage.Text = "Please enter a shipping cost.";
                return;
            }

            float shippingCost;
            if (!float.TryParse(txtShippingCost.Text, out shippingCost) || shippingCost < 0)
            {
                lblMessage.Text = "Please enter a valid shipping cost.";
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("sp_UpdateFloristShippingPrice", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@FloristID", Session["FloristID"]);
                    cmd.Parameters.AddWithValue("@NewShippingCost", shippingCost);

                    try
                    {
                        con.Open();
                        string statusMessage = (string)cmd.ExecuteScalar();
                        if (statusMessage == "Florist shipping cost updated successfully.")
                        {
                            lblMessage.CssClass = "text-success";
                            lblMessage.Text = statusMessage;
                        }
                        else
                        {
                            lblMessage.CssClass = "text-danger";
                            lblMessage.Text = statusMessage;
                        }
                    }
                    catch (Exception ex)
                    {
                        lblMessage.CssClass = "text-danger";
                        lblMessage.Text = "Error updating shipping cost: " + ex.Message;
                    }
                }
            }
        }
    }
}