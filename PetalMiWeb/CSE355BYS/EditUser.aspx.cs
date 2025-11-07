using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace FloristApp
{
    public partial class EditUser : System.Web.UI.Page
    {
        private int userId;
        private int? deliveryDriverId;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!int.TryParse(Request.QueryString["userId"], out userId))
            {
                Response.Redirect("FloristStaffPage.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadUserDetails();
                if (ddlUserRole.SelectedValue == "DeliveryDriver")
                {
                    LoadVehicles();
                }
            }

            // Add client-side script to show/hide password fields
            string script = @"
                function togglePasswordFields() {
                    var checkbox = document.getElementById('" + chkResetPassword.ClientID + @"');
                    var passwordFields = document.getElementById('" + passwordFields.ClientID + @"');
                    passwordFields.style.display = checkbox.checked ? 'block' : 'none';
                }";

            ScriptManager.RegisterStartupScript(this, GetType(), "PasswordToggle", script, true);
            chkResetPassword.Attributes.Add("onclick", "togglePasswordFields()");
        }

        private void LoadUserDetails()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT u.FirstName, u.LastName, u.Email, u.PhoneNumber, u.Nickname, u.UserRole, u.Birthday,
                           d.deliveryDriverID, dv.vehicleID
                    FROM Users u
                    LEFT JOIN deliveryDrivers d ON u.userID = d.userID
                    LEFT JOIN deliveryDriverVehicles dv ON d.deliveryDriverID = dv.deliveryDriverID
                    LEFT JOIN vehicles v ON dv.vehicleID = v.vehicleID
                    WHERE u.UserID = @UserID", con))
                {
                    cmd.Parameters.AddWithValue("@UserID", userId);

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
                                ddlUserRole.SelectedValue = reader["UserRole"].ToString();
                                txtBirthday.Text = Convert.ToDateTime(reader["Birthday"]).ToString("yyyy-MM-dd");

                                if (!reader.IsDBNull(reader.GetOrdinal("deliveryDriverID")))
                                {
                                    deliveryDriverId = reader.GetInt32(reader.GetOrdinal("deliveryDriverID"));
                                    vehicleSection.Visible = true;
                                    if (!reader.IsDBNull(reader.GetOrdinal("vehicleID")))
                                    {
                                        ddlVehicle.SelectedValue = reader["vehicleID"].ToString();
                                    }
                                }
                            }
                            else
                            {
                                Response.Redirect("FloristStaffPage.aspx");
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error loading user details: " + ex.Message;
                    }
                }
            }
        }

        private void LoadVehicles()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT vehicleID, vehicleType 
                    FROM vehicles 
                    ORDER BY vehicleType", con))
                {
                    try
                    {
                        con.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                string vehicleText = $"{reader["vehicleType"]} (ID: {reader["vehicleID"]})";
                                ddlVehicle.Items.Add(new System.Web.UI.WebControls.ListItem(vehicleText, reader["vehicleID"].ToString()));
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Text = "Error loading vehicles: " + ex.Message;
                    }
                }
            }
        }

        protected void btnUpdateUser_Click(object sender, EventArgs e)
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
                        // Update user details
                        string updateQuery = @"
                            UPDATE Users 
                            SET FirstName = @FirstName,
                                LastName = @LastName,
                                Email = @Email,
                                PhoneNumber = @PhoneNumber,
                                Nickname = @Nickname,
                                Birthday = @Birthday";

                        if (chkResetPassword.Checked)
                        {
                            updateQuery += ", Password = @Password";
                        }

                        updateQuery += " WHERE UserID = @UserID";

                        using (SqlCommand cmd = new SqlCommand(updateQuery, con, transaction))
                        {
                            cmd.Parameters.AddWithValue("@UserID", userId);
                            cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text.Trim());
                            cmd.Parameters.AddWithValue("@LastName", txtLastName.Text.Trim());
                            cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                            cmd.Parameters.AddWithValue("@PhoneNumber", txtPhoneNumber.Text.Trim());
                            cmd.Parameters.AddWithValue("@Nickname", txtNickname.Text.Trim());
                            cmd.Parameters.AddWithValue("@Birthday", DateTime.Parse(txtBirthday.Text));

                            if (chkResetPassword.Checked)
                            {
                                cmd.Parameters.AddWithValue("@Password", txtNewPassword.Text);
                            }

                            cmd.ExecuteNonQuery();
                        }

                        // Update vehicle assignment if user is a delivery driver
                        if (deliveryDriverId.HasValue)
                        {
                            using (SqlCommand cmd = new SqlCommand(@"
                                UPDATE deliveryDriverVehicles 
                                SET vehicleID = @VehicleID 
                                WHERE deliveryDriverID = @DeliveryDriverID;
                                
                                IF @@ROWCOUNT = 0
                                    INSERT INTO deliveryDriverVehicles (deliveryDriverID, vehicleID)
                                    VALUES (@DeliveryDriverID, @VehicleID);", con, transaction))
                            {
                                cmd.Parameters.AddWithValue("@DeliveryDriverID", deliveryDriverId.Value);
                                if (string.IsNullOrEmpty(ddlVehicle.SelectedValue))
                                    cmd.Parameters.AddWithValue("@VehicleID", DBNull.Value);
                                else
                                    cmd.Parameters.AddWithValue("@VehicleID", int.Parse(ddlVehicle.SelectedValue));

                                cmd.ExecuteNonQuery();
                            }
                        }

                        transaction.Commit();
                        Response.Redirect("FloristStaffPage.aspx");
                    }
                    catch (Exception ex)
                    {
                        transaction.Rollback();
                        lblMessage.CssClass = "text-danger";
                        lblMessage.Text = "Error updating user: " + ex.Message;
                    }
                }
            }
        }

        private bool ValidateInput()
        {
            if (!ValidatePhoneNumber(txtPhoneNumber.Text))
            {
                lblMessage.Text = "Phone number must start with '+' and have between 10 and 15 digits.";
                return false;
            }

            if (chkResetPassword.Checked)
            {
                if (string.IsNullOrEmpty(txtNewPassword.Text) || string.IsNullOrEmpty(txtConfirmPassword.Text))
                {
                    lblMessage.Text = "Please enter both password fields.";
                    return false;
                }

                if (txtNewPassword.Text != txtConfirmPassword.Text)
                {
                    lblMessage.Text = "Passwords do not match.";
                    return false;
                }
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

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("FloristStaffPage.aspx");
        }
    }
}