<%@ Page Title="Add Product" Language="C#" MasterPageFile="~/template.Master" AutoEventWireup="true" CodeBehind="AddProduct.aspx.cs" Inherits="FloristApp.AddProduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-4">
        <div class="row">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <h3>Add New Product</h3>
                    </div>
                    <div class="card-body">
                        <asp:Label ID="lblMessage" runat="server" CssClass="text-danger"></asp:Label>
                        
                        <div class="mb-3">
                            <label for="txtName" class="form-label">Product Name</label>
                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" required="required"></asp:TextBox>
                        </div>
                        
                        <div class="mb-3">
                            <label for="txtDescription" class="form-label">Description</label>
                            <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label for="txtCategory" class="form-label">Category</label>
                            <asp:TextBox ID="txtCategory" runat="server" CssClass="form-control" required="required"></asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label for="ddlSupplier" class="form-label">Supplier</label>
                            <asp:DropDownList ID="ddlSupplier" runat="server" CssClass="form-select" required="required">
                                <asp:ListItem Text="Select Supplier" Value="" />
                            </asp:DropDownList>
                        </div>

                        <div class="mb-3">
                            <label for="txtPurchasePrice" class="form-label">Purchase Price</label>
                            <div class="input-group">
                                <span class="input-group-text">€</span>
                                <asp:TextBox ID="txtPurchasePrice" runat="server" CssClass="form-control" TextMode="Number" step="0.01" min="0" required="required"></asp:TextBox>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="txtSalePrice" class="form-label">Sale Price</label>
                            <div class="input-group">
                                <span class="input-group-text">€</span>
                                <asp:TextBox ID="txtSalePrice" runat="server" CssClass="form-control" TextMode="Number" step="0.01" min="0" required="required"></asp:TextBox>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="txtStock" class="form-label">Stock</label>
                            <asp:TextBox ID="txtStock" runat="server" CssClass="form-control" TextMode="Number" min="0" required="required"></asp:TextBox>
                        </div>

                        <div class="d-grid gap-2">
                            <asp:Button ID="btnCreateProduct" runat="server" Text="Create Product" 
                                CssClass="btn btn-primary" OnClick="btnCreateProduct_Click" />
                            <asp:Button ID="btnCancel" runat="server" Text="Cancel" 
                                CssClass="btn btn-secondary" OnClick="btnCancel_Click" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content> 