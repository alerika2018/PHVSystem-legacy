<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SendStudioCLReport.aspx.cs" Inherits="PHVManagement.SendStudioCLReport" ValidateRequest="false" %>
<%@ Register TagPrefix="FTB" Namespace="FreeTextBoxControls" Assembly="FreeTextBox" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">        
            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>                
                        <div class="row">
                            <div class="col-lg-1">
                                <asp:Label runat="server" Text="Report" CssClass="text-primary"></asp:Label>
                            </div>
                            <div class="col-lg-11">
                                <asp:DropDownList ID="ddlReports" runat="server" CssClass="form-control" AppendDataBoundItems="true" DataSourceID="SqlDataSourceReports" DataTextField="Report" DataValueField="id_CheckList" AutoPostBack="true" OnSelectedIndexChanged="ddlReports_SelectedIndexChanged">
                                    <asp:ListItem Value="0">Select</asp:ListItem>
                                </asp:DropDownList>  
                            </div>
                        </div>                        
                </ContentTemplate>
            </asp:UpdatePanel>                        
                        <div class="row">
                            <div class="col-lg-1">
                                <asp:Label runat="server" Text="To:" CssClass="text-primary"></asp:Label>
                            </div>
                            <div class="col-lg-11">
                                <asp:ListBox runat="server" CssClass="form-control selectpicker" ID="liMembers"  data-size="7" DataSourceID="SqlDataSourceUsers" DataTextField="User" DataValueField="email"  SelectionMode="Multiple" AppendDataBoundItems="true" title="Select at least 1 recipient" data-selected-text-format="count > 3">
                                    <asp:ListItem Value="" Text="Select"></asp:ListItem>
                                </asp:ListBox>
                                <asp:SqlDataSource ID="SqlDataSourceUsers" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_AllUsersExceptArtist" SelectCommandType="StoredProcedure">
                                    <SelectParameters>
                                        <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                                        <asp:Parameter Name="include_stores" DefaultValue="1" />
                                    </SelectParameters>
                                </asp:SqlDataSource>
                            </div>
                        </div>
                        <br />
            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                <ContentTemplate>
                        <div class="row">
                            <div class="col-lg-2"></div>
                            <div class="col-lg-8">
                                <div class="table-responsive">
                                    <ftb:FreeTextBox id="txtBody" SupportFolder="~/FreeTextBoxFiles/" Width="800px" JavaScriptLocation="ExternalFile" ToolbarImagesLocation="ExternalFile" ButtonImagesLocation="ExternalFile" runat="server" EnableHtmlMode="True" />  
                                </div>
                            </div>
                            <div class="col-lg-2"></div>
                        </div>
                        <br />
                        <asp:Label runat="server" CssClass="text-secondary" Text="" ID="lblCountPics"></asp:Label>
                </ContentTemplate>
            </asp:UpdatePanel>                 
            <br />
            <div class="row">
                <div class="col-lg-12">
                    <asp:Button ID="cmdSend" runat="server" Text="Send" CssClass="btn-primary btn form-control" OnClick="cmdSend_Click" />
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

    <div id="modal_continue" class="modal fade" data-backdrop="static" data-keyboard="false" >
        <div class="modal-dialog modal-md">            
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title text-primary">Message</h4>
                    <asp:HiddenField ID="hdn_option" runat="server" />
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                </div>
                <div class="modal-body">                      
                    <asp:Label ID="lblContinueMsg" runat="server" Text=""></asp:Label>                                            
                </div>
                <div class="modal-footer">   
                    <asp:Button ID="cmdConfirmContinue" runat="server" Text="Continue" CssClass="btn btn-primary form-control" OnClick="cmdConfirmContinue_Click"  UseSubmitBehavior="false" />                    
                    <button type="button" class="btn btn-secondary form-control" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>

     <asp:SqlDataSource ID="SqlDataSourceReports" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetStudioGradedCheckListReports" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceStudiosEmail" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_StudioMailList" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
