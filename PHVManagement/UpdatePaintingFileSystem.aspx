<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UpdatePaintingFileSystem.aspx.cs" Inherits="PHVManagement.UpdatePaintingFileSystem" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">        
            
               <%-- <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                    <ContentTemplate>--%>
                        <div class="row">          
                            <div class="col-lg-2"></div>
                            <div class="col-lg-6">
                                <div class="table-responsive">
                                <asp:DetailsView ID="DetailsViewUp" runat="server" AutoGenerateRows="False" DataSourceID="SqlDataSource1">
                                    <Fields>                                        
                                        <asp:TemplateField HeaderText="Studio">
                                            <ItemTemplate>
                                                <asp:HiddenField runat="server" ID="hdn_id_Locations" Value='<%# Eval("id_Locations") %>' />
                                                <asp:Label runat="server" Text='<%# Eval("Store") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>                                        
                                        <asp:BoundField DataField="Artist" HeaderText="Artist" SortExpression="Artist" />
                                        <asp:TemplateField HeaderText="Painting">
                                            <ItemTemplate>
                                                 <asp:DropDownList ID="ddlPainting" runat="server" AppendDataBoundItems="True" DataSourceID="SqlDataSourcePaintings" DataTextField="cpainting" DataValueField="id_painting" AutoPostBack="True" onselectedindexchanged="ddlPainting_SelectedIndexChanged">
                                                            <asp:ListItem Value="0">Select</asp:ListItem>                                                    
                                                  </asp:DropDownList>
                                                  <asp:SqlDataSource ID="SqlDataSourcePaintings" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogPaintingsNoFilters" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Picture">
                                            <ItemTemplate>
                                                 <asp:Image ID="img" runat="server" Height="250px" ImageUrl='<%# Eval("cPhotoPathWaterMark") %>' Width="250px" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="Number" HeaderText="Number" SortExpression="Number" />
                                    </Fields>
                                    <FieldHeaderStyle CssClass="table-primary" />                                    
                                    <HeaderStyle CssClass="table-primary" />
                                    <FooterStyle CssClass="table-primary" />
                                    <RowStyle CssClass="table-light" />
                                </asp:DetailsView>
                                </div>
                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_GetIdLocation" SelectCommandType="StoredProcedure">
                                    <SelectParameters>
                                        <asp:SessionParameter Name="id_locations" SessionField="id_locationUpdate" Type="Int32" />
                                    </SelectParameters>
                                </asp:SqlDataSource>
                            </div>
                            
                            <div class="col-lg-2">
                                <br /><br />
                                <div class="for-group row">
                                    <div class="col-lg-12">
                                        <asp:Button ID="cmdUpdate" runat="server" Text="Update Painting" CssClass="btn btn-primary form-control" OnClick="cmdUpdate_Click" />
                                    </div>
                                </div>
                                <br /><br />
                                <div class="for-group row">
                                    <div class="col-lg-12">
                                        <asp:Button ID="cmdCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary form-control" OnClick="cmdCancel_Click" />
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-2"></div>
                        </div>
                        
              <%--      </ContentTemplate>
                </asp:UpdatePanel>    --%>              
              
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
