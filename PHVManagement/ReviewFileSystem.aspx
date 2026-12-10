<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ReviewFileSystem.aspx.cs" Inherits="PHVManagement.ReviewFileSystem" EnableEventValidation ="false" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">        
            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>                						
                        <div class="row">
                            <div class="col-lg-1">  
                                <asp:Label ID="Label1" runat="server" Text="Studio" CssClass="text-primary"></asp:Label>
                            </div>
                            <div class="col-lg-4">                    
                                <asp:DropDownList ID="ddlStudios" runat="server" AppendDataBoundItems="True" DataSourceID="SqlDataSourceStudios" DataTextField="cname" DataValueField="id_store" CssClass="form-control" >
                                    <asp:ListItem Value="0">Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-lg-1">                    
                                <asp:Label ID="Label2" runat="server" Text="Artist" CssClass="text-primary"></asp:Label>
                            </div>
                            <div class="col-lg-4">
                                <asp:DropDownList ID="ddlArtists" runat="server" AppendDataBoundItems="True" DataSourceID="SqlDataSourceArtist" DataTextField="cnameartist" DataValueField="id_artist" CssClass="form-control">
                                    <asp:ListItem Value="0">Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-lg-2">
                                <asp:Button ID="cmdSearch" runat="server" Text="Search" CssClass="btn btn-primary form-control" OnClick="cmdSearch_Click" />
                            </div>
                        </div>
                        <asp:SqlDataSource ID="SqlDataSourceStudios" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogStores" SelectCommandType="StoredProcedure">
                            <SelectParameters>
                                <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                            </SelectParameters>
                        </asp:SqlDataSource>
                        <asp:SqlDataSource ID="SqlDataSourceArtist" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogArtist" SelectCommandType="StoredProcedure">                
                            <SelectParameters>
                                <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                            </SelectParameters>
                        </asp:SqlDataSource>
                        <asp:HiddenField ID="hdnRow" runat="server" />
                        <br />
                        <div class="table-responsive">
                            <asp:Label ID="lblRows" runat="server" Text="" CssClass="text-secondary"></asp:Label>
                            <asp:GridView ID="GridViewPaintings" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSourceReview" GridLines="Vertical" ShowFooter="True" CssClass="table.m table-hover table-bordered" >
                                <Columns>
                                    <asp:TemplateField HeaderText="Studio">
                                        <ItemTemplate>
                                            <asp:HiddenField ID="lblId" runat="server" Value='<%# Bind("id_Locations") %>'></asp:HiddenField>
                                            <asp:Label ID="lblStudio" runat="server" Text='<%# Bind("Store") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>                                    
                                    <asp:BoundField DataField="Location" HeaderText="Location" SortExpression="Location" />                        
                                    <asp:BoundField DataField="Number" HeaderText="Number" SortExpression="Number" />
                                    <asp:BoundField DataField="Artist" HeaderText="Artist" SortExpression="Artist" />                                          
                                    <asp:BoundField DataField="cPaintingNOG" HeaderText="Painting" SortExpression="cPaintingNOG" />                             
                                    <asp:BoundField DataField="Date Add" HeaderText="Date Add" SortExpression="Date Add" />                                                                         
                                    <asp:TemplateField HeaderText="Image">
                                        <ItemTemplate>
                                            <button type="button" id="cmdImgRV" style="background-color:transparent; border-color:transparent;"  onserverclick="cmdImgRV_ServerClick"  runat="server"  UseSubmitBehavior="false">                                                     
                                                <asp:Image ID="imgPic" runat="server" ImageUrl='<%# Eval("cPhotoPathWaterMark") %>' Width="60px" Height="60px"  />
                                            </button>                                                                                                                            
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Edit">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkUpdate" runat="server" CssClass="btn btn-block" ToolTip ="Edit" OnClick="lnkUpdate_Click" ><i class="far fa-edit"></i></asp:LinkButton>
                                            <%--<asp:ImageButton ID="imgUpdate" runat="server" CommandName="Up" Height="18px" ImageUrl="~/Images/edit.jpg" onclick="imgUpdate_Click" ToolTip="Edit the name of painting" Width="18px"  />--%>                             
                                        </ItemTemplate>
                                    </asp:TemplateField>                                                
                                    <asp:TemplateField ItemStyle-CssClass="text-center"  HeaderText="Review" >
                                        <ItemTemplate>
                                            <asp:CheckBox ID="chkCheckAll" runat="server" ToolTip="Review All" />
                                        </ItemTemplate>
                                        <FooterTemplate>                                
                                            <asp:Button ID="cmdReviewAll" runat="server" Text="Review All" onclick="cmdReviewAll_Click" CssClass="btn btn-secondary btn-block"  />                                 
                                        </FooterTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="Already Done!" HeaderText="Already Done!" SortExpression="Already Done!" />                        
                                    <asp:BoundField DataField="Marked as Done" HeaderText="Marked as Done" SortExpression="Marked as Done" />     
                                     <asp:TemplateField >
                                        <ItemTemplate>
                                            <asp:LinkButton runat="server" CssClass="btn btn-danger btn-block" ToolTip ="Delete" OnClick="cmdDel_Click" ><i class="fa fa-trash"></i></asp:LinkButton>
                                            <%--<asp:Button ID="cmdDel" runat="server" Text="Delete" CssClass="btn btn-danger" OnClick="cmdDel_Click" />--%>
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
                        </div>         
                        <asp:SqlDataSource ID="SqlDataSourceReview" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_LocationPaintingReview" SelectCommandType="StoredProcedure">
                            <SelectParameters>                                    
                                    <asp:ControlParameter ControlID="ddlStudios" Name="id_store" PropertyName="SelectedValue" Type="Int32" />
                                    <asp:ControlParameter ControlID="ddlArtists" Name="id_Artist_PaintBy" PropertyName="SelectedValue" Type="Int32" />
                                </SelectParameters>
                          </asp:SqlDataSource>
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="GridViewPaintings" />
                    </Triggers>
            </asp:UpdatePanel>
            
                       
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
                          <div id="modal_continue" class="modal fade" data-backdrop="static" data-keyboard="false" >
                            <div class="modal-dialog modal-sm">            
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
                                        <asp:Button ID="cmdConfirmContinue" runat="server" Text="Continue" CssClass="btn btn-primary" OnClick="cmdConfirmContinue_Click"  UseSubmitBehavior="false" />
                                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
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
         </div>
    </div>
</asp:Content>
