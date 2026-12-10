<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ClientMail.aspx.cs" Inherits="PHVManagement.ClientMail" ValidateRequest="false" %>
<%@ Register TagPrefix="ftb" Namespace="FreeTextBoxControls" Assembly="FreeTextBox" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card border-dark " >
    <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">            
            <div class="table-responsive">
                <div class="container">
                    <div class="row">
                        <div class="col-lg-12">
                            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                <ContentTemplate>                     
                                    <div class="form-row">
                                        <div class="col-lg-1">
                                            <asp:Label ID="Label3" runat="server" Text="To:" CssClass="text-primary" For="txtTo"></asp:Label>
                                        </div>
                                        <div class="col-lg-11">
                                            <asp:TextBox ID="txtTo" runat="server" CssClass="form-control" placeholder ="Use a comma to split email addresses" ></asp:TextBox>                                            
                                        </div>
                                    </div>
                              
                                    <div class="form-row">
                                        <div class="col-lg-1">
                                            <asp:Label ID="Label5" runat="server" Text="CC:" CssClass="text-primary" for="txtCC" ></asp:Label>
                                        </div>
                                        <div class="col-lg-11">
                                            <asp:TextBox ID="txtCC" runat="server" CssClass="form-control" placeholder ="Use a comma to split email addresses"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="form-row">
                                        <div class="col-lg-1">
                                            <asp:Label ID="Label6" runat="server" Text="BCC:" CssClass="text-primary" for="txtBCC" ></asp:Label>
                                        </div>
                                        <div class="col-lg-11">
                                            <asp:TextBox ID="txtBCC" runat="server" Height="81px" TextMode="MultiLine" CssClass="form-control" placeholder ="Use a comma to split email addresses"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="form-row">
                                        <div class="col-lg-1">
                                            <asp:Label ID="Label1" runat="server" Text="From:"  CssClass="text-primary" for="ddlFrom"></asp:Label>
                                        </div>
                                        <div class="col-lg-11">
                                            <asp:DropDownList ID="ddlFrom" runat="server" DataSourceID="SqlDataSourceStores" DataTextField="cmail" DataValueField="id_store" AppendDataBoundItems="True"  CssClass="form-control" required="required">
                                                <asp:ListItem Value="">Select</asp:ListItem>                            
                                            </asp:DropDownList>
                                            <asp:SqlDataSource ID="SqlDataSourceStores" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_StudioMailList" SelectCommandType="StoredProcedure">
                                                <SelectParameters>
                                                    <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                                </SelectParameters>
                                            </asp:SqlDataSource>
                                        </div>
                                    </div>
                                    <div class="form-row">
                                        <div class="col-lg-1">
                                            <asp:Label ID="Label4" runat="server" Text="Template:" CssClass="text-primary" for="ddlTemplate"></asp:Label>
                                        </div>
                                        <div class="col-lg-11">
                                             <asp:DropDownList ID="ddlTemplate" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlTemplate_SelectedIndexChanged" AppendDataBoundItems="True" DataSourceID="SqlDataSourceTemplates" DataTextField="ctemplatename" DataValueField="id_template" required="required" CssClass="form-control">
                                                <asp:ListItem Value="">Select</asp:ListItem>
                                            </asp:DropDownList>
                                            <asp:SqlDataSource ID="SqlDataSourceTemplates" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_AllTemplatesForMails" SelectCommandType="StoredProcedure">
                                                <SelectParameters>
                                                    <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                                </SelectParameters>
                                            </asp:SqlDataSource>
                                        </div>
                                    </div>
                                    <div class="form-row">
                                        <div class="col-lg-1">
                                            <asp:Label ID="Label2" runat="server" Text="Subject:" CssClass="text-primary" for="txtSubject" ></asp:Label>
                                        </div>
                                        <div class="col-lg-11">
                                            <asp:TextBox ID="txtSubject" runat="server" TextMode="MultiLine" CssClass="form-control" ></asp:TextBox>
                                        </div>
                                    </div>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                            <br />
                                    <div class="form-row">
                                        <div class="col-lg-11">
                                        </div>
                                        <div class="col-lg-1">
                                            <asp:Button runat="server" ID="btnSend" CssClass="btn btn-primary form-control" OnClick="btnSend_Click" text="Send"/>
                                        </div>
                                    </div>
                            <br />
                            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                <ContentTemplate> 
                                    <div class="form-row">
                                        <div class="col-lg-3"></div>
                                        <div class="col-lg-6">
                                            <ftb:FreeTextBox id="txtMessage" SupportFolder="~/FreeTextBoxFiles/" JavaScriptLocation="ExternalFile" ToolbarImagesLocation="ExternalFile" ButtonImagesLocation="ExternalFile" runat="server" EnableHtmlMode="True" />                                               
                                        </div>
                                        <div class="col-lg-3"></div>
                                    </div>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                            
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
                    
         </div>
    </div>
</asp:Content>
