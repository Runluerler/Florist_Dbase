<%@ Page Title="Delivery Driver Dashboard" Language="C#" MasterPageFile="~/template.Master" AutoEventWireup="true" CodeBehind="DeliveryDriverPage.aspx.cs" Inherits="FloristApp.DeliveryDriverPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-4">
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
        </div>

        <h2>My Assigned Orders</h2>
        <asp:Label ID="lblMessage" runat="server" CssClass="text-danger"></asp:Label>
        
        <div class="table-responsive mt-3">
            <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="False" 
                CssClass="table table-striped table-bordered" OnRowCommand="gvOrders_RowCommand">
                <Columns>
                    <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
                    <asp:BoundField DataField="CreationDateTime" HeaderText="Order Date" DataFormatString="{0:g}" />
                    <asp:BoundField DataField="FloristName" HeaderText="Florist" />
                    <asp:BoundField DataField="CustomerName" HeaderText="Customer" />
                    <asp:BoundField DataField="DeliveryAddress" HeaderText="Delivery Address" />
                    <asp:BoundField DataField="TotalPrice" HeaderText="Total Price" DataFormatString="{0:C}" />
                    <asp:BoundField DataField="OrderStatus" HeaderText="Status" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:Button ID="btnViewDetails" runat="server" Text="View Details" 
                                CommandName="ViewDetails" CommandArgument='<%# Eval("OrderID") %>'
                                CssClass="btn btn-info btn-sm" />
                            
                            <asp:Button ID="btnUpdateStatus" runat="server" 
                                Text='<%# GetStatusButtonText(Eval("OrderStatus").ToString()) %>'
                                CommandName="UpdateStatus" CommandArgument='<%# Eval("OrderID") %>'
                                CssClass="btn btn-primary btn-sm ml-2"
                                Visible='<%# IsStatusUpdateAllowed(Eval("OrderStatus").ToString()) %>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content> 