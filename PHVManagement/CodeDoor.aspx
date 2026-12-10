<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CodeDoor.aspx.cs" Inherits="PHVManagement.CodeDoor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
        <div class="card border-dark " >
            <div class="card-header bg-dark text-white" style="height:32px;" ></div>
            <div class="card-body">                                 
                <div class="table-responsive">
                    <div class="container">
                        <asp:Panel ID="PanelPass" runat="server" DefaultButton="cmdPass">                          
                                <div class="form-row">
                                    <div class="col-lg-2">
                                        <asp:Label ID="Label1" runat="server" Text="Enter your password" CssClass="text-primary" for="txtPassword"></asp:Label>
                                    </div>
                                    <div class="col-lg-7">
                                        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" MaxLength="50"></asp:TextBox>
                                    </div>
                                    <div class="col-lg-3">
                                        <asp:Button ID="cmdPass" runat="server" CssClass="btn btn-primary form-control" Text="Submit" OnClick="cmdPass_Click" />
                                    </div>
                                </div>                           
                        </asp:Panel>
                        <asp:Panel ID="PanelCode" runat="server" Visible="False">
                                <div class="form-row">
                                    <div class="col-lg-2">
                                        <asp:Label ID="Label2" runat="server" Text="Code Door" Font-Bold="True" Font-Size="Large" CssClass="text-primary" for="lblCode" ></asp:Label>
                                    </div>
                                    <div class="col-lg-10">
                                        <asp:Label ID="lblCode" runat="server" Font-Bold="True" Font-Size="Large" CssClass=" text-danger form-control"></asp:Label>
                                    </div>                                    
                                </div>    
                            <br />
                            <br />
                                <div class="form-row">
                                    <div class="col-lg-12 text-center">
                                        <asp:Label ID="lblTime" runat="server" Text="" CssClass="text-secondary form-control"></asp:Label>
                                    </div>
                                </div>
                        </asp:Panel>

                        <div id="modal_Msg" class="modal fade" data-backdrop="static" data-keyboard="false" >
                            <div class="modal-dialog modal-sm">            
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h4 class="modal-title text-primary">Message</h4>
                                        <button type="button" class="close" data-dismiss="modal">&times;</button>
                                    </div>
                                    <div class="modal-body">                      
                                        <asp:Label ID="lblMsgModal" runat="server" Text=""></asp:Label>
                                    </div>
                                     <div class="modal-footer">                    
                                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                                    </div>
                                </div>
                            </div>        
                         </div>
                    </div>                          
                </div>          
            </div>
        </div>
</asp:Content>
