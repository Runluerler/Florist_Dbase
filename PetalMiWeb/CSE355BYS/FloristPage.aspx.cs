using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;
using System.Collections.Generic;
using System.Linq;

namespace FloristApp
{
    public partial class FloristPage : System.Web.UI.Page
    {
        private int floristId;
        private List<OrderDetail> ShoppingCart
        {
            get
            {
                if (Session["ShoppingCart"] == null)
                    Session["ShoppingCart"] = new List<OrderDetail>();
                return (List<OrderDetail>)Session["ShoppingCart"];
            }
            set
            {
                Session["ShoppingCart"] = value;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["FloristID"] != null)
                {
                    floristId = Convert.ToInt32(Session["FloristID"]);
                    LoadFloristDetails();
                    LoadFloristProducts();
                    UpdateCartDisplay();
                }
                else
                {
                    lblMessage.Text = "Invalid florist selection.";
                    Response.Redirect("CustomerPage.aspx");
                }
            }
        }

        private void LoadFloristDetails()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"SELECT 
                    name, description, email, websiteAddress, description,
                    openingHour, closingHour, postalAddress, phoneNumber,
                    shippingCost, averageServiceTime, status, rating, photo
                    FROM florists 
                    WHERE floristID = @FloristID", con))
                {
                    cmd.Parameters.AddWithValue("@FloristID", floristId);

                    try
                    {
                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                lblFloristName.Text = reader["name"].ToString();
                                lblDescription.Text = reader["description"].ToString();
                                lblStatus.Text = reader["status"].ToString();
                                lblRating.Text = string.Format("{0:F1}", reader["rating"]);
                                lblHours.Text = string.Format("{0:hh\\:mm} - {1:hh\\:mm}",
                                    reader["openingHour"], reader["closingHour"]);
                                lblAddress.Text = reader["postalAddress"].ToString();
                                lblPhone.Text = reader["phoneNumber"].ToString();
                                lnkWebsite.Text = reader["websiteAddress"].ToString();
                                lnkWebsite.NavigateUrl = reader["websiteAddress"].ToString();
                                lblShippingCost.Text = string.Format("{0:C}", reader["shippingCost"]);
                                lblServiceTime.Text = reader["averageServiceTime"].ToString();

                                string photoUrl = reader["photo"].ToString();
                                imgFlorist.ImageUrl = string.IsNullOrEmpty(photoUrl) ?
                                    "photos/florists/default-florist.png" : photoUrl;
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error loading florist details: " + ex.Message;
                    }
                }
            }
        }

        private void LoadFloristProducts()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"SELECT 
                    ProductID,
                    Name,
                    Description,
                    Category,
                    SalePrice as Price,
                    TotalUnitsAvailable as Stock,
                    Photo
                    FROM products 
                    WHERE FloristID = @FloristID 
                    AND (TotalUnitsAvailable > 0 OR TotalUnitsAvailable IS NULL)
                    ORDER BY Category, Priority DESC, Name", con))
                {
                    cmd.Parameters.AddWithValue("@FloristID", floristId);

                    try
                    {
                        con.Open();
                        gvProducts.DataSource = cmd.ExecuteReader();
                        gvProducts.DataBind();
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error loading products: " + ex.Message;
                    }
                }
            }
        }

        protected void gvProducts_SelectedIndexChanged(object sender, EventArgs e)
        {
            string productId = gvProducts.SelectedDataKey.Value.ToString();
            Response.Redirect($"OrderProduct.aspx?floristId={floristId}&productId={productId}");
        }

        protected void gvProducts_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "AddToCart")
            {
                int index = Convert.ToInt32(e.CommandArgument);
                GridViewRow row = gvProducts.Rows[index];

                int productId = Convert.ToInt32(gvProducts.DataKeys[index].Value);
                TextBox txtQuantity = (TextBox)row.FindControl("txtQuantity");
                int quantity = Convert.ToInt32(txtQuantity.Text);

                // Get product details from database
                string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(@"SELECT Name, SalePrice FROM products WHERE ProductID = @ProductID", con))
                    {
                        cmd.Parameters.AddWithValue("@ProductID", productId);
                        try
                        {
                            con.Open();
                            using (SqlDataReader reader = cmd.ExecuteReader())
                            {
                                if (reader.Read())
                                {
                                    float price = Convert.ToSingle(reader["SalePrice"]);

                                    // Add to cart
                                    var cartItem = ShoppingCart.FirstOrDefault(x => x.ProductID == productId);
                                    if (cartItem != null)
                                    {
                                        cartItem.ProductQuantity += quantity;
                                        cartItem.TotalProductPrice = cartItem.ProductQuantity * price;
                                    }
                                    else
                                    {
                                        ShoppingCart.Add(new OrderDetail
                                        {
                                            ProductID = productId,
                                            ProductQuantity = quantity,
                                            TotalProductPrice = quantity * price
                                        });
                                    }

                                    UpdateCartDisplay();
                                    lblMessage.ForeColor = System.Drawing.Color.Green;
                                    lblMessage.Text = "Product added to cart successfully!";
                                }
                            }
                        }
                        catch (Exception ex)
                        {
                            lblMessage.ForeColor = System.Drawing.Color.Red;
                            lblMessage.Text = "Error adding product to cart: " + ex.Message;
                        }
                    }
                }
            }
        }

        private void UpdateCartDisplay()
        {
            if (ShoppingCart.Any())
            {
                pnlCart.Visible = true;

                var cartDisplay = new List<dynamic>();
                string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();
                    foreach (var item in ShoppingCart)
                    {
                        using (SqlCommand cmd = new SqlCommand("SELECT Name, SalePrice FROM products WHERE ProductID = @ProductID", con))
                        {
                            cmd.Parameters.AddWithValue("@ProductID", item.ProductID);
                            using (var reader = cmd.ExecuteReader())
                            {
                                if (reader.Read())
                                {
                                    cartDisplay.Add(new
                                    {
                                        ProductName = reader["Name"].ToString(),
                                        Quantity = item.ProductQuantity,
                                        Price = Convert.ToSingle(reader["SalePrice"]),
                                        TotalPrice = item.TotalProductPrice
                                    });
                                }
                            }
                        }
                    }
                }

                gvCart.DataSource = cartDisplay;
                gvCart.DataBind();

                float total = ShoppingCart.Sum(item => item.TotalProductPrice ?? 0);
                lblTotal.Text = $"Total: €{total:F2}";
            }
            else
            {
                pnlCart.Visible = false;
            }
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            if (!ShoppingCart.Any())
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Your cart is empty!";
                return;
            }

            try
            {
                int customerId = GetCustomerId();
                int orderId = CreateOrder(customerId);
                CreateOrderDetails(orderId);

                // Clear cart and redirect to order confirmation
                ShoppingCart.Clear();
                Response.Redirect($"OrderConfirmation.aspx?orderId={orderId}");
            }
            catch (Exception ex)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Error creating order: " + ex.Message;
            }
        }

        private int CreateOrder(int customerId)
        {
            if (Session["FloristID"] == null)
            {
                throw new Exception("Invalid florist selection.");
            }
            floristId = Convert.ToInt32(Session["FloristID"]);

            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                SqlTransaction transaction = con.BeginTransaction();

                try
                {
                    // Get the shipping cost from florists table
                    float shippingCost = 0;
                    float subtotal = ShoppingCart.Sum(item => item.TotalProductPrice ?? 0);

                    // Only get shipping cost if subtotal is less than or equal to 20
                    if (subtotal <= 20)
                    {
                        using (SqlCommand cmdShipping = new SqlCommand("SELECT ShippingCost FROM florists WHERE FloristID = @FloristID", con, transaction))
                        {
                            cmdShipping.Parameters.AddWithValue("@FloristID", floristId);
                            object result = cmdShipping.ExecuteScalar();
                            if (result != null && result != DBNull.Value)
                            {
                                shippingCost = Convert.ToSingle(result);
                            }
                        }
                    }

                    // Find an available delivery driver
                    int? deliveryDriverId = null;
                    using (SqlCommand cmdDriver = new SqlCommand(@"
                        SELECT TOP 1 deliveryDriverID 
                        FROM (
                            SELECT deliveryDriverID, 1 as Priority 
                            FROM deliveryDrivers 
                            WHERE status = 'Available'
                            UNION ALL
                            SELECT deliveryDriverID, 2 as Priority
                            FROM deliveryDrivers 
                            WHERE status = 'On Delivery'
                        ) AS Drivers
                        ORDER BY Priority ASC", con, transaction))
                    {
                        object driverId = cmdDriver.ExecuteScalar();
                        if (driverId != null)
                        {
                            deliveryDriverId = Convert.ToInt32(driverId);

                            // Update driver status to 'On Delivery'
                            using (SqlCommand cmdUpdateStatus = new SqlCommand(@"
                                UPDATE deliveryDrivers 
                                SET status = 'On Delivery'
                                WHERE deliveryDriverID = @DeliveryDriverID", con, transaction))
                            {
                                cmdUpdateStatus.Parameters.AddWithValue("@DeliveryDriverID", deliveryDriverId);
                                cmdUpdateStatus.ExecuteNonQuery();
                            }
                        }
                    }

                    // Create the order
                    int orderId;
                    using (SqlCommand cmd = new SqlCommand(@"
                        INSERT INTO Orders (
                            CreationDateTime,
                            AcceptanceDateTime,
                            ShippingDateTime,
                            ShippingCost,
                            TotalPrice,
                            OrderStatus,
                            PaymentStatus,
                            PackagingType,
                            IssueMessage,
                            CustomerID,
                            FloristID,
                            DeliveryDriverID
                        ) 
                        VALUES (
                            @CreationDateTime,
                            NULL,
                            NULL,
                            @ShippingCost,
                            @TotalPrice,
                            'Pending',
                            'Pending',
                            'Standard',
                            NULL,
                            @CustomerID,
                            @FloristID,
                            @DeliveryDriverID
                        );
                        SELECT SCOPE_IDENTITY();", con, transaction))
                    {
                        float totalPrice = subtotal + shippingCost;

                        cmd.Parameters.AddWithValue("@CreationDateTime", DateTime.Now);
                        cmd.Parameters.AddWithValue("@ShippingCost", shippingCost);
                        cmd.Parameters.AddWithValue("@TotalPrice", totalPrice);
                        cmd.Parameters.AddWithValue("@CustomerID", customerId);
                        cmd.Parameters.AddWithValue("@FloristID", floristId);
                        cmd.Parameters.AddWithValue("@DeliveryDriverID", (object)deliveryDriverId ?? DBNull.Value);

                        orderId = Convert.ToInt32(cmd.ExecuteScalar());
                    }

                    transaction.Commit();
                    return orderId;
                }
                catch (Exception)
                {
                    transaction.Rollback();
                    throw;
                }
            }
        }

        private void CreateOrderDetails(int orderId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                foreach (var item in ShoppingCart)
                {
                    using (SqlCommand cmd = new SqlCommand(@"
                        INSERT INTO OrderDetails (
                            OrderID, ProductID, ProductQuantity, TotalProductPrice
                        ) 
                        VALUES (
                            @OrderID, @ProductID, @ProductQuantity, @TotalProductPrice
                        )", con))
                    {
                        cmd.Parameters.AddWithValue("@OrderID", orderId);
                        cmd.Parameters.AddWithValue("@ProductID", item.ProductID);
                        cmd.Parameters.AddWithValue("@ProductQuantity", item.ProductQuantity);
                        cmd.Parameters.AddWithValue("@TotalProductPrice", item.TotalProductPrice);
                        cmd.ExecuteNonQuery();
                    }
                }
            }
        }

        private int GetCustomerId()
        {
            // You'll need to implement this based on your authentication system
            // For now, we'll throw an error if user is not logged in
            if (Session["CustomerID"] == null)
                throw new Exception("Please log in to place an order.");

            return Convert.ToInt32(Session["CustomerID"]);
        }
    }
}