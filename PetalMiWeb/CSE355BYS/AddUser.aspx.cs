using System;
using System.Data.SqlClient;
using System.Configuration;

namespace FloristApp
{
    public partial class AddUser : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null)
                {
                    Response.Redirect("default.aspx");
                    return;
                }
            }
        }

        protected void btnCreateUser_Click(object sender, EventArgs e)
        {
            if (!ValidateInput())
                return;

            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                using (SqlTransaction transaction = con.BeginTransaction())
                {
                    try
                    {
                        // Insert into Users table
                        int userId;
                        using (SqlCommand cmd = new SqlCommand(@"
                            INSERT INTO Users (FirstName, LastName, Email, Password, PhoneNumber, Nickname, UserRole, Birthday)
                            VALUES (@FirstName, @LastName, @Email, @Password, @PhoneNumber, @Nickname, @UserRole, @Birthday);
                            SELECT SCOPE_IDENTITY();", con, transaction))
                        {
                            cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text.Trim());
                            cmd.Parameters.AddWithValue("@LastName", txtLastName.Text.Trim());
                            cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                            cmd.Parameters.AddWithValue("@Password", txtPassword.Text);
                            cmd.Parameters.AddWithValue("@PhoneNumber", txtPhoneNumber.Text.Trim());
                            cmd.Parameters.AddWithValue("@Nickname", txtNickname.Text.Trim());
                            cmd.Parameters.AddWithValue("@UserRole", ddlUserRole.SelectedValue);
                            cmd.Parameters.AddWithValue("@Birthday", DateTime.Parse(txtBirthday.Text));

                            userId = Convert.ToInt32(cmd.ExecuteScalar());
                        }

                        // Insert into role-specific table based on selected role
                        string roleQuery = "";
                        switch (ddlUserRole.SelectedValue)
                        {
                            case "Customer":
                                roleQuery = "INSERT INTO Customers (UserID) VALUES (@UserID)";
                                break;
                            case "DeliveryDriver":
                                roleQuery = "INSERT INTO deliveryDrivers (UserID, Status) VALUES (@UserID, 'Available')";
                                break;
                            case "FloristStaff":
                                roleQuery = "INSERT INTO floristStaff (UserID) VALUES (@UserID)";
                                break;
                        }

                        if (!string.IsNullOrEmpty(roleQuery))
                        {
                            using (SqlCommand cmd = new SqlCommand(roleQuery, con, transaction))
                            {
                                cmd.Parameters.AddWithValue("@UserID", userId);
                                cmd.ExecuteNonQuery();
                            }
                        }

                        transaction.Commit();
                        lblMessage.CssClass = "text-success";
                        lblMessage.Text = "User created successfully!";
                        ClearForm();
                    }
                    catch (Exception ex)
                    {
                        transaction.Rollback();
                        lblMessage.CssClass = "text-danger";
                        lblMessage.Text = "Error creating user: " + ex.Message;
                    }
                }
            }
        }

        private bool ValidateInput()
        {
            if (string.IsNullOrEmpty(ddlUserRole.SelectedValue))
            {
                lblMessage.Text = "Please select a user role.";
                return false;
            }

            if (txtPassword.Text != txtConfirmPassword.Text)
            {
                lblMessage.Text = "Passwords do not match.";
                return false;
            }

            if (!ValidatePhoneNumber(txtPhoneNumber.Text))
            {
                lblMessage.Text = "Phone number must start with '+' and have between 10 and 15 digits.";
                return false;
            }

            return true;
        }

        private bool ValidatePhoneNumber(string phoneNumber)
        {
            return !string.IsNullOrEmpty(phoneNumber) &&
                   phoneNumber.StartsWith("+") &&
                   phoneNumber.Length >= 10 &&
                   phoneNumber.Length <= 15;
        }

        private void ClearForm()
        {
            txtFirstName.Text = "";
            txtLastName.Text = "";
            txtEmail.Text = "";
            txtPassword.Text = "";
            txtConfirmPassword.Text = "";
            txtPhoneNumber.Text = "";
            txtNickname.Text = "";
            txtBirthday.Text = "";
            ddlUserRole.SelectedIndex = 0;
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("FloristStaffPage.aspx");
        }
    }
}