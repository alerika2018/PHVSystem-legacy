<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Paintings.aspx.cs" Inherits="PHVManagement.Paintings" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

     <script type="text/javascript">
            function uploadComplete(sender, args) {
                                var done = true;
                                for (var index = 0; index < sender._filesInQueue.length; ++index) {
                                    if (!sender._filesInQueue[index]._isUploaded) {
                                        return;
                                    }
                                }
                __doPostBack("<%= btnupload.UniqueID %>", "");
            }
            function OnUploadError(sender, args) {
                alert(args.get_errorMessage())
            }  
        </script> 

     <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">
                       <div class="table-responsive">  
                         <div class="container">
                            <div class="row">
                              <div class="col-lg-12">
                                  <div class="card " >
                                    <div class="card-header border-secondary"  >
                                        <h4>Search Paintings</h4>
                                    </div>
                                    <div class="card-body">
                                          <asp:Panel ID="Panel" runat="server" >   
                                              <div class="form-group row">
                                                  <div class="col-lg-1">
                                                    <asp:Label ID="Label2" runat="server" Text="Painting" CssClass="text-primary" for="txtPaintingSearch"></asp:Label>
                                                  </div>
                                                  <div class="col-lg-9">
                                                       <asp:TextBox ID="txtPaintingSearch" runat="server" CssClass="form-control" ></asp:TextBox>  
                                                  </div>
                                              </div>
                                              <div class="form-group row">
                                                  <div class="col-lg-1">
                                                        <asp:Label ID="Label1" runat="server" Text="Type Class" For="ddlTypeClass" CssClass="text-primary"></asp:Label>
                                                  </div>
                                                  <div class="col-lg-9">
                                                        <asp:DropDownList ID="ddlTypeClass" runat="server" CssClass="form-control"  DataSourceID="SqlDataSourceTypeClass"  DataTextField="cTypeClass" DataValueField="id_TypeClass" AppendDataBoundItems="True">
                                                            <asp:ListItem Value="0">Select</asp:ListItem>                                            
                                                        </asp:DropDownList>
                                                  </div>
                                                  <div class="col-lg-2">
                                                        <asp:Button ID="Button1" runat="server" Text="Search" CssClass=" btn btn-primary form-control" OnClick="cmdSerch_Click" />
                                                  </div> 
                                               </div>                                       
                                          </asp:Panel>
                                          <br />
                                          <div class="table-responsive">
                                              <div class="row">                                          
                                                <div class="col-lg-12">
                                                      <asp:Label runat="server" ID="lblRows" CssClass="text-primary"></asp:Label>
                                                            <asp:GridView ID="GridViewPaintings" runat="server" AutoGenerateColumns="False" CssClass="table.m table-hover table-bordered " DataKeyNames="ID" DataSourceID="SqlDataSourcePaintings"  AllowPaging="True" PageSize="10" >
                                                                <Columns>                                                                                                         
                                                                    <asp:TemplateField HeaderText="Painting">
                                                                        <ItemTemplate>
                                                                            <asp:HiddenField runat="server" ID="hdnID" Value='<%# Eval("ID") %>' />
                                                                            <asp:Label runat="server" ID="lblPainting" Text='<%# Eval("Painting") %>'></asp:Label>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:BoundField DataField="Type" HeaderText="Time" SortExpression="Type" />                                                           
                                                                    <asp:TemplateField>
                                                                        <ItemTemplate>                                        
                                                                            <asp:ImageButton ID="cmdImg" runat="server" Height="40px" ImageUrl='<%# Eval("Photo Path") %>' Width="40px" CommandName="img" OnClick="cmdImg_Click" UseSubmitBehavior="false" />
                                                                        </ItemTemplate>
                                                                   </asp:TemplateField>    
                                                                   <asp:BoundField DataField="Surfaces" HeaderText="Surfaces" SortExpression="Surfaces" /> 
                                                                   <asp:TemplateField>
                                                                       <ItemTemplate>
                                                                           <asp:Button runat="server" ID="btnEdit" CssClass="btn btn-info" Text="Edit" OnClick="btnEdit_Click" />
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
                                                      <br runat="server" id="br_SpaceAfterGrid" visible="false" />
                                                </div>                                            
                                              </div>
                                          </div>
                                          <div class="row">
                                              <div class="col-lg-1"></div>
                                              <div class="col-lg-10 text-center">
                                                    <hr id="line1" runat="server" />
                                                        <asp:Label ID="lblNoRows" runat="server" Text="No paintings to show" CssClass="text-warning"></asp:Label>
                                                    <hr id="line2" runat="server"/>
                                              </div>
                                              <div class="col-lg-1"></div>
                                          </div>
                                       </div>
                                    </div>

                                  <br />

                                 <div class="card " >
                                    <div class="card-header border-secondary"  >
                                        <h4>Upload Paintings</h4>
                                    </div>
                                    <div class="card-body">
                                        <div class="row">
                                            <div class="col-lg-7">
                                                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                    <ContentTemplate>
                                                        <div class="form-row">
                                                            <div class="col-lg-1">
                                                                <asp:Label ID="Label5" runat="server" Text="Type" CssClass="text-primary" for="ddlTypeAdd"></asp:Label>
                                                                <%--<br />
                                                                <asp:TextBox runat="server" ID="txtIdCategory" placeholder="id_category"></asp:TextBox>--%>
                                                            </div>
                                                            <div class="col-lg-11">
                                                                <asp:DropDownList ID="ddlTypeAdd" runat="server" CssClass="form-control" DataSourceID="SqlDataSourceTypeClass" DataTextField="ctypeclass" DataValueField="id_typeclass" AutoPostBack="True" OnSelectedIndexChanged="ddlTypeAdd_SelectedIndexChanged"></asp:DropDownList>
                                                            </div>                                                
                                                        </div>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                                <br />
                                                <div class="row">                                          
                                                    <div class="col-lg-12">
                                                            <ajaxToolkit:AjaxFileUpload ID="AjaxFileUpload1" runat="server" AllowedFileTypes="jpg"  ViewStateMode="Enabled" 
                                                            OnClientUploadCompleteAll="uploadComplete" OnClientUploadError="OnUploadError" onuploadcomplete="AjaxFileUpload1_UploadComplete"  />    
                                                            <asp:Button ID="btnupload" runat="server" OnClick="btnupload_Click" Text="Save File" style="visibility :hidden " />
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="col-lg-5">
                                                <div class="table-responsive">
                                                    <div class="row" >
                                                        <div class="col-lg-12">                                                
                                                            <asp:GridView ID="GridViewPaintingsNoSurfaces" runat="server" CssClass="table.m table-hover table-bordered " DataSourceID="SqlDataSourcePaintingsNoSurface"  AllowPaging="True" PageSize="10" ShowFooter="true" AutoGenerateColumns="False">
                                                                <Columns>
                                                                    <asp:TemplateField HeaderText="Paintings with no surface assigned">
                                                                        <ItemTemplate >
                                                                            <asp:HiddenField runat="server" ID="hdnID" Value='<%# Eval("ID") %>' />
                                                                            <asp:Label runat="server" ID="lblPainting" Text='<%# Eval("Painting") %>'></asp:Label>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>                                                        
                                                                    <asp:BoundField DataField="Type" HeaderText="Time" SortExpression="Type" />                                                           
                                                                    <asp:TemplateField HeaderText="Surfaces">
                                                                        <ItemTemplate>
                                                                             <asp:ListBox ID="ddlSurfaces" runat="server" CssClass="selectpicker"  DataSourceID="SqlDataSourceSurfaces" SelectionMode="Multiple"  DataTextField="csurface" DataValueField="id_surface" data-container="body" data-live-search="true"></asp:ListBox>           
                                                                        </ItemTemplate>
                                                                        <FooterTemplate>
                                                                            <asp:Button runat="server" ID="btnSaveSurfacesForPaintings" Text="Save Surfaces" CssClass="btn-primary btn form-control" OnClick="btnSaveSurfacesForPaintings_Click" />    
                                                                        </FooterTemplate>
                                                                    </asp:TemplateField>
                                                                </Columns>
                                                                <HeaderStyle CssClass="table-primary" />
                                                                <FooterStyle CssClass="table-primary" />
                                                                <RowStyle CssClass="" />    
                                                                <SelectedRowStyle CssClass="table-active" />
                                                                <PagerStyle CssClass="" />
                                                                <AlternatingRowStyle CssClass="" />
                                                            </asp:GridView>
                                                            <asp:SqlDataSource ID="SqlDataSourcePaintingsNoSurface" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_ListPaintingsWithNoSurfaces" SelectCommandType="StoredProcedure"></asp:SqlDataSource>                              
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>                                       
                                        <br />
                                        <div class="row">                                            
                                        </div>
                                    </div>
                                  </div>
                                  <br />
                                <div class="card " >
                                    <div class="card-header border-secondary"  >
                                        <h4>File System Numbers for Paintings</h4>
                                    </div>
                                    <div class="card-body">
                                                <div class="form-row">
                                                    <div class="col-lg-1">
                                                        <asp:Label ID="Label3" runat="server" Text="Studio" CssClass="text-primary" for="ddlStudios"></asp:Label>
                                                    </div>
                                                    <div class="col-lg-11">
                                                        <asp:DropDownList ID="ddlStudios" runat="server" AppendDataBoundItems="True" DataSourceID="SqlDataSourceStudios" DataTextField="cname" DataValueField="id_store" CssClass="form-control" OnSelectedIndexChanged="ddlStudios_SelectedIndexChanged" AutoPostBack="true">
                                                            <asp:ListItem Value="0">Select</asp:ListItem>
                                                        </asp:DropDownList>
                                                        <asp:SqlDataSource ID="SqlDataSourceStudios" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogStores" SelectCommandType="StoredProcedure">
                                                            <SelectParameters>
                                                                <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                                                            </SelectParameters>
                                                        </asp:SqlDataSource>
                                                    </div>
                                                </div>
                                                <div class="form-row">
                                                    <div class="col-lg-1">
                                                        <asp:Label ID="Label7" runat="server" Text="Painting" CssClass="text-primary" for="ddlPainting"></asp:Label>
                                                    </div>
                                                    <div class="col-lg-11">
                                                        <asp:ListBox runat="server" CssClass="form-control selectpicker" ID="liPaintings" data-size="5"  data-live-search="true" data-live-search-placeholder="Search"  AppendDataBoundItems="true" DataSourceID="SqlDataSourcePaintingCatalog" DataTextField="cpainting" DataValueField="id_painting" AutoPostBack="true" OnSelectedIndexChanged="liPaintings_SelectedIndexChanged" SelectionMode="Multiple" data-max-options="1" title="Select a painting" ></asp:ListBox>
                                                        
                                                        <asp:SqlDataSource ID="SqlDataSourcePaintingCatalog" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogPaintingsNoFilters" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                    </div>
                                                </div>
                                                <div class="form-row">
                                                    <div class="col-lg-1">
                                                            <asp:Label ID="Label8" runat="server" Text="Painted By" CssClass="text-primary" for="ddlArtist"></asp:Label>
                                                     </div>
                                                     <div class="col-lg-11">
                                                            <asp:DropDownList ID="ddlArtist" runat="server" CssClass="form-control" AppendDataBoundItems="true" DataSourceID="SqlDataSourceArtist" DataTextField="cnameartist" DataValueField="id_artist" OnSelectedIndexChanged="ddlArtist_SelectedIndexChanged" AutoPostBack="true" required="required">
                                                                <asp:ListItem Value="0">Select</asp:ListItem>
                                                             </asp:DropDownList>
                                                         <asp:SqlDataSource ID="SqlDataSourceArtist" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogArtist" SelectCommandType="StoredProcedure">                
                                                            <SelectParameters>
                                                                <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                                                            </SelectParameters>
                                                         </asp:SqlDataSource>
                                                         <br />
                                                         <asp:CheckBox ID="chkArtistSendMail" runat="server" Text="" Visible="false" />
                                                         <asp:HiddenField runat="server" ID="hdnArtistEmail" />
                                                    </div>
                                                </div>
                                               
                                                <div class="form-row" >
                                                    <div class="col-lg-12 text-center">
                                                        <style>
                                                            img
                                                            {
                                                            max-width: 50%;
                                                            max-height: 50%;
                                                            }
                                                        </style>
                                                        <br /><br />
                                                        <asp:Image runat="server" ID="img" Visible="false" class="img" /><br /><br />
                                                        <asp:Label runat="server" ID="lblNumberInFIle" CssClass="text-danger"></asp:Label>
                                                    </div>   
                                                </div>   
                                                 
                                                 <div class="form-row" >
                                                    <div class="col-lg-12">
                                                        <asp:Button runat="server" ID="cmdGenerateNumber" Visible="false" Text="Get Number" CssClass="btn btn-primary form-control" OnClick="cmdGenerateNumber_Click" />
                                                    </div>
                                                </div>
                                    </div>
                                </div>

                                </div>
                              </div>
                            </div>                          
                          </div>

                          <div id="modal_painting" class="modal fade">
                            <div class="modal-dialog modal-sm">            
                                <div class="modal-content">
                                    <div class="modal-header">                                        
                                        <button type="button" class="close" data-dismiss="modal">&times;</button>
                                    </div>
                                    <div class="modal-body">   
                                        <div class="row">
                                            <div class="col-md-12 text-center">
                                                <asp:Image ID="Image1" runat="server"  CssClass="img-fluid max-width: 100% height: auto " />
                                            </div>
                                        </div>                                        
                                    </div>   
                                 </div>
                            </div>
                          </div> 
                        <div id="modal_Edit" class="modal fade">
                            <div class="modal-dialog modal-lg">            
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h4 class="text-primary">Edit Painting</h4>
                                        <button type="button" class="close" data-dismiss="modal">&times;</button>
                                    </div>
                                    <div class="modal-body">                      
                                        <div class="form-row">
                                            <div class="col-lg-2">
                                                <asp:HiddenField ID="hdnEditID" runat="server" />
                                                <asp:Label runat="server" ID="lbl" Text="Painting" CssClass="text-primary"></asp:Label>
                                            </div>
                                            <div class="col-lg-10">
                                                <asp:HiddenField runat="server" ID="hdnOldPaintingName" Value="" />
                                                <asp:TextBox runat="server" ID="lblEditPainting" Text="" CssClass="text-dark form-control"></asp:TextBox>
                                            </div>
                                        </div>
                                        <div class="form-row">
                                            <div class="col-lg-2">
                                                <asp:Label runat="server" ID="Label4" Text="Type" CssClass="text-primary"></asp:Label>
                                            </div>
                                            <div class="col-lg-10">
                                                <asp:DropDownList ID="ddlEditTypeChange" runat="server" CssClass="form-control">
                                                    <asp:ListItem Value="0">Select</asp:ListItem>
                                                    <asp:ListItem Value="1">1.5 hours</asp:ListItem>
                                                    <asp:ListItem Value="2">2 hours</asp:ListItem>
                                                    <asp:ListItem Value="3">3 hours</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                            <asp:HiddenField runat="server" ID="hdn_typeclass_change" />
                                        </div>
                                        <div class="form-row">
                                            <div class="col-md-2">
                                                <asp:Label runat="server" ID="Label6" Text="Surfaces" CssClass="text-primary"></asp:Label>
                                            </div>
                                            <div class="col-md-10">
                                                <%--CssClass="selectpicker form-control"
                                                data-size="10"--%>
                                               
                                                <asp:ListBox ID="ddlEditSurfaces" runat="server" CssClass="selectpicker form-control" data-size="10" DataSourceID="SqlDataSourceSurfaces" SelectionMode="Multiple"  DataTextField="csurface" DataValueField="id_surface"  title="Select at least 1 surface" data-selected-text-format="count > 3" data-live-search="true"></asp:ListBox>                                                
                                                <asp:SqlDataSource ID="SqlDataSourceSurfaces" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogSurfaces" SelectCommandType="StoredProcedure"></asp:SqlDataSource>                        
                                            </div>
                                        </div>
                                        <br />
                                        <div class="form-row">
                                            <div class="col-md-12 text-center">
                                                <asp:Image ID="imgEdit" runat="server"  CssClass="img-fluid max-width: 100% height: auto " />
                                            </div>                                            
                                        </div>
                                        <div class="form-row">
                                            <div class="col-md-12 text-center">
                                                <asp:Label runat="server" ID="lblMsgEdit"></asp:Label>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="modal-footer">                                           
                                        <asp:Button runat="server" ID="btnSaveEditPainting" CssClass="btn btn-primary form-control" OnClick="btnSaveEditPainting_Click" Text="Save" />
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

                        <asp:HiddenField ID="hdnRow" runat="server" />

                        <asp:SqlDataSource ID="SqlDataSourcePaintings" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_PaintingInventory" SelectCommandType="StoredProcedure" >
                            <SelectParameters>
                                <asp:SessionParameter Name="Busqueda" SessionField="search" Type="String" />
                                <asp:ControlParameter ControlID="ddlTypeClass" Name="id_TypeClass" PropertyName="SelectedValue" Type="Int32" />
                            </SelectParameters>
                        </asp:SqlDataSource>
                        <asp:SqlDataSource ID="SqlDataSourceTypeClass" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_CatalogTypeClasses" SelectCommandType="StoredProcedure"></asp:SqlDataSource>                        
                  
         </div>
    </div>
</asp:Content>
