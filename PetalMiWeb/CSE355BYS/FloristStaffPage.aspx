<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FloristStaffPage.aspx.cs" Inherits="FloristApp.FloristStaffPage" MasterPageFile="~/template.master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-4">
        <div class="row">
            <div class="col-md-12">
                <h2>Welcome, Florist Staff!</h2>
                
                <div class="row mt-4">
                    <div class="col-md-6">
                        <div class="card">
                            <div class="card-header">
                                <h3>Quick Actions</h3>
                            </div>
                            <div class="card-body">
                                <div class="d-grid gap-2">
                                    <asp:Button ID="btnProductManagement" runat="server" Text="Product Management" 
                                        CssClass="btn btn-primary" OnClick="btnProductManagement_Click" />
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="card mt-4">
                    <div class="card-header">
                        <h3>Shipping Settings</h3>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label for="txtShippingCost" class="form-label">Shipping Cost</label>
                                    <div class="input-group">
                                        <span class="input-group-text">€</span>
                                        <asp:TextBox ID="txtShippingCost" runat="server" CssClass="form-control" TextMode="Number" step="0.01" min="0"></asp:TextBox>
                                    </div>
                                </div>
                                <asp:Button ID="btnUpdateShipping" runat="server" Text="Update Shipping Cost" 
                                    CssClass="btn btn-primary" OnClick="btnUpdateShipping_Click" />
                            </div>
                        </div>
                    </div>
                </div>

                <div class="card mt-4">
                    <div class="card-header">
                        <h3>User Management</h3>
                    </div>
                    <div class="card-body">
                        <asp:Label ID="lblMessage" runat="server" CssClass="text-danger"></asp:Label>
                        <div class="mb-3">
                            <asp:Button ID="btnAddUser" runat="server" Text="Add New User" 
                                CssClass="btn btn-primary" OnClick="btnAddUser_Click" />
                        </div>

                        <div class="table-responsive">
                            <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="False" 
                                CssClass="table table-striped table-bordered" OnRowCommand="gvUsers_RowCommand">
                                <Columns>
                                    <asp:BoundField DataField="UserID" HeaderText="ID" />
                                    <asp:BoundField DataField="FullName" HeaderText="Name" />
                                    <asp:BoundField DataField="Email" HeaderText="Email" />
                                    <asp:BoundField DataField="PhoneNumber" HeaderText="Phone" />
                                    <asp:BoundField DataField="UserRole" HeaderText="Role" />
                                    <asp:TemplateField HeaderText="Actions">
                                        <ItemTemplate>
                                            <asp:Button ID="btnEdit" runat="server" Text="Edit" 
                                                CommandName="EditUser" CommandArgument='<%# Eval("UserID") %>'
                                                CssClass="btn btn-primary btn-sm" />
                                            <asp:Button ID="btnDelete" runat="server" Text="Delete" 
                                                CommandName="DeleteUser" CommandArgument='<%# Eval("UserID") %>'
                                                CssClass="btn btn-danger btn-sm ms-1"
                                                OnClientClick="return confirm('Are you sure you want to delete this user?');" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content> 