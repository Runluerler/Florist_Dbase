using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace FloristApp
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Set minimum date for birthday (18 years ago)
                txtBirthday.Attributes["max"] = DateTime.Now.AddYears(-18).ToString("yyyy-MM-dd");
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (txtPassword.Text != txtConfirmPassword.Text)
            {
                lblMessage.Text = "Passwords do not match!";
                return;
            }

            if (!txtPhoneNumber.Text.StartsWith("+") || txtPhoneNumber.Text.Length < 10 || txtPhoneNumber.Text.Length > 15)
            {
                lblMessage.Text = "Phone number must start with '+' and be between 10 and 15 characters long!";
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                SqlTransaction transaction = null;
                try
                {
                    con.Open();
                    transaction = con.BeginTransaction();

                    // Insert into Users table
                    int userId;
                    using (SqlCommand cmd = new SqlCommand(@"
                        INSERT INTO Users (
                            FirstName, LastName, Birthday, Email, 
                            PhoneNumber, Nickname, UserRole, Password
                        ) 
                        VALUES (
                            @FirstName, @LastName, @Birthday, @Email, 
                            @PhoneNumber, @Nickname, 'Customer', @Password
                        );
                        SELECT SCOPE_IDENTITY();", con))
                    {
                        cmd.Transaction = transaction;
                        cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text);
                        cmd.Parameters.AddWithValue("@LastName", txtLastName.Text);
                        cmd.Parameters.AddWithValue("@Birthday", Convert.ToDateTime(txtBirthday.Text));
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                        cmd.Parameters.AddWithValue("@PhoneNumber", txtPhoneNumber.Text);
                        cmd.Parameters.AddWithValue("@Nickname", txtNickname.Text);
                        cmd.Parameters.AddWithValue("@Password", txtPassword.Text);

                        userId = Convert.ToInt32(cmd.ExecuteScalar());
                    }

                    // Insert into Customers table
                    int customerId;
                    using (SqlCommand cmd = new SqlCommand(@"
                        INSERT INTO Customers (UserID) 
                        VALUES (@UserID);
                        SELECT SCOPE_IDENTITY();", con))
                    {
                        cmd.Transaction = transaction;
                        cmd.Parameters.AddWithValue("@UserID", userId);
                        customerId = Convert.ToInt32(cmd.ExecuteScalar());
                    }

                    transaction.Commit();

                    // Store user info in session
                    Session["UserID"] = userId;
                    Session["CustomerID"] = customerId;
                    Session["UserRole"] = "Customer";

                    Response.Redirect("CustomerPage.aspx");
                }
                catch (SqlException ex)
                {
                    if (transaction != null)
                    {
                        try { transaction.Rollback(); } catch { }
                    }

                    if (ex.Message.Contains("UNIQUE KEY"))
                    {
                        if (ex.Message.Contains("Email"))
                            lblMessage.Text = "This email is already registered.";
                        else if (ex.Message.Contains("PhoneNumber"))
                            lblMessage.Text = "This phone number is already registered.";
                        else if (ex.Message.Contains("Nickname"))
                            lblMessage.Text = "This nickname is already taken.";
                        else
                            lblMessage.Text = "Registration failed: " + ex.Message;
                    }
                    else
                    {
                        lblMessage.Text = "Registration failed: " + ex.Message;
                    }
                }
                catch (Exception ex)
                {
                    if (transaction != null)
                    {
                        try { transaction.Rollback(); } catch { }
                    }
                    lblMessage.Text = "Registration failed: " + ex.Message;
                }
            }
        }
    }
}