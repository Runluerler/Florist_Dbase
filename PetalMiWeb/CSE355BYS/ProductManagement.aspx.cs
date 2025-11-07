using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace FloristApp
{
    public partial class ProductManagement : System.Web.UI.Page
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

                LoadProducts();
            }
        }

        private void LoadProducts()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT ProductID, Name, Description, Category, SalePrice, TotalUnitsAvailable
                    FROM Products
                    WHERE FloristID = @FloristID
                    ORDER BY Category, Name", con))
                {
                    cmd.Parameters.AddWithValue("@FloristID", Session["FloristID"]);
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

        protected void btnAddProduct_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddProduct.aspx");
        }

        protected void gvProducts_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int productId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditProduct")
            {
                Response.Redirect($"EditProduct.aspx?productId={productId}");
            }
            else if (e.CommandName == "DeleteProduct")
            {
                DeleteProduct(productId);
            }
        }

        private void DeleteProduct(int productId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("sp_DeleteProduct", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@ProductName", GetProductName(productId));
                    cmd.Parameters.AddWithValue("@FloristID", Session["FloristID"]);

                    try
                    {
                        con.Open();
                        string statusMessage = (string)cmd.ExecuteScalar();
                        if (statusMessage.Contains("successfully"))
                        {
                            lblMessage.CssClass = "text-success";
                            LoadProducts(); // Refresh the grid
                        }
                        else
                        {
                            lblMessage.CssClass = "text-danger";
                        }
                        lblMessage.Text = statusMessage;
                    }
                    catch (Exception ex)
                    {
                        lblMessage.CssClass = "text-danger";
                        lblMessage.Text = "Error deleting product: " + ex.Message;
                    }
                }
            }
        }

        private string GetProductName(int productId)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand("SELECT Name FROM Products WHERE ProductID = @ProductID", con))
                {
                    cmd.Parameters.AddWithValue("@ProductID", productId);
                    try
                    {
                        con.Open();
                        object result = cmd.ExecuteScalar();
                        return result != null ? result.ToString() : string.Empty;
                    }
                    catch
                    {
                        return string.Empty;
                    }
                }
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("FloristStaffPage.aspx");
        }
    }
}