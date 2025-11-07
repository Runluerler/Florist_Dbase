<%@ Page Title="Order Details" Language="C#" MasterPageFile="~/template.Master" AutoEventWireup="true" CodeBehind="DeliveryOrderDetails.aspx.cs" Inherits="FloristApp.DeliveryOrderDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-4">
        <h2>Order Details</h2>
        <asp:Label ID="lblMessage" runat="server" CssClass="text-danger"></asp:Label>

        <div class="card mt-3">
            <div class="card-header">
                <h4>Order Information</h4>
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-6">
                        <p><strong>Order ID:</strong> <asp:Label ID="lblOrderId" runat="server"></asp:Label></p>
                        <p><strong>Order Date:</strong> <asp:Label ID="lblOrderDate" runat="server"></asp:Label></p>
                        <p><strong>Order Status:</strong> <asp:Label ID="lblOrderStatus" runat="server"></asp:Label></p>
                        <p><strong>Total Price:</strong> <asp:Label ID="lblTotalPrice" runat="server"></asp:Label></p>
                    </div>
                    <div class="col-md-6">
                        <p><strong>Customer Name:</strong> <asp:Label ID="lblCustomerName" runat="server"></asp:Label></p>
                        <p><strong>Phone Number:</strong> <asp:Label ID="lblPhoneNumber" runat="server"></asp:Label></p>
                        <p><strong>Florist Name:</strong> <asp:Label ID="lblFloristName" runat="server"></asp:Label></p>
                        <p><strong>Packaging Type:</strong> <asp:Label ID="lblPackagingType" runat="server"></asp:Label></p>
                    </div>
                </div>
            </div>
        </div>

        <div class="card mt-3">
            <div class="card-header">
                <h4>Order Products</h4>
            </div>
            <div class="card-body">
                <asp:GridView ID="gvOrderProducts" runat="server" AutoGenerateColumns="False" 
                    CssClass="table table-striped table-bordered">
                    <Columns>
                        <asp:BoundField DataField="ProductName" HeaderText="Product" />
                        <asp:BoundField DataField="ProductQuantity" HeaderText="Quantity" />
                        <asp:BoundField DataField="UnitPrice" HeaderText="Unit Price" DataFormatString="{0:C}" />
                        <asp:BoundField DataField="TotalProductPrice" HeaderText="Total Price" DataFormatString="{0:C}" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>

        <div class="mt-3">
            <asp:Button ID="btnUpdateStatus" runat="server" Text="" CssClass="btn btn-primary"
                OnClick="btnUpdateStatus_Click" Visible="false" />
            <asp:Button ID="btnBack" runat="server" Text="Back to Orders" CssClass="btn btn-secondary ml-2"
                OnClick="btnBack_Click" />
        </div>
    </div>
</asp:Content> 