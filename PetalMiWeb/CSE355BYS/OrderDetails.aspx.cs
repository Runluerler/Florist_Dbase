using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace FloristApp
{
    public partial class OrderDetails : System.Web.UI.Page
    {
        private int floristId;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string orderIdStr = Request.QueryString["orderId"];
                if (!string.IsNullOrEmpty(orderIdStr))
                {
                    int orderId;
                    if (int.TryParse(orderIdStr, out orderId))
                    {
                        LoadOrderDetails(orderId);
                        LoadOrderItems(orderId);
                        CheckExistingRating(orderId);
                        CheckExistingDriverRating(orderId);
                    }
                    else
                    {
                        lblMessage.Text = "Invalid order ID format.";
                    }
                }
                else
                {
                    lblMessage.Text = "Order ID is missing.";
                }
            }
        }

        private void LoadOrderDetails(int orderId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT o.OrderID, o.CreationDateTime, o.FloristID, f.Name as FloristName,
                           o.OrderStatus, o.PaymentStatus, o.PackagingType,
                           o.ShippingCost, o.TotalPrice, o.DeliveryDriverID
                    FROM Orders o
                    INNER JOIN florists f ON o.FloristID = f.FloristID
                    WHERE o.OrderID = @OrderID
                    AND o.CustomerID = @CustomerID", con))
                {
                    cmd.Parameters.AddWithValue("@OrderID", orderId);
                    cmd.Parameters.AddWithValue("@CustomerID", Session["CustomerID"]);

                    try
                    {
                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                floristId = Convert.ToInt32(reader["FloristID"]);
                                if (!reader.IsDBNull(reader.GetOrdinal("DeliveryDriverID")))
                                {
                                    ViewState["DeliveryDriverID"] = Convert.ToInt32(reader["DeliveryDriverID"]);
                                }
                                lblOrderId.Text = reader["OrderID"].ToString();
                                lblOrderDate.Text = Convert.ToDateTime(reader["CreationDateTime"]).ToString("MM/dd/yyyy HH:mm");
                                lblFloristName.Text = reader["FloristName"].ToString();
                                lblOrderStatus.Text = reader["OrderStatus"].ToString();
                                lblPaymentStatus.Text = reader["PaymentStatus"].ToString();
                                lblPackagingType.Text = reader["PackagingType"].ToString();
                                lblShippingCost.Text = $"€{Convert.ToSingle(reader["ShippingCost"]):F2}";
                                lblTotalPrice.Text = $"€{Convert.ToSingle(reader["TotalPrice"]):F2}";

                                // Only show driver rating panel if order is delivered
                                pnlDriverRating.Visible = reader["OrderStatus"].ToString() == "Delivered";
                            }
                            else
                            {
                                lblMessage.Text = "Order not found or access denied.";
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

        private void CheckExistingRating(int orderId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT Rating 
                    FROM FloristRatings 
                    WHERE OrderID = @OrderID", con))
                {
                    cmd.Parameters.AddWithValue("@OrderID", orderId);

                    try
                    {
                        con.Open();
                        object result = cmd.ExecuteScalar();
                        if (result != null)
                        {
                            pnlRating.Visible = false;
                            lblRatingMessage.Text = "You have already rated this order: " + result.ToString() + " stars";
                            lblRatingMessage.CssClass = "text-success mt-2";
                        }
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error checking rating: " + ex.Message;
                    }
                }
            }
        }

        protected void btnSubmitRating_Click(object sender, EventArgs e)
        {
            if (Session["CustomerID"] == null || string.IsNullOrEmpty(lblOrderId.Text))
            {
                lblRatingMessage.Text = "Unable to submit rating. Please try again later.";
                lblRatingMessage.CssClass = "text-danger mt-2";
                return;
            }

            int orderId = Convert.ToInt32(lblOrderId.Text);
            float rating = Convert.ToSingle(ddlRating.SelectedValue);

            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                SqlTransaction transaction = null;
                try
                {
                    con.Open();
                    transaction = con.BeginTransaction();

                    // First verify the floristId exists
                    using (SqlCommand cmdVerify = new SqlCommand(
                        "SELECT FloristID FROM Orders WHERE OrderID = @OrderID", con, transaction))
                    {
                        cmdVerify.Parameters.AddWithValue("@OrderID", orderId);
                        object result = cmdVerify.ExecuteScalar();
                        if (result != null)
                        {
                            floristId = Convert.ToInt32(result);
                        }
                        else
                        {
                            throw new Exception("Order not found.");
                        }
                    }

                    // Insert the rating
                    using (SqlCommand cmd = new SqlCommand(@"
                        INSERT INTO FloristRatings (Rating, FloristID, OrderID)
                        VALUES (@Rating, @FloristID, @OrderID)", con, transaction))
                    {
                        cmd.Parameters.AddWithValue("@Rating", rating);
                        cmd.Parameters.AddWithValue("@FloristID", floristId);
                        cmd.Parameters.AddWithValue("@OrderID", orderId);
                        cmd.ExecuteNonQuery();
                    }

                    // Update the average rating
                    using (SqlCommand cmd = new SqlCommand(@"
                        UPDATE Florists 
                        SET Rating = (
                            SELECT AVG(CAST(Rating AS FLOAT))
                            FROM FloristRatings
                            WHERE FloristID = @FloristID
                        )
                        WHERE FloristID = @FloristID", con, transaction))
                    {
                        cmd.Parameters.AddWithValue("@FloristID", floristId);
                        cmd.ExecuteNonQuery();
                    }

                    transaction.Commit();
                    pnlRating.Visible = false;
                    lblRatingMessage.Text = "Thank you for rating! You gave " + rating + " stars.";
                    lblRatingMessage.CssClass = "text-success mt-2";
                }
                catch (Exception ex)
                {
                    if (transaction != null)
                    {
                        try { transaction.Rollback(); } catch { }
                    }
                    lblRatingMessage.Text = "Error submitting rating: " + ex.Message;
                    lblRatingMessage.CssClass = "text-danger mt-2";
                }
            }
        }

        private void LoadOrderItems(int orderId)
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
                        gvOrderItems.DataSource = cmd.ExecuteReader();
                        gvOrderItems.DataBind();
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error loading order items: " + ex.Message;
                    }
                }
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("CustomerPage.aspx");
        }

        private void CheckExistingDriverRating(int orderId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT Rating 
                    FROM DeliveryDriverRatings 
                    WHERE OrderID = @OrderID", con))
                {
                    cmd.Parameters.AddWithValue("@OrderID", orderId);

                    try
                    {
                        con.Open();
                        object result = cmd.ExecuteScalar();
                        if (result != null)
                        {
                            pnlDriverRating.Visible = false;
                            lblDriverRatingMessage.Text = "You have already rated this delivery driver: " + result.ToString() + " stars";
                            lblDriverRatingMessage.CssClass = "text-success mt-2";
                        }
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error checking driver rating: " + ex.Message;
                    }
                }
            }
        }

        protected void btnSubmitDriverRating_Click(object sender, EventArgs e)
        {
            if (Session["CustomerID"] == null || string.IsNullOrEmpty(lblOrderId.Text) || ViewState["DeliveryDriverID"] == null)
            {
                lblDriverRatingMessage.Text = "Unable to submit rating. Please try again later.";
                lblDriverRatingMessage.CssClass = "text-danger mt-2";
                return;
            }

            int orderId = Convert.ToInt32(lblOrderId.Text);
            int deliveryDriverId = Convert.ToInt32(ViewState["DeliveryDriverID"]);
            float rating = Convert.ToSingle(ddlDriverRating.SelectedValue);

            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                SqlTransaction transaction = null;
                try
                {
                    con.Open();
                    transaction = con.BeginTransaction();

                    // Insert the rating
                    using (SqlCommand cmd = new SqlCommand(@"
                        INSERT INTO DeliveryDriverRatings (Rating, DeliveryDriverID, OrderID)
                        VALUES (@Rating, @DeliveryDriverID, @OrderID)", con, transaction))
                    {
                        cmd.Parameters.AddWithValue("@Rating", rating);
                        cmd.Parameters.AddWithValue("@DeliveryDriverID", deliveryDriverId);
                        cmd.Parameters.AddWithValue("@OrderID", orderId);
                        cmd.ExecuteNonQuery();
                    }

                    // Update the average rating
                    using (SqlCommand cmd = new SqlCommand(@"
                        UPDATE DeliveryDrivers 
                        SET Rating = (
                            SELECT AVG(CAST(Rating AS FLOAT))
                            FROM DeliveryDriverRatings
                            WHERE DeliveryDriverID = @DeliveryDriverID
                        )
                        WHERE DeliveryDriverID = @DeliveryDriverID", con, transaction))
                    {
                        cmd.Parameters.AddWithValue("@DeliveryDriverID", deliveryDriverId);
                        cmd.ExecuteNonQuery();
                    }

                    transaction.Commit();
                    pnlDriverRating.Visible = false;
                    lblDriverRatingMessage.Text = "Thank you for rating the delivery driver! You gave " + rating + " stars.";
                    lblDriverRatingMessage.CssClass = "text-success mt-2";
                }
                catch (Exception ex)
                {
                    if (transaction != null)
                    {
                        try { transaction.Rollback(); } catch { }
                    }
                    lblDriverRatingMessage.Text = "Error submitting rating: " + ex.Message;
                    lblDriverRatingMessage.CssClass = "text-danger mt-2";
                }
            }
        }
    }
}