using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace FloristApp
{
    public partial class DeliveryOrderDetails : System.Web.UI.Page
    {
        private int orderId;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!int.TryParse(Request.QueryString["orderId"], out orderId))
            {
                Response.Redirect("DeliveryDriverPage.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadOrderDetails();
                LoadOrderProducts();
            }
        }

        private void LoadOrderDetails()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT o.OrderID, o.CreationDateTime, o.OrderStatus, o.TotalPrice,
                           CONCAT(u.FirstName, ' ', u.LastName) as CustomerName,
                           u.PhoneNumber, f.Name as FloristName, o.PackagingType
                    FROM Orders o
                    INNER JOIN florists f ON o.FloristID = f.FloristID
                    INNER JOIN Customers c ON o.CustomerID = c.CustomerID
                    INNER JOIN Users u ON c.UserID = u.UserID
                    INNER JOIN deliveryDrivers d ON o.DeliveryDriverID = d.DeliveryDriverID
                    INNER JOIN Users du ON d.UserID = du.UserID
                    WHERE o.OrderID = @OrderID AND du.UserID = @UserID", con))
                {
                    cmd.Parameters.AddWithValue("@OrderID", orderId);
                    cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                    try
                    {
                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                lblOrderId.Text = reader["OrderID"].ToString();
                                lblOrderDate.Text = Convert.ToDateTime(reader["CreationDateTime"]).ToString("g");
                                lblOrderStatus.Text = reader["OrderStatus"].ToString();
                                lblTotalPrice.Text = Convert.ToDecimal(reader["TotalPrice"]).ToString("C");
                                lblCustomerName.Text = reader["CustomerName"].ToString();
                                lblPhoneNumber.Text = reader["PhoneNumber"].ToString();
                                lblFloristName.Text = reader["FloristName"].ToString();
                                lblPackagingType.Text = reader["PackagingType"].ToString();

                                string orderStatus = reader["OrderStatus"].ToString();
                                if (orderStatus == "InPreparation" || orderStatus == "OnTheWay")
                                {
                                    btnUpdateStatus.Visible = true;
                                    btnUpdateStatus.Text = orderStatus == "InPreparation" ? "Confirm Delivery" : "Mark as Delivered";
                                }
                            }
                            else
                            {
                                Response.Redirect("DeliveryDriverPage.aspx");
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error loading order details: " + ex.Message;
                    }
                }
            }
        }

        private void LoadOrderProducts()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT p.Name as ProductName, od.ProductQuantity,
                           p.SalePrice as UnitPrice, od.TotalProductPrice
                    FROM OrderDetails od
                    INNER JOIN Products p ON od.ProductID = p.ProductID
                    WHERE od.OrderID = @OrderID", con))
                {
                    cmd.Parameters.AddWithValue("@OrderID", orderId);

                    try
                    {
                        con.Open();
                        gvOrderProducts.DataSource = cmd.ExecuteReader();
                        gvOrderProducts.DataBind();
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error loading order products: " + ex.Message;
                    }
                }
            }
        }

        protected void btnUpdateStatus_Click(object sender, EventArgs e)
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
                        LoadOrderDetails(); // Refresh the details
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error updating order status: " + ex.Message;
                    }
                }
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("DeliveryDriverPage.aspx");
        }
    }
}