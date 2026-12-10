<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="FileSystemReviewed.aspx.cs" Inherits="PHVManagement.FileSystemReviewed" %>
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
                        <div class="col-lg-11">
                            <asp:DropDownList ID="ddlStudios" runat="server" CssClass="form-control" AppendDataBoundItems="True" DataSourceID="SqlDataSourceStudios" DataTextField="cname" DataValueField="id_store" AutoPostBack="True" OnSelectedIndexChanged="ddlStudios_SelectedIndexChanged">
                                <asp:ListItem Value="0">Select</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                    <br />
                    <div class="table-responsive">
                        <asp:Label runat="server" ID="lblRows" CssClass="text-seconday"></asp:Label>
                        <asp:GridView ID="GridViewFS" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSourceReview" GridLines="Vertical" ShowFooter="True" AllowPaging="True" PageSize="100" CssClass="table.m table-hover table-bordered ">
                            <Columns>    
                                <asp:TemplateField HeaderText="Studio">
                                    <ItemTemplate>
                                        <asp:HiddenField runat="server" ID="hdnId" Value='<%# Bind("id_Locations") %>'/>
                                        <asp:Label ID="lblStudio" runat="server" Text='<%# Bind("Store") %>'></asp:Label>    
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:BoundField DataField="Location" HeaderText="Location" SortExpression="Location" />                        
                                <asp:BoundField DataField="Number" HeaderText="Number" SortExpression="Number" />
                                <asp:BoundField DataField="Artist" HeaderText="Artist" SortExpression="Artist" />                             
                                <asp:TemplateField HeaderText="Painting">
                                    <ItemTemplate>
                                        <asp:Label ID="lblPainting" runat="server" Text='<%# Bind("cPaintingNOG") %>'></asp:Label>                                                             
                                </ItemTemplate>
                                </asp:TemplateField>                                        
                                <asp:BoundField DataField="Date Add" HeaderText="Date Add" SortExpression="Date Add" />    
                                <asp:TemplateField>
                                    <ItemTemplate>
                                        <button type="button" id="cmdImgRV" style="background-color:transparent; border-color:transparent;"  onserverclick="image_Click"  runat="server"  UseSubmitBehavior="false">                                                     
                                            <asp:Image ID="imgPic" runat="server" ImageUrl='<%# Eval("cPhotoPathWaterMark") %>' Width="60px" Height="60px"  />
                                        </button>                                                                                                                            
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField>
                                    <ItemTemplate>
                                        <asp:Button ID="cmdDel" runat="server" CssClass="btn btn-danger" onclick="cmdDel_Click" Text="Delete" />                                    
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
                        <asp:HiddenField ID="hdnRow" runat="server" />
                    </div>         
                    <asp:SqlDataSource ID="SqlDataSourceStudios" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogStores" SelectCommandType="StoredProcedure">
                        <SelectParameters>
                            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                        </SelectParameters>
                    </asp:SqlDataSource>
                    <asp:SqlDataSource ID="SqlDataSourceReview" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_FileSystemReviewed_ToDelete" SelectCommandType="StoredProcedure">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="ddlStudios" Name="id_store" PropertyName="SelectedValue" Type="Int32" />    
                            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                        </SelectParameters>
                    </asp:SqlDataSource>
                </ContentTemplate>
                <Triggers>
                    <asp:PostBackTrigger ControlID="GridViewFS" />
                </Triggers>
            </asp:UpdatePanel>
         </div>
    </div>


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
</asp:Content>
