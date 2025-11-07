<%@ Page Title="Edit User" Language="C#" MasterPageFile="~/template.Master" AutoEventWireup="true" CodeBehind="EditUser.aspx.cs" Inherits="FloristApp.EditUser" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-4">
        <div class="row">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <h3>Edit User</h3>
                    </div>
                    <div class="card-body">
                        <asp:Label ID="lblMessage" runat="server" CssClass="text-danger"></asp:Label>
                        
                        <div class="mb-3">
                            <label for="txtFirstName" class="form-label">First Name</label>
                            <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" required="required"></asp:TextBox>
                        </div>
                        
                        <div class="mb-3">
                            <label for="txtLastName" class="form-label">Last Name</label>
                            <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" required="required"></asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label for="txtEmail" class="form-label">Email</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" required="required"></asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label for="txtPhoneNumber" class="form-label">Phone Number (format: +XX...)</label>
                            <asp:TextBox ID="txtPhoneNumber" runat="server" CssClass="form-control" required="required"></asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label for="txtBirthday" class="form-label">Birthday</label>
                            <asp:TextBox ID="txtBirthday" runat="server" CssClass="form-control" TextMode="Date" required="required"></asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label for="txtNickname" class="form-label">Nickname</label>
                            <asp:TextBox ID="txtNickname" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label for="ddlUserRole" class="form-label">User Role</label>
                            <asp:DropDownList ID="ddlUserRole" runat="server" CssClass="form-select" required="required" Enabled="false">
                                <asp:ListItem Text="Select Role" Value="" />
                                <asp:ListItem Text="Customer" Value="Customer" />
                                <asp:ListItem Text="Delivery Driver" Value="DeliveryDriver" />
                                <asp:ListItem Text="Florist Staff" Value="FloristStaff" />
                            </asp:DropDownList>
                        </div>

                        <div id="vehicleSection" runat="server" visible="false">
                            <div class="mb-3">
                                <label for="ddlVehicle" class="form-label">Assigned Vehicle</label>
                                <asp:DropDownList ID="ddlVehicle" runat="server" CssClass="form-select">
                                    <asp:ListItem Text="No Vehicle (On Foot)" Value="" />
                                </asp:DropDownList>
                            </div>
                        </div>

                        <div class="mb-3">
                            <div class="form-check">
                                <asp:CheckBox ID="chkResetPassword" runat="server" CssClass="form-check-input" />
                                <label class="form-check-label" for="chkResetPassword">
                                    Reset Password
                                </label>
                            </div>
                        </div>

                        <div id="passwordFields" runat="server" visible="false">
                            <div class="mb-3">
                                <label for="txtNewPassword" class="form-label">New Password</label>
                                <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                            </div>

                            <div class="mb-3">
                                <label for="txtConfirmPassword" class="form-label">Confirm New Password</label>
                                <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                            </div>
                        </div>

                        <div class="d-grid gap-2">
                            <asp:Button ID="btnUpdateUser" runat="server" Text="Update User" 
                                CssClass="btn btn-primary" OnClick="btnUpdateUser_Click" />
                            <asp:Button ID="btnCancel" runat="server" Text="Cancel" 
                                CssClass="btn btn-secondary" OnClick="btnCancel_Click" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content> 