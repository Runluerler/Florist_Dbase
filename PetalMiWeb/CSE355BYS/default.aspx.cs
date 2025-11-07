using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Linq;
using static System.Collections.Specialized.BitVector32;

namespace FloristApp
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            lblMessage.Text = "";
            pnlLogin.Visible = true;
            pnlRoleSelection.Visible = false;
        }
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string email = txtEmail.Text.Trim();
        string password = txtPassword.Text.Trim();

        if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
        {
            lblMessage.Text = "Please enter both email and password.";
            return;
        }

        string sqlQuery = @"SELECT u.UserID, u.UserRole, c.CustomerID, d.DeliveryDriverID, f.FloristID 
                              FROM Users u 
                              LEFT JOIN Customers c ON u.UserID = c.UserID 
                              LEFT JOIN DeliveryDrivers d ON u.UserID = d.UserID
                              LEFT JOIN FloristStaff f ON u.UserID = f.UserID
                              WHERE u.Email = @Email AND u.Password = @Password";

        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString))
        {
            using (SqlCommand cmd = new SqlCommand(sqlQuery, con))
            {
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Password", password);

                try
                {
                    con.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            // Store UserID in session
                            Session["UserID"] = reader["UserID"].ToString();
                            string roles = reader["UserRole"].ToString();

                            if (roles.Contains(",")) // User has multiple roles
                            {
                                // Store IDs in session temporarily
                                if (!reader.IsDBNull(reader.GetOrdinal("CustomerID")))
                                    Session["TempCustomerID"] = reader["CustomerID"].ToString();
                                if (!reader.IsDBNull(reader.GetOrdinal("DeliveryDriverID")))
                                    Session["TempDeliveryDriverID"] = reader["DeliveryDriverID"].ToString();
                                if (!reader.IsDBNull(reader.GetOrdinal("FloristID")))
                                    Session["TempFloristID"] = reader["FloristID"].ToString();

                                // Show role selection panel
                                pnlLogin.Visible = false;
                                pnlRoleSelection.Visible = true;

                                // Populate role options
                                rblRoles.Items.Clear();
                                foreach (string role in roles.Split(',').Select(r => r.Trim()))
                                {
                                    rblRoles.Items.Add(new System.Web.UI.WebControls.ListItem(role, role));
                                }
                            }
                            else // Single role
                            {
                                RedirectBasedOnRole(roles.Trim(), reader);
                            }
                        }
                        else
                        {
                            lblMessage.Text = "Invalid email or password.";
                        }
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Login failed: " + ex.Message;
                }
            }
        }
    }

    protected void btnSelectRole_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(rblRoles.SelectedValue))
        {
            lblRoleMessage.Text = "Please select a role to continue.";
            return;
        }

        string selectedRole = rblRoles.SelectedValue;

        // Set the appropriate ID based on the selected role
        switch (selectedRole)
        {
            case "Customer":
                if (Session["TempCustomerID"] != null)
                    Session["CustomerID"] = Session["TempCustomerID"];
                break;
            case "DeliveryDriver":
                if (Session["TempDeliveryDriverID"] != null)
                    Session["DeliveryDriverID"] = Session["TempDeliveryDriverID"];
                break;
            case "FloristStaff":
                if (Session["TempFloristID"] != null)
                    Session["FloristID"] = Session["TempFloristID"];
                break;
        }

        // Clear temporary session variables
        Session.Remove("TempCustomerID");
        Session.Remove("TempDeliveryDriverID");
        Session.Remove("TempFloristID");

        // Set the selected role and redirect
        Session["UserRole"] = selectedRole;
        RedirectToRolePage(selectedRole);
    }

    private void RedirectBasedOnRole(string role, SqlDataReader reader)
    {
        Session["UserRole"] = role;

        switch (role)
        {
            case "Customer":
                if (!reader.IsDBNull(reader.GetOrdinal("CustomerID")))
                    Session["CustomerID"] = reader["CustomerID"].ToString();
                break;
            case "DeliveryDriver":
                if (!reader.IsDBNull(reader.GetOrdinal("DeliveryDriverID")))
                    Session["DeliveryDriverID"] = reader["DeliveryDriverID"].ToString();
                break;
            case "FloristStaff":
                if (!reader.IsDBNull(reader.GetOrdinal("FloristID")))
                    Session["FloristID"] = reader["FloristID"].ToString();
                break;
        }

        RedirectToRolePage(role);
    }

    private void RedirectToRolePage(string role)
    {
        switch (role)
        {
            case "Customer":
                Response.Redirect("CustomerPage.aspx");
                break;
            case "DeliveryDriver":
                Response.Redirect("DeliveryDriverPage.aspx");
                break;
            case "FloristStaff":
                Response.Redirect("FloristStaffPage.aspx");
                break;
            default:
                lblMessage.Text = "Invalid role configuration.";
                break;
        }
    }
}
} 