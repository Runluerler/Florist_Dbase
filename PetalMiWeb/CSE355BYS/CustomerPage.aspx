<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CustomerPage.aspx.cs" Inherits="FloristApp.CustomerPage" MasterPageFile="~/template.master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-4">
        <!-- Profile Section -->
        <div class="row mb-4">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <h3>My Profile</h3>
                    </div>
                    <div class="card-body">
                        <asp:Label ID="lblProfileMessage" runat="server" CssClass="text-danger"></asp:Label>
                        
                        <div class="mb-3">
                            <label for="txtFirstName" class="form-label">First Name</label>
                            <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                        
                        <div class="mb-3">
                            <label for="txtLastName" class="form-label">Last Name</label>
                            <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label for="txtEmail" class="form-label">Email</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email"></asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label for="txtPhoneNumber" class="form-label">Phone Number (format: +XX...)</label>
                            <asp:TextBox ID="txtPhoneNumber" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label for="txtNickname" class="form-label">Nickname</label>
                            <asp:TextBox ID="txtNickname" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>

                        <div class="d-grid gap-2">
                            <asp:Button ID="btnUpdateProfile" runat="server" Text="Update Profile" 
                                CssClass="btn btn-primary" OnClick="btnUpdateProfile_Click" />
                        </div>
                    </div>
                </div>
            </div>

            <!-- Previous Orders Section -->
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <h3>My Orders</h3>
                    </div>
                    <div class="card-body">
                        <asp:Label ID="lblOrderMessage" runat="server" CssClass="text-danger"></asp:Label>
                        <asp:GridView ID="gvOrders" runat="server" 
                            AutoGenerateColumns="False"
                            CssClass="table table-striped table-hover"
                            DataKeyNames="OrderID"
                            OnRowCommand="gvOrders_RowCommand">
                            <Columns>
                                <asp:BoundField DataField="OrderID" HeaderText="Order #" />
                                <asp:BoundField DataField="CreationDateTime" HeaderText="Order Date" DataFormatString="{0:MM/dd/yyyy HH:mm}" />
                                <asp:BoundField DataField="FloristName" HeaderText="Florist" />
                                <asp:BoundField DataField="TotalPrice" HeaderText="Total" DataFormatString="€{0:F2}" />
                                <asp:BoundField DataField="OrderStatus" HeaderText="Status" />
                                <asp:BoundField DataField="PaymentStatus" HeaderText="Payment" />
                                <asp:TemplateField>
                                    <ItemTemplate>
                                        <asp:Button ID="btnViewDetails" runat="server" 
                                            Text="View Details" 
                                            CommandName="ViewDetails"
                                            CommandArgument='<%# Eval("OrderID") %>'
                                            CssClass="btn btn-info btn-sm" />
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
            </div>
        </div>

        <!-- Florist Shops Section -->
        <div class="row">
            <div class="col-12">
                <h3>Available Florist Shops</h3>
                <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>
                <asp:GridView ID="gvFloristShops" runat="server" 
                    AutoGenerateColumns="False" 
                    DataKeyNames="floristID"
                    OnSelectedIndexChanged="gvFloristShops_SelectedIndexChanged"
                    CssClass="table table-striped table-hover">
                    <Columns>
                        <asp:BoundField DataField="name" HeaderText="Florist Name" />
                        <asp:BoundField DataField="description" HeaderText="Description" />
                        <asp:BoundField DataField="postalAddress" HeaderText="Address" />
                        <asp:BoundField DataField="phoneNumber" HeaderText="Phone" />
                        <asp:BoundField DataField="status" HeaderText="Status" />
                        <asp:BoundField DataField="rating" HeaderText="Rating" />
                        <asp:BoundField DataField="openingHour" HeaderText="Opens" />
                        <asp:BoundField DataField="closingHour" HeaderText="Closes" />
                        <asp:BoundField DataField="shippingCost" HeaderText="Delivery Cost" DataFormatString="€{0:F2}" />
                        <asp:CommandField ShowSelectButton="True" SelectText="Select Florist" ButtonType="Button" ControlStyle-CssClass="btn btn-primary" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</asp:Content> 