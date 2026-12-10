<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ClientMailTemplates.aspx.cs" Inherits="PHVManagement.ClientMailTemplates"  ValidateRequest="false" %>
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
                                            <asp:Label ID="Label1" runat="server" Text="Template" CssClass="text-primary" for="ddlTemplates"></asp:Label>
                                        </div>
                                        <div class="col-lg-11">
                                            <asp:DropDownList ID="ddlTemplates" CssClass="form-control" runat="server" AutoPostBack="True" DataSourceID="SqlDataSourceTemplates" DataTextField="ctemplatename" DataValueField="id_template"  AppendDataBoundItems="True" OnSelectedIndexChanged="ddlTemplates_SelectedIndexChanged" required="required">
                                                <asp:ListItem Value="">Select</asp:ListItem>
                                            </asp:DropDownList>
                                            <asp:SqlDataSource ID="SqlDataSourceTemplates" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogCustomerMailsTemplates" SelectCommandType="StoredProcedure">
                                                <SelectParameters>
                                                    <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                                 </SelectParameters>
                                            </asp:SqlDataSource>
                                        </div>
                                    </div>
                                    <div class="form-row">
                                        <div class="col-lg-1">
                                            <asp:Label ID="Label2" runat="server" Text="Subject" CssClass="text-primary" for="txtSubject"></asp:Label>
                                        </div>
                                        <div class="col-lg-11">
                                            <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" required="required"></asp:TextBox>
                                        </div>
                                    </div>
                                    <br />
                                    <div class="form-row">
                                        <div class="col-lg-3"></div>
                                        <div class="col-lg-6">
                                            <ftb:FreeTextBox id="txtBody"  SupportFolder="~/FreeTextBoxFiles/" JavaScriptLocation="ExternalFile" ToolbarImagesLocation="ExternalFile" ButtonImagesLocation="ExternalFile" runat="server" EnableHtmlMode="True" />                                               
                                        </div>
                                        <div class="col-lg-3"></div>
                                    </div>
                                    <br />
                                </ContentTemplate>
                            </asp:UpdatePanel>
                                    <div class="form-row">
                                        <asp:Button runat="server" ID="btnSave" CssClass="btn btn-primary form-control" Text="Save" OnClick="btnSave_Click" />
                                    </div>
                                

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
