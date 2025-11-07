using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace FloristApp
{
    public partial class OrderConfirmation : System.Web.UI.Page
    {
        private int orderId;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["orderId"] != null && int.TryParse(Request.QueryString["orderId"], out orderId))
                {
                    LoadOrderDetails();
                }
                else
                {
                    lblMessage.Text = "Invalid order ID.";
                    DisableControls();
                }
            }
        }

        private void LoadOrderDetails()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT o.OrderID, o.CreationDateTime, o.ShippingCost, o.TotalPrice,
                           f.Name as FloristName
                    FROM Orders o
                    INNER JOIN florists f ON o.FloristID = f.FloristID
                    WHERE o.OrderID = @OrderID", con))
                {
                    cmd.Parameters.AddWithValue("@OrderID", orderId);

                    try
                    {
                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                lblOrderId.Text = reader["OrderID"].ToString();
                                lblOrderDate.Text = Convert.ToDateTime(reader["CreationDateTime"]).ToString("MM/dd/yyyy HH:mm");
                                lblFloristName.Text = reader["FloristName"].ToString();
                                lblShippingCost.Text = $"€{Convert.ToSingle(reader["ShippingCost"]):F2}";
                                float totalPrice = Convert.ToSingle(reader["TotalPrice"]);
                                float shippingCost = Convert.ToSingle(reader["ShippingCost"]);
                                lblSubtotal.Text = $"€{(totalPrice - shippingCost):F2}";
                                lblTotalCost.Text = $"€{totalPrice:F2}";
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error loading order details: " + ex.Message;
                        DisableControls();
                        return;
                    }
                }

                // Load order details
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT p.Name as ProductName, od.ProductQuantity as Quantity,
                           p.SalePrice as Price, od.TotalProductPrice as TotalPrice
                    FROM OrderDetails od
                    INNER JOIN Products p ON od.ProductID = p.ProductID
                    WHERE od.OrderID = @OrderID", con))
                {
                    cmd.Parameters.AddWithValue("@OrderID", orderId);

                    try
                    {
                        DataTable dt = new DataTable();
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            da.Fill(dt);
                        }
                        gvOrderDetails.DataSource = dt;
                        gvOrderDetails.DataBind();
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error loading order items: " + ex.Message;
                        DisableControls();
                    }
                }
            }
        }

        protected void btnConfirmOrder_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(lblOrderId.Text))
            {
                lblMessage.Text = "Invalid order ID.";
                return;
            }

            orderId = Convert.ToInt32(lblOrderId.Text);
            string packagingType = rblPackagingType.SelectedValue;

            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    UPDATE Orders 
                    SET PackagingType = @PackagingType,
                        PaymentStatus = 'Completed',
                        OrderStatus = 'InPreparation',
                        AcceptanceDateTime = @AcceptanceDateTime
                    WHERE OrderID = @OrderID", con))
                {
                    cmd.Parameters.AddWithValue("@PackagingType", packagingType);
                    cmd.Parameters.AddWithValue("@OrderID", orderId);
                    cmd.Parameters.AddWithValue("@AcceptanceDateTime", DateTime.Now);

                    try
                    {
                        con.Open();
                        cmd.ExecuteNonQuery();
                        Response.Redirect("CustomerPage.aspx");
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error updating order: " + ex.Message;
                    }
                }
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("DELETE FROM Orders WHERE OrderID = @OrderID", con))
                {
                    cmd.Parameters.AddWithValue("@OrderID", orderId);

                    try
                    {
                        con.Open();
                        cmd.ExecuteNonQuery();
                        Response.Redirect("CustomerPage.aspx");
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error canceling order: " + ex.Message;
                    }
                }
            }
        }

        private void DisableControls()
        {
            rblPackagingType.Enabled = false;
            btnConfirmOrder.Enabled = false;
            btnCancel.Enabled = false;
        }
    }
}