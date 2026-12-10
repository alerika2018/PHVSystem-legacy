<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="FileSystemReminders.aspx.cs" Inherits="PHVManagement.FileSystemReminders" ValidateRequest="false" %>
<%@ Register TagPrefix="FTB" Namespace="FreeTextBoxControls" Assembly="FreeTextBox" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">     
            <div class="container">
                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>  
                        <div class="form-group row">
                            <div class="col-lg-1">
                                <asp:Label ID="Label1" runat="server" Text="Artist" CssClass="text-primary"></asp:Label>
                            </div>
                            <div class="col-lg-11">            
                                <asp:DropDownList ID="ddlArtist" runat="server" CssClass="form-control" AppendDataBoundItems="True" DataSourceID="SqlDataSourceArtist" DataTextField="cnameartist" DataValueField="id_artist" Font-Size="Smaller" AutoPostBack="True" onselectedindexchanged="ddlArtist_SelectedIndexChanged" >
                                    <asp:ListItem Value="0">Select</asp:ListItem>
                                </asp:DropDownList>
                                <asp:SqlDataSource ID="SqlDataSourceArtist" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogArtist" SelectCommandType="StoredProcedure">
                                    <SelectParameters>
                                        <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                    </SelectParameters>
                                </asp:SqlDataSource>  
                            </div>
                        </div>                             
                        <div class="form-group row">
                            <div class="col-lg-2"></div>
                            <div class="col-lg-7">
                                <div class="table-responsive text-center">
                                    <ftb:FreeTextBox id="txtBody" SupportFolder="~/FreeTextBoxFiles/" JavaScriptLocation="ExternalFile" ToolbarImagesLocation="ExternalFile" ButtonImagesLocation="ExternalFile" runat="server" EnableHtmlMode="True" />                                               
                                </div>
                            </div>
                            <div class="col-lg-2"></div>
                        </div>
                      </ContentTemplate>
                </asp:UpdatePanel>
                        <div class="form-group row">
                            <div class="col-lg-12">
                                <asp:Button ID="cmdSendReminder" runat="server" CssClass="btn-primary btn form-control" Text="Send Reminder" OnClick="cmdSendReminder_Click"  />
                            </div>
                        </div>                    
            </div>                          
        </div>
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
</asp:Content>
