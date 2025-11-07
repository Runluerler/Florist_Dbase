using System;
using System.Data.SqlClient;
using System.Configuration;

namespace FloristApp
{
    public partial class EditProduct : System.Web.UI.Page
    {
        private int productId;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!int.TryParse(Request.QueryString["productId"], out productId))
            {
                Response.Redirect("ProductManagement.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadProductDetails();
            }
        }

        private void LoadProductDetails()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT Name, Description, Category, SalePrice, TotalUnitsAvailable
                    FROM Products
                    WHERE ProductID = @ProductID", con))
                {
                    cmd.Parameters.AddWithValue("@ProductID", productId);

                    try
                    {
                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                txtName.Text = reader["Name"].ToString();
                                txtDescription.Text = reader["Description"].ToString();
                                txtCategory.Text = reader["Category"].ToString();
                                txtSalePrice.Text = Convert.ToDecimal(reader["SalePrice"]).ToString("0.00");
                                txtStock.Text = reader["TotalUnitsAvailable"].ToString();
                            }
                            else
                            {
                                Response.Redirect("ProductManagement.aspx");
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error loading product details: " + ex.Message;
                    }
                }
            }
        }

        protected void btnUpdateProduct_Click(object sender, EventArgs e)
        {
            if (!ValidateInput())
                return;

            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    UPDATE Products 
                    SET Name = @Name,
                        Description = @Description,
                        Category = @Category,
                        SalePrice = @SalePrice,
                        TotalUnitsAvailable = @Stock
                    WHERE ProductID = @ProductID", con))
                {
                    cmd.Parameters.AddWithValue("@ProductID", productId);
                    cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());
                    cmd.Parameters.AddWithValue("@Category", txtCategory.Text.Trim());
                    cmd.Parameters.AddWithValue("@SalePrice", decimal.Parse(txtSalePrice.Text));
                    cmd.Parameters.AddWithValue("@Stock", int.Parse(txtStock.Text));

                    try
                    {
                        con.Open();
                        cmd.ExecuteNonQuery();
                        Response.Redirect("ProductManagement.aspx");
                    }
                    catch (Exception ex)
                    {
                        lblMessage.CssClass = "text-danger";
                        lblMessage.Text = "Error updating product: " + ex.Message;
                    }
                }
            }
        }

        private bool ValidateInput()
        {
            if (string.IsNullOrEmpty(txtName.Text.Trim()))
            {
                lblMessage.Text = "Please enter a product name.";
                return false;
            }

            if (string.IsNullOrEmpty(txtCategory.Text.Trim()))
            {
                lblMessage.Text = "Please enter a category.";
                return false;
            }

            decimal salePrice;
            if (!decimal.TryParse(txtSalePrice.Text, out salePrice) || salePrice < 0)
            {
                lblMessage.Text = "Please enter a valid sale price.";
                return false;
            }

            int stock;
            if (!int.TryParse(txtStock.Text, out stock) || stock < 0)
            {
                lblMessage.Text = "Please enter a valid stock amount.";
                return false;
            }

            return true;
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("ProductManagement.aspx");
        }
    }
}