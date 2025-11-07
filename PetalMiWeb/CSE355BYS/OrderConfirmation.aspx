<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="OrderConfirmation.aspx.cs" Inherits="FloristApp.OrderConfirmation" MasterPageFile="~/template.master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-4">
        <h2>Order Confirmation</h2>
        <asp:Label ID="lblMessage" runat="server" CssClass="text-danger"></asp:Label>

        <div class="card mt-3">
            <div class="card-header">
                <h4>Order Details</h4>
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-6">
                        <p><strong>Order ID:</strong> <asp:Label ID="lblOrderId" runat="server"></asp:Label></p>
                        <p><strong>Order Date:</strong> <asp:Label ID="lblOrderDate" runat="server"></asp:Label></p>
                        <p><strong>Florist:</strong> <asp:Label ID="lblFloristName" runat="server"></asp:Label></p>
                    </div>
                    <div class="col-md-6">
                        <p><strong>Subtotal:</strong> <asp:Label ID="lblSubtotal" runat="server"></asp:Label></p>
                        <p><strong>Shipping Cost:</strong> <asp:Label ID="lblShippingCost" runat="server"></asp:Label></p>
                        <p><strong>Total Cost:</strong> <asp:Label ID="lblTotalCost" runat="server" CssClass="text-primary"></asp:Label></p>
                    </div>
                </div>

                <div class="mt-4">
                    <h5>Order Items</h5>
                    <asp:GridView ID="gvOrderDetails" runat="server" CssClass="table table-striped" AutoGenerateColumns="false">
                        <Columns>
                            <asp:BoundField DataField="ProductName" HeaderText="Product" />
                            <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                            <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="€{0:F2}" />
                            <asp:BoundField DataField="TotalPrice" HeaderText="Total" DataFormatString="€{0:F2}" />
                        </Columns>
                    </asp:GridView>
                </div>

                <div class="mt-4">
                    <h5>Select Packaging Type</h5>
                    <asp:RadioButtonList ID="rblPackagingType" runat="server" CssClass="mt-2">
                        <asp:ListItem Text="Standard Packaging" Value="Standard" Selected="True" />
                        <asp:ListItem Text="Eco-Friendly Packaging" Value="EcoFriendly" />
                    </asp:RadioButtonList>
                </div>

                <div class="mt-4">
                    <asp:Button ID="btnConfirmOrder" runat="server" Text="Confirm Order" CssClass="btn btn-primary" OnClick="btnConfirmOrder_Click" />
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel Order" CssClass="btn btn-danger ms-2" OnClick="btnCancel_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content> 