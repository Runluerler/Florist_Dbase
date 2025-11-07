<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FloristPage.aspx.cs" Inherits="FloristApp.FloristPage" MasterPageFile="~/template.master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <!-- Florist Details Section -->
        <div class="row mb-4">
            <div class="col-md-4">
                <asp:Image ID="imgFlorist" runat="server" CssClass="img-fluid rounded" />
            </div>
            <div class="col-md-8">
                <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>
                <h2><asp:Label ID="lblFloristName" runat="server"></asp:Label></h2>
                <p><strong>Description: </strong><asp:Label ID="lblDescription" runat="server"></asp:Label></p>
                <p><strong>Status: </strong><asp:Label ID="lblStatus" runat="server"></asp:Label></p>
                <p><strong>Rating: </strong><asp:Label ID="lblRating" runat="server"></asp:Label></p>
                <p><strong>Hours: </strong><asp:Label ID="lblHours" runat="server"></asp:Label></p>
                <p><strong>Address: </strong><asp:Label ID="lblAddress" runat="server"></asp:Label></p>
                <p><strong>Phone: </strong><asp:Label ID="lblPhone" runat="server"></asp:Label></p>
                <p><strong>Website: </strong><asp:HyperLink ID="lnkWebsite" runat="server" Target="_blank"></asp:HyperLink></p>
                <p><strong>Shipping Cost: </strong><asp:Label ID="lblShippingCost" runat="server"></asp:Label></p>
                <p><strong>Average Service Time: </strong><asp:Label ID="lblServiceTime" runat="server"></asp:Label> minutes</p>
            </div>
        </div>

        <!-- Products Section -->
        <div class="row">
            <div class="col-12">
                <h3>Available Products</h3>
                <asp:GridView ID="gvProducts" runat="server" 
                    AutoGenerateColumns="False"
                    CssClass="table table-striped table-hover"
                    DataKeyNames="ProductID"
                    OnRowCommand="gvProducts_RowCommand">
                    <Columns>
                        <asp:TemplateField HeaderText="Photo">
                            <ItemTemplate>
                                <asp:Image ID="imgProduct" runat="server" 
                                    ImageUrl='<%# Eval("Photo") %>' 
                                    Width="100px" 
                                    CssClass="img-thumbnail" />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="Name" HeaderText="Product Name" />
                        <asp:BoundField DataField="Description" HeaderText="Description" />
                        <asp:BoundField DataField="Category" HeaderText="Category" />
                        <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="€{0:F2}" />
                        <asp:BoundField DataField="Stock" HeaderText="Available Units" />
                        <asp:TemplateField HeaderText="Quantity">
                            <ItemTemplate>
                                <asp:TextBox ID="txtQuantity" runat="server" TextMode="Number" 
                                    min="1" max='<%# Eval("Stock") %>' Text="1" Width="70px" 
                                    CssClass="form-control"></asp:TextBox>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField>
                            <ItemTemplate>
                                <asp:Button ID="btnAddToCart" runat="server" 
                                    Text="Add to Cart" 
                                    CommandName="AddToCart"
                                    CommandArgument='<%# Container.DataItemIndex %>'
                                    CssClass="btn btn-success" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>

        <!-- Cart Summary -->
        <div class="row mt-4">
            <div class="col-12">
                <asp:Panel ID="pnlCart" runat="server" Visible="false">
                    <h3>Shopping Cart</h3>
                    <asp:GridView ID="gvCart" runat="server" 
                        AutoGenerateColumns="False"
                        CssClass="table table-bordered">
                        <Columns>
                            <asp:BoundField DataField="ProductName" HeaderText="Product" />
                            <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                            <asp:BoundField DataField="Price" HeaderText="Unit Price" DataFormatString="€{0:F2}" />
                            <asp:BoundField DataField="TotalPrice" HeaderText="Total" DataFormatString="€{0:F2}" />
                        </Columns>
                    </asp:GridView>
                    <div class="text-right">
                        <asp:Label ID="lblTotal" runat="server" CssClass="h4"></asp:Label>
                        <asp:Button ID="btnCheckout" runat="server" Text="Proceed to Checkout" 
                            CssClass="btn btn-primary ml-2" OnClick="btnCheckout_Click" />
                    </div>
                </asp:Panel>
            </div>
        </div>
    </div>
</asp:Content> 