<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PaintingLocations.aspx.cs" Inherits="PHVManagement.PaintingLocations" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

     <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">
                <div class="table-responsive">
                         <div class="container">
                            <div class="row">
                              <div class="col-md-12">
                                
                
                                    <div class="form-group row">
                                        <div class="col-lg-2">
                                            <asp:Label ID="Label1" runat="server" Text="Painting name" CssClass="text-primary"></asp:Label>
                                        </div>
                                        <div class="col-lg-4">
                                            <asp:TextBox ID="txtPainting" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>                                    
                                        <div class="col-lg-2">
                                            <asp:Label ID="Label2" runat="server" Text="  and/or Number" CssClass="text-primary"></asp:Label>
                                        </div>
                                        <div class="col-lg-2">
                                            <asp:TextBox ID="txtNumber" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>                                    
                                        <div class="col-lg-2">
                                            <asp:LinkButton runat="server" CssClass="btn btn-primary btn-block   " ToolTip ="Search" ID="lnkSearch" OnClick="lnkSearch_Click" ><i class="fas fa-search"></i> Search</asp:LinkButton>
                                            <%--<asp:Button ID="cmdSearch" runat="server" Text="Search" CssClass="btn btn-primary btn-sm" OnClick="cmdSearch_Click" />--%>
                                        </div>
                                    </div>
                                    
                                        <asp:Label ID="lblRows" runat="server" Text="" CssClass="text-muted"></asp:Label>
                                    
                                     <asp:GridView ID="GridViewPaintings" runat="server" CssClass="table.m table-hover table-bordered animate__zoomIn" DataSourceID="SqlDataSourcePaintings" >
                                      <PagerSettings Position="TopAndBottom" />
                                        <Columns>                    
                                            <asp:TemplateField>
                                                <ItemTemplate>                                                    
                                                     <button type="button" id="cmdImg" style="background-color:transparent; border-color:transparent;"  onserverclick="img_Click"  runat="server"  UseSubmitBehavior="false">                                                     
                                                        <asp:Image ID="img" runat="server" Width="42px" Height="46px"  />
                                                    </button>
                                                </ItemTemplate>
                                            </asp:TemplateField>                    
                                        </Columns>                                        
                                        <HeaderStyle CssClass="table-primary" />
                                        <FooterStyle CssClass="table-primary" />
                                        <RowStyle CssClass="" />    
                                        <SelectedRowStyle CssClass="table-active" />
                                        <PagerStyle CssClass="" />
                                        <AlternatingRowStyle CssClass="" />
                                    </asp:GridView>
                                    
                                      <asp:Label ID="lblName" runat="server" Visible="False" ></asp:Label>
                                      <asp:Label ID="lblNumber" runat="server" Visible="False" ></asp:Label>
                                    <asp:SqlDataSource ID="SqlDataSourcePaintings" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_NumbersByPainting" SelectCommandType="StoredProcedure">
                                        <SelectParameters>
                                            <asp:ControlParameter ControlID="lblName" Name="painting" PropertyName="Text" Type="String" DefaultValue="" />
                                            <asp:ControlParameter ControlID="lblNumber" Name="number" PropertyName="Text" Type="String" DefaultValue="" />
                                            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                        </SelectParameters>
                                    </asp:SqlDataSource>                                    

                                     <div id="modal_painting" class="modal fade">
                                        <div class="modal-dialog modal-sm">            
                                            <div class="modal-content">
                                                <div class="modal-header">                                        
                                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                </div>
                                                <div class="modal-body">                      
                                                    <asp:Image ID="Image1" runat="server"  CssClass="img-fluid max-width: 100% height: auto " />
                                                </div>   
                                             </div>
                                        </div>
                                      </div> 

                                        <div id="modal_Msg" class="modal fade" data-backdrop="static" data-keyboard="false" >
                                            <div class="modal-dialog modal-dialog-centered modal-sm">            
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
                                      
                                      <asp:HiddenField ID="hdnRow" runat="server" />
                                </div>
                              </div>
                            </div>                          
                          </div>
                    
         </div>
    </div>

</asp:Content>
