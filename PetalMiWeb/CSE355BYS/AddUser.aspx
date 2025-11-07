<%@ Page Title="Add New User" Language="C#" MasterPageFile="~/template.Master" AutoEventWireup="true" CodeBehind="AddUser.aspx.cs" Inherits="FloristApp.AddUser" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-4">
        <div class="row">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <h3>Add New User</h3>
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
                            <label for="txtPassword" class="form-label">Password</label>
                            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" required="required"></asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label for="txtConfirmPassword" class="form-label">Confirm Password</label>
                            <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" TextMode="Password" required="required"></asp:TextBox>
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
                            <asp:DropDownList ID="ddlUserRole" runat="server" CssClass="form-select" required="required">
                                <asp:ListItem Text="Select Role" Value="" />
                                <asp:ListItem Text="Customer" Value="Customer" />
                                <asp:ListItem Text="Delivery Driver" Value="DeliveryDriver" />
                                <asp:ListItem Text="Florist Staff" Value="FloristStaff" />
                            </asp:DropDownList>
                        </div>

                        <div class="d-grid gap-2">
                            <asp:Button ID="btnCreateUser" runat="server" Text="Create User" 
                                CssClass="btn btn-primary" OnClick="btnCreateUser_Click" />
                            <asp:Button ID="btnCancel" runat="server" Text="Cancel" 
                                CssClass="btn btn-secondary" OnClick="btnCancel_Click" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content> 