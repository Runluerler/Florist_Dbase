using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace FloristApp
{
    public partial class CustomerPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadFloristShops();
                LoadUserProfile();
                LoadOrders();
            }
        }

        private void LoadUserProfile()
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("default.aspx");
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT FirstName, LastName, Email, PhoneNumber, Nickname
                    FROM Users 
                    WHERE UserID = @UserID", con))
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
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!txtPhoneNumber.Text.StartsWith("+") || txtPhoneNumber.Text.Length < 10 || txtPhoneNumber.Text.Length > 15)
            {
                lblProfileMessage.Text = "Phone number must start with '+' and be between 10 and 15 characters long!";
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
                    cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text);
                    cmd.Parameters.AddWithValue("@LastName", txtLastName.Text);
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                    cmd.Parameters.AddWithValue("@PhoneNumber", txtPhoneNumber.Text);
                    cmd.Parameters.AddWithValue("@Nickname", txtNickname.Text);
                    cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                    try
                    {
                        con.Open();
                        cmd.ExecuteNonQuery();
                        lblProfileMessage.Text = "Profile updated successfully!";
                        lblProfileMessage.ForeColor = System.Drawing.Color.Green;
                    }
                    catch (SqlException ex)
                    {
                        lblProfileMessage.ForeColor = System.Drawing.Color.Red;
                        if (ex.Message.Contains("UNIQUE KEY"))
                        {
                            if (ex.Message.Contains("Email"))
                                lblProfileMessage.Text = "This email is already registered.";
                            else if (ex.Message.Contains("PhoneNumber"))
                                lblProfileMessage.Text = "This phone number is already registered.";
                            else if (ex.Message.Contains("Nickname"))
                                lblProfileMessage.Text = "This nickname is already taken.";
                            else
                                lblProfileMessage.Text = "Update failed: " + ex.Message;
                        }
                        else
                        {
                            lblProfileMessage.Text = "Update failed: " + ex.Message;
                        }
                    }
                    catch (Exception ex)
                    {
                        lblProfileMessage.ForeColor = System.Drawing.Color.Red;
                        lblProfileMessage.Text = "Update failed: " + ex.Message;
                    }
                }
            }
        }

        private void LoadFloristShops()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"SELECT 
                    floristID,
                    name,
                    description,
                    postalAddress,
                    phoneNumber,
                    status,
                    CAST(rating AS DECIMAL(3,1)) as rating,
                    CONVERT(varchar(5), openingHour, 108) as openingHour,
                    CONVERT(varchar(5), closingHour, 108) as closingHour,
                    CAST(shippingCost AS DECIMAL(10,2)) as shippingCost
                    FROM florists 
                    ORDER BY rating DESC", con))
                {
                    try
                    {
                        con.Open();
                        gvFloristShops.DataSource = cmd.ExecuteReader();
                        gvFloristShops.DataBind();
                    }
                    catch (Exception ex)
                    {
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                        lblMessage.Text = "Error loading florist shops: " + ex.Message;
                    }
                }
            }
        }

        protected void gvFloristShops_SelectedIndexChanged(object sender, EventArgs e)
        {
            int floristId = Convert.ToInt32(gvFloristShops.SelectedDataKey.Value);
            Session["FloristID"] = floristId;
            Response.Redirect($"FloristPage.aspx?floristId={floristId}");
        }

        private void LoadOrders()
        {
            if (Session["CustomerID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT o.OrderID, o.CreationDateTime, f.Name as FloristName,
                           o.TotalPrice, o.OrderStatus, o.PaymentStatus
                    FROM Orders o
                    INNER JOIN florists f ON o.FloristID = f.FloristID
                    WHERE o.CustomerID = @CustomerID
                    ORDER BY o.CreationDateTime DESC", con))
                {
                    cmd.Parameters.AddWithValue("@CustomerID", Session["CustomerID"]);

                    try
                    {
                        con.Open();
                        gvOrders.DataSource = cmd.ExecuteReader();
                        gvOrders.DataBind();
                    }
                    catch (Exception ex)
                    {
                        lblOrderMessage.Text = "Error loading orders: " + ex.Message;
                    }
                }
            }
        }

        protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewDetails")
            {
                int orderId = Convert.ToInt32(e.CommandArgument);
                Response.Redirect($"OrderDetails.aspx?orderId={orderId}");
            }
        }
    }
}