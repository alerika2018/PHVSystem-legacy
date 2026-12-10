<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="FSReminderMngr.aspx.cs" Inherits="PHVManagement.FSReminderMngr" ValidateRequest="false" %>
<%@ Register TagPrefix="FTB" Namespace="FreeTextBoxControls" Assembly="FreeTextBox" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">            
            <div class="form-group row">
                <div class="col-lg-2">
                    <asp:Label ID="Label1" runat="server" Text="Send to Team member/Manager" CssClass="text-primary"></asp:Label>
                </div>
                <div class="col-lg-10">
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
            <div class="form-group row">
                <div class="col-lg-2">
                    <asp:Label ID="Label3" runat="server" Text="Studios" CssClass="text-primary"></asp:Label>
                </div>
                <div class="col-lg-10">                    
                    <asp:ListBox runat="server" CssClass="form-control selectpicker" ID="liStudios"  data-size="7" DataSourceID="SqlDataSourceStudios" DataTextField="cname" DataValueField="id_store"  SelectionMode="Multiple" title="Select at least 1 studio" data-selected-text-format="count > 3"></asp:ListBox>
                    <asp:SqlDataSource ID="SqlDataSourceStudios" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogStores" SelectCommandType="StoredProcedure">
                        <SelectParameters>
                            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                        </SelectParameters>
                    </asp:SqlDataSource>
                </div>
            </div>
            <div class="form-group row">
                <div class="col-lg-12">
                    <asp:Button runat="server" ID="btnGenerate" Text="Generate Email" CssClass="btn btn-primary form-control" OnClick="btnGenerate_Click" />
                </div>
            </div>
        </div>
        
            <div class="form-group row">
                <div class="col-lg-2">
                </div>
                <div class="col-lg-7">
                    <div class="table-responsive">
                    <ftb:FreeTextBox id="txtBody" SupportFolder="~/FreeTextBoxFiles/" Width="800px" JavaScriptLocation="ExternalFile" ToolbarImagesLocation="ExternalFile" ButtonImagesLocation="ExternalFile" runat="server" EnableHtmlMode="True" />  
                    </div>
                </div>
                <div class="col-lg-2">
                </div>
            </div>
        
        <br />
        <div class="form-group row">
                <div class="col-lg-12">
                    <asp:Button runat="server" ID="cmdSend" Text="Send Email" CssClass="btn btn-primary form-control" OnClick="cmdSend_Click" />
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
