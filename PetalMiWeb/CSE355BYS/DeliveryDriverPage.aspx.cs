using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace FloristApp
{
    public partial class DeliveryDriverPage : System.Web.UI.Page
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

                LoadUserProfile();
                LoadAssignedOrders();
            }
        }

        private void LoadUserProfile()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT u.FirstName, u.LastName, u.Email, u.PhoneNumber, u.Nickname
                    FROM Users u
                    INNER JOIN deliveryDrivers d ON u.UserID = d.UserID
                    WHERE u.UserID = @UserID", con))
                {
                    cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                    try
                    {
                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                txtFirstName.Text = reader["FirstName"].ToString();
                                txtLastName.Text = reader["LastName"].ToString();
                                txtEmail.Text = reader["Email"].ToString();
                                txtPhoneNumber.Text = reader["PhoneNumber"].ToString();
                                txtNickname.Text = reader["Nickname"].ToString();
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        lblProfileMessage.Text = "Error loading profile: " + ex.Message;
                    }
                }
            }
        }

        protected void btnUpdateProfile_Click(object sender, EventArgs e)
        {
            if (!ValidatePhoneNumber(txtPhoneNumber.Text))
            {
                lblProfileMessage.Text = "Phone number must start with '+' and have between 10 and 15 digits.";
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    UPDATE Users 
                    SET FirstName = @FirstName,
                        LastName = @LastName,
                        Email = @Email,
                        PhoneNumber = @PhoneNumber,
                        Nickname = @Nickname
                    WHERE UserID = @UserID", con))
                {
                    cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);
                    cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text.Trim());
                    cmd.Parameters.AddWithValue("@LastName", txtLastName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@PhoneNumber", txtPhoneNumber.Text.Trim());
                    cmd.Parameters.AddWithValue("@Nickname", txtNickname.Text.Trim());

                    try
                    {
                        con.Open();
                        cmd.ExecuteNonQuery();
                        lblProfileMessage.Text = "Profile updated successfully!";
                        lblProfileMessage.CssClass = "text-success";
                    }
                    catch (Exception ex)
                    {
                        lblProfileMessage.Text = "Error updating profile: " + ex.Message;
                        lblProfileMessage.CssClass = "text-danger";
                    }
                }
            }
        }

        private bool ValidatePhoneNumber(string phoneNumber)
        {
            return !string.IsNullOrEmpty(phoneNumber) &&
                   phoneNumber.StartsWith("+") &&
                   phoneNumber.Length >= 10 &&
                   phoneNumber.Length <= 15;
        }

        private void LoadAssignedOrders()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT o.OrderID, o.CreationDateTime, f.Name as FloristName,
                           CONCAT(u.FirstName, ' ', u.LastName) as CustomerName,
                           u.PhoneNumber as DeliveryAddress,
                           o.TotalPrice, o.OrderStatus
                    FROM Orders o
                    INNER JOIN florists f ON o.FloristID = f.FloristID
                    INNER JOIN Customers c ON o.CustomerID = c.CustomerID
                    INNER JOIN Users u ON c.UserID = u.UserID
                    INNER JOIN deliveryDrivers d ON o.DeliveryDriverID = d.DeliveryDriverID
                    INNER JOIN Users du ON d.UserID = du.UserID
                    WHERE du.UserID = @UserID
                    ORDER BY o.CreationDateTime DESC", con))
                {
                    cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                    try
                    {
                        con.Open();
                        gvOrders.DataSource = cmd.ExecuteReader();
                        gvOrders.DataBind();
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error loading orders: " + ex.Message;
                    }
                }
            }
        }

        protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int orderId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ViewDetails")
            {
                Response.Redirect($"DeliveryOrderDetails.aspx?orderId={orderId}");
            }
            else if (e.CommandName == "UpdateStatus")
            {
                UpdateOrderStatus(orderId);
            }
        }

        private void UpdateOrderStatus(int orderId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    UPDATE Orders 
                    SET OrderStatus = 'Delivered',
                        ShippingDateTime = @Now
                    WHERE OrderID = @OrderID", con))
                {
                    cmd.Parameters.AddWithValue("@OrderID", orderId);
                    cmd.Parameters.AddWithValue("@Now", DateTime.Now);

                    try
                    {
                        con.Open();
                        cmd.ExecuteNonQuery();
                        LoadAssignedOrders(); // Refresh the grid
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error updating order status: " + ex.Message;
                    }
                }
            }
        }

        protected string GetStatusButtonText(string currentStatus)
        {
            switch (currentStatus)
            {
                case "InPreparation":
                    return "Confirm Delivery";
                case "OnTheWay":
                    return "Mark as Delivered";
                default:
                    return "";
            }
        }

        protected bool IsStatusUpdateAllowed(string currentStatus)
        {
            return currentStatus == "InPreparation" || currentStatus == "OnTheWay";
        }
    }
}