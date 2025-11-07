<%@ Page Title="Product Management" Language="C#" MasterPageFile="~/template.Master" AutoEventWireup="true" CodeBehind="ProductManagement.aspx.cs" Inherits="FloristApp.ProductManagement" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-4">
        <div class="row">
            <div class="col-md-12">
                <h2>Product Management</h2>
                
                <div class="card mt-4">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h3 class="mb-0">Products</h3>
                        <asp:Button ID="btnAddProduct" runat="server" Text="Add New Product" 
                            CssClass="btn btn-primary" OnClick="btnAddProduct_Click" />
                    </div>
                    <div class="card-body">
                        <asp:Label ID="lblMessage" runat="server" CssClass="text-danger"></asp:Label>

                        <div class="table-responsive mt-3">
                            <asp:GridView ID="gvProducts" runat="server" AutoGenerateColumns="False" 
                                CssClass="table table-striped table-bordered" OnRowCommand="gvProducts_RowCommand">
                                <Columns>
                                    <asp:BoundField DataField="ProductID" HeaderText="ID" />
                                    <asp:BoundField DataField="Name" HeaderText="Name" />
                                    <asp:BoundField DataField="Description" HeaderText="Description" />
                                    <asp:BoundField DataField="Category" HeaderText="Category" />
                                    <asp:BoundField DataField="SalePrice" HeaderText="Price" DataFormatString="€{0:F2}" />
                                    <asp:BoundField DataField="TotalUnitsAvailable" HeaderText="Stock" />
                                    <asp:TemplateField HeaderText="Actions">
                                        <ItemTemplate>
                                            <asp:Button ID="btnEdit" runat="server" Text="Edit" 
                                                CommandName="EditProduct" CommandArgument='<%# Eval("ProductID") %>'
                                                CssClass="btn btn-primary btn-sm" />
                                            <asp:Button ID="btnDelete" runat="server" Text="Delete" 
                                                CommandName="DeleteProduct" CommandArgument='<%# Eval("ProductID") %>'
                                                CssClass="btn btn-danger btn-sm ms-1"
                                                OnClientClick="return confirm('Are you sure you want to delete this product?');" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </div>

                <div class="mt-3">
                    <asp:Button ID="btnBack" runat="server" Text="Back to Staff Page" 
                        CssClass="btn btn-secondary" OnClick="btnBack_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content> 