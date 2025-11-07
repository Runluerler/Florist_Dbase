<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="OrderDetails.aspx.cs" Inherits="FloristApp.OrderDetails" MasterPageFile="~/template.master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-4">
        <div class="card">
            <div class="card-header">
                <h3>Order Details</h3>
            </div>
            <div class="card-body">
                <asp:Label ID="lblMessage" runat="server" CssClass="text-danger"></asp:Label>

                <div class="row mb-4">
                    <div class="col-md-6">
                        <p><strong>Order #:</strong> <asp:Label ID="lblOrderId" runat="server"></asp:Label></p>
                        <p><strong>Order Date:</strong> <asp:Label ID="lblOrderDate" runat="server"></asp:Label></p>
                        <p><strong>Florist:</strong> <asp:Label ID="lblFloristName" runat="server"></asp:Label></p>
                        <p><strong>Status:</strong> <asp:Label ID="lblOrderStatus" runat="server"></asp:Label></p>
                    </div>
                    <div class="col-md-6">
                        <p><strong>Payment Status:</strong> <asp:Label ID="lblPaymentStatus" runat="server"></asp:Label></p>
                        <p><strong>Packaging Type:</strong> <asp:Label ID="lblPackagingType" runat="server"></asp:Label></p>
                        <p><strong>Shipping Cost:</strong> <asp:Label ID="lblShippingCost" runat="server"></asp:Label></p>
                        <p><strong>Total Price:</strong> <asp:Label ID="lblTotalPrice" runat="server"></asp:Label></p>
                    </div>
                </div>

                <!-- Rating Section -->
                <div class="row mb-4">
                    <div class="col-12">
                        <!-- Florist Rating -->
                        <div class="card mb-3">
                            <div class="card-header">
                                <h4>Rate Florist</h4>
                            </div>
                            <div class="card-body">
                                <asp:Panel ID="pnlRating" runat="server">
                                    <div class="mb-3">
                                        <label for="ddlRating" class="form-label">Rating (1-5 stars)</label>
                                        <asp:DropDownList ID="ddlRating" runat="server" CssClass="form-select">
                                            <asp:ListItem Text="5 - Excellent" Value="5" />
                                            <asp:ListItem Text="4 - Very Good" Value="4" />
                                            <asp:ListItem Text="3 - Good" Value="3" />
                                            <asp:ListItem Text="2 - Fair" Value="2" />
                                            <asp:ListItem Text="1 - Poor" Value="1" />
                                        </asp:DropDownList>
                                    </div>
                                    <asp:Button ID="btnSubmitRating" runat="server" Text="Submit Rating" 
                                        CssClass="btn btn-primary" OnClick="btnSubmitRating_Click" />
                                </asp:Panel>
                                <asp:Label ID="lblRatingMessage" runat="server" CssClass="mt-2"></asp:Label>
                            </div>
                        </div>

                        <!-- Delivery Driver Rating -->
                        <div class="card">
                            <div class="card-header">
                                <h4>Rate Delivery Driver</h4>
                            </div>
                            <div class="card-body">
                                <asp:Panel ID="pnlDriverRating" runat="server">
                                    <div class="mb-3">
                                        <label for="ddlDriverRating" class="form-label">Rating (1-5 stars)</label>
                                        <asp:DropDownList ID="ddlDriverRating" runat="server" CssClass="form-select">
                                            <asp:ListItem Text="5 - Excellent" Value="5" />
                                            <asp:ListItem Text="4 - Very Good" Value="4" />
                                            <asp:ListItem Text="3 - Good" Value="3" />
                                            <asp:ListItem Text="2 - Fair" Value="2" />
                                            <asp:ListItem Text="1 - Poor" Value="1" />
                                        </asp:DropDownList>
                                    </div>
                                    <asp:Button ID="btnSubmitDriverRating" runat="server" Text="Submit Rating" 
                                        CssClass="btn btn-primary" OnClick="btnSubmitDriverRating_Click" />
                                </asp:Panel>
                                <asp:Label ID="lblDriverRatingMessage" runat="server" CssClass="mt-2"></asp:Label>
                            </div>
                        </div>
                    </div>
                </div>

                <h4>Order Items</h4>
                <asp:GridView ID="gvOrderItems" runat="server" 
                    AutoGenerateColumns="False"
                    CssClass="table table-striped">
                    <Columns>
                        <asp:BoundField DataField="ProductName" HeaderText="Product" />
                        <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                        <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="€{0:F2}" />
                        <asp:BoundField DataField="TotalProductPrice" HeaderText="Total" DataFormatString="€{0:F2}" />
                    </Columns>
                </asp:GridView>

                <div class="mt-3">
                    <asp:Button ID="btnBack" runat="server" Text="Back to Orders" 
                        CssClass="btn btn-secondary" OnClick="btnBack_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content> 