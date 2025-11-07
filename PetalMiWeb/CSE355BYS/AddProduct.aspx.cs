using System;
using System.Data.SqlClient;
using System.Configuration;

namespace FloristApp
{
    public partial class AddProduct : System.Web.UI.Page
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
                LoadSuppliers();
            }
        }

        private void LoadSuppliers()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT supplierID, name 
                    FROM suppliers 
                    ORDER BY name", con))
                {
                    try
                    {
                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                ddlSupplier.Items.Add(new System.Web.UI.WebControls.ListItem(
                                    reader["name"].ToString(),
                                    reader["supplierID"].ToString()
                                ));
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error loading suppliers: " + ex.Message;
                    }
                }
            }
        }

        protected void btnCreateProduct_Click(object sender, EventArgs e)
        {
            if (!ValidateInput())
                return;

            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    INSERT INTO Products (
                        Name, Description, Category, PurchasePrice, SalePrice, 
                        TotalUnitsAvailable, FloristID, SupplierID
                    )
                    VALUES (
                        @Name, @Description, @Category, @PurchasePrice, @SalePrice, 
                        @Stock, @FloristID, @SupplierID
                    )", con))
                {
                    cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());
                    cmd.Parameters.AddWithValue("@Category", txtCategory.Text.Trim());
                    cmd.Parameters.AddWithValue("@PurchasePrice", decimal.Parse(txtPurchasePrice.Text));
                    cmd.Parameters.AddWithValue("@SalePrice", decimal.Parse(txtSalePrice.Text));
                    cmd.Parameters.AddWithValue("@Stock", int.Parse(txtStock.Text));
                    cmd.Parameters.AddWithValue("@FloristID", Session["FloristID"]);
                    cmd.Parameters.AddWithValue("@SupplierID", int.Parse(ddlSupplier.SelectedValue));

                    try
                    {
                        con.Open();
                        cmd.ExecuteNonQuery();
                        Response.Redirect("ProductManagement.aspx");
                    }
                    catch (Exception ex)
                    {
                        lblMessage.CssClass = "text-danger";
                        lblMessage.Text = "Error creating product: " + ex.Message;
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

            if (string.IsNullOrEmpty(ddlSupplier.SelectedValue))
            {
                lblMessage.Text = "Please select a supplier.";
                return false;
            }

            decimal purchasePrice;
            if (!decimal.TryParse(txtPurchasePrice.Text, out purchasePrice) || purchasePrice < 0)
            {
                lblMessage.Text = "Please enter a valid purchase price.";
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