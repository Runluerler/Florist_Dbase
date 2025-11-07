<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="FloristApp.Login" MasterPageFile="~/template.master" %>

<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
    <div class="container mt-4">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <h2 class="text-center">Login</h2>
                    </div>
                    <div class="card-body">
                        <asp:Panel ID="pnlLogin" runat="server">
                            <asp:Label ID="lblMessage" runat="server" CssClass="text-danger d-block mb-3"></asp:Label>
                            
                            <div class="mb-3">
                                <asp:Label ID="lblEmail" runat="server" Text="Email:" CssClass="form-label" AssociatedControlID="txtEmail"></asp:Label>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email"></asp:TextBox>
                            </div>
                            
                            <div class="mb-3">
                                <asp:Label ID="lblPassword" runat="server" Text="Password:" CssClass="form-label" AssociatedControlID="txtPassword"></asp:Label>
                                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                            </div>

                            <div class="d-grid gap-2">
                                <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn btn-primary" OnClick="btnLogin_Click" />
                                <a href="Register.aspx" class="btn btn-link">Don't have an account? Register here</a>
                            </div>
                        </asp:Panel>

                        <asp:Panel ID="pnlRoleSelection" runat="server" Visible="false">
                            <h4 class="mb-3">Select Role</h4>
                            <asp:Label ID="lblRoleMessage" runat="server" CssClass="text-info d-block mb-3">
                                You have multiple roles. Please select which role you want to proceed with:
                            </asp:Label>
                            
                            <div class="mb-3">
                                <asp:RadioButtonList ID="rblRoles" runat="server" CssClass="list-group">
                                </asp:RadioButtonList>
                            </div>

                            <div class="d-grid gap-2">
                                <asp:Button ID="btnSelectRole" runat="server" Text="Continue" CssClass="btn btn-primary" OnClick="btnSelectRole_Click" />
                            </div>
                        </asp:Panel>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content> 