<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Permissions.aspx.cs" Inherits="PHVManagement.Permissions" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">        
            <%--<asp:UpdatePanel ID="UpdatePanel1" runat="server">--%>
                    <%--<ContentTemplate> --%>               						
                         <div class="container">
                            <div class="row">
                              <div class="col-lg-1">
                                  <asp:Label ID="Label1" runat="server" Text="Profile" CssClass="text-primary"></asp:Label>
                              </div>
                              <div class="col-lg-11">
                                    <asp:DropDownList id="ddlPerfiles" runat="server" 
                                    OnSelectedIndexChanged="ddlPerfiles_SelectedIndexChanged" AutoPostBack="True" 
                                    DataValueField="id_profile" DataTextField="cprofile" 
                                    DataSourceID="SqlDataSourceProfiles" AppendDataBoundItems="True" Width="275px">
                                    <asp:ListItem Value="0">Selecciona</asp:ListItem>
                                </asp:DropDownList> 
                              </div>
                            </div>  
                             <br />
                             <div class="row">
                                <div class="col-lg-12">
                                    <asp:Button ID="cmdSeleccionar" runat="server" Text="Select All" OnClick="cmdSeleccionar_Click" CssClass="btn btn-secondary form-control" />
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-lg-12">
                                    <asp:TreeView ID="TreeView1" runat="server">
                                    </asp:TreeView>
                                </div>
                            </div>
                             <br />
                             <div class="row">
                                <div class="col-lg-12">
                                    <asp:Button ID="cmdDeseleccionar" runat="server" Text="Unselect All" OnClick="cmdDeseleccionar_Click" CssClass="btn btn-secondary form-control"/>
                                </div>
                            </div>
                             <br />
                             <div class="row">
                                <div class="col-lg-12">
                                    <asp:Button ID="cmdUpdate" runat="server" Text="Update" OnClick="cmdUpdate_Click" CssClass="btn btn-primary form-control"/>
                                </div>
                            </div>
                         </div>
                  <%--  </ContentTemplate>
            </asp:UpdatePanel>--%>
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
    <asp:SqlDataSource id="SqlDataSourceProfiles" runat="server" SelectCommand="Spd_BS_CatalogProfiles" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
        </SelectParameters>
    </asp:SqlDataSource> 
    <asp:SqlDataSource ID="SqlDataSourcePaginas" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="spd_PagesNewSystem" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
</asp:Content>
