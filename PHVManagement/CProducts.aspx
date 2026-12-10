<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CProducts.aspx.cs" Inherits="PHVManagement.CProducts" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
     <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">
            <div class="table-responsive">
                         <div class="container">
                            <div class="row">
                                <div class="col-lg-12">
                                    <asp:label runat="server" Text="Search by Category" CssClass="text-primary"></asp:label>
                                </div>
                            </div>                             
                            <div class="row">
                                <div class="col-lg-12">
                                    <asp:DropDownList ID="ddlCategories" CssClass="form-control" runat="server" AppendDataBoundItems="true" DataSourceID="SqlDataSourceCategories" DataTextField="cproductcategory" DataValueField="id_productcategory" AutoPostBack="true" OnSelectedIndexChanged="ddlCategories_SelectedIndexChanged">
                                        <asp:ListItem Value="0" Selected="True">Select</asp:ListItem>
                                    </asp:DropDownList>                                    
                                </div>
                            </div>
                             <hr />
                            <div class="row">
                              <div class="col-lg-12">
                                    <h4><strong><asp:Label ID="lblMsgPage" runat="server" Text="" CssClass="text-danger"></asp:Label></strong></h4>
                                    <asp:GridView ID="GridViewProducts" runat="server" CssClass="table.m table-hover table-bordered " AutoGenerateColumns="False" DataKeyNames="id_Product" DataSourceID="SqlDataSourceProductos" OnRowCommand="GridViewProducts_RowCommand" >
                                        <Columns>                    
                                            <asp:TemplateField>
                                                    <HeaderTemplate>
                                                        <asp:Button ID="btnNew" runat="server" CommandName="New" Text="New" CssClass="btn btn-secondary btn-sm" onclick="btnNew_Click" UseSubmitBehavior="false" />
                                                    </HeaderTemplate>
                                                    <ItemTemplate>
                                                        <asp:Button ID="btnEdit" runat="server" CommandName="Edit" Text="Edit" CssClass="btn btn-primary btn-sm" onclick="btnEdit_Click" UseSubmitBehavior="false" />
                                                    </ItemTemplate>
                                             </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Product">
                                                <ItemTemplate>
                                                    <asp:Hiddenfield ID="hdnID" runat="server" Value='<%# Bind("id_Product") %>'></asp:Hiddenfield>
                                                    <asp:Label ID="lblProduct" runat="server" Text='<%# Bind("Product") %>'></asp:Label>
                                                </ItemTemplate>                      
                                            </asp:TemplateField>                                            
                                           
                                            <asp:BoundField DataField="Category" HeaderText="Category" SortExpression="Category" ReadOnly="True" />
                                            <asp:BoundField DataField="Supplier" HeaderText="Supplier" SortExpression="Supplier" ReadOnly="True" />
                                            <asp:BoundField DataField="Meassure" HeaderText="Meassure" SortExpression="Meassure" ReadOnly="True" />
                                            <asp:BoundField DataField="CC" HeaderText="CC" SortExpression="CC" ReadOnly="True" />
                                            <asp:BoundField DataField="Min Stock" HeaderText="Min Stock" SortExpression="Min Stock" ReadOnly="True" />                                                                                
                                            <asp:TemplateField HeaderText="">
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="chkEnabled" Enabled="false" runat="server" Checked='<%# Bind("bEnabled") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>    
                                            <asp:TemplateField HeaderText="">
                                                <ItemTemplate>                                                     
                                                    <button type="button" id="cmdImgRV" style="background-color:transparent; border-color:transparent;"  onserverclick="image_Click"  runat="server"  UseSubmitBehavior="false">                                                     
                                                        <asp:Image ID="imgPic" runat="server" ImageUrl='<%# Bind("Url") %>' Width="42px" Height="46px"  />
                                                    </button>  
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:Hiddenfield ID="hdnid_surface" runat="server" Value='<%# Bind("id_Surface") %>'></asp:Hiddenfield>
                                                    <asp:Label ID="lblSurface" runat="server" Text='<%# Bind("Surface") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:Button ID="cmdDelete" runat="server" Text="Delete" OnClick="cmdDelete_Click" UseSubmitBehavior="false" CssClass="btn btn-danger btn-sm" ToolTip="Delete"/>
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
                                        <asp:SqlDataSource ID="SqlDataSourceProductos" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogProducts" SelectCommandType="StoredProcedure">
                                            <SelectParameters>
                                                <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                                <asp:ControlParameter Name="id_productcategory" ControlID="ddlCategories" DefaultValue="0" />
                                            </SelectParameters>
                                        </asp:SqlDataSource>
                                        
                                    <asp:HiddenField ID="hdnRow" runat="server" />
                               </div>  
                             </div>
                        </div> 
            </div> 
                                    <div id="modal_product" class="modal fade">
                                        <div class="modal-dialog modal-sm">            
                                            <div class="modal-content">
                                                <div class="modal-header">                                        
                                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                </div>
                                                <div class="modal-body text-center">                      
                                                    <asp:Image ID="Image1" runat="server"  CssClass="img-fluid max-width: 100% height: auto " />
                                                </div>   
                                             </div>
                                        </div>
                                      </div> 


                                    <div id="modal_change" class="modal fade" data-backdrop="static" data-keyboard="false" >
                                        <div class="modal-dialog modal-sm">            
                                            <div class="modal-content">
                                                <div class="modal-header">
                                                    <h4 class="modal-title text-primary">Message</h4>
                                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                </div>
                                                <div class="modal-body">                      
                                                    <asp:Label ID="lblDeleteMsg" runat="server" Text=""></asp:Label>
                                                </div>
                                                 <div class="modal-footer">   
                                                    <asp:Button ID="cmdConfirmDelete" runat="server" Text="Delete" CssClass="btn btn-primary" OnClick="cmdConfirmDelete_Click"  UseSubmitBehavior="false" />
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

                                      <asp:UpdatePanel runat="server" ID="updatePanelTop" UpdateMode="Conditional" ChildrenAsTriggers="True" >
                                            <ContentTemplate>
                                                  <div id="modal_edit_new" class="modal fade" data-backdrop="static" data-keyboard="false"  >
                                                      <div class="modal-dialog modal-md">
                                                          <div class="modal-content">
                                                              <div class="modal-header">
                                                                  <h4><asp:Label ID="lblEditSaveTitle" runat="server" CssClass="text-primary"></asp:Label></h4>
                                                                  <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                              </div>
                                                              <asp:UpdatePanel runat="server">
	                                                                <ContentTemplate>
                                                                          <div class="modal-body">
                                                                              <%-- <div class="content form-group mx-2">--%>
                                                                                  <div class="row">
                                                                                        <div class="col-lg-3">                                                                                            
                                                                                            <asp:HiddenField ID="lblId" runat="server" />
                                                                                            <asp:Label ID="Label1" runat="server" Text="Product" CssClass="text-primary" ></asp:Label>
                                                                                        </div>
                                                                                        <div class="col-lg-9">                                                                                            
                                                                                            <input type="text" id="txtProductNew" runat="server" Class="form-control" required="required" />                                                                                            
                                                                                        </div>
                                                                                   </div>
                                                                                 <div class="row">
                                                                                        <div class="col-lg-3">
                                                                                            <asp:Label ID="Label2" runat="server" Text="Category" CssClass="text-primary" ></asp:Label>
                                                                                        </div>
                                                                                        <div class="col-lg-9">
                                                                                            <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control" AppendDataBoundItems="True" DataSourceID="SqlDataSourceCategories" DataTextField="cproductcategory" DataValueField="id_productcategory" required="required">
                                                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                                            </asp:DropDownList>
                                                                                            <asp:SqlDataSource ID="SqlDataSourceCategories" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogProductCategoriesEnabled" SelectCommandType="StoredProcedure">
                                                                                                <SelectParameters>
                                                                                                    <asp:SessionParameter Name="id_system" Type="Int32" SessionField="id_system"/>
                                                                                                </SelectParameters>
                                                                                            </asp:SqlDataSource>
                                                                                        </div>
                                                                                   </div>
                                                                                  <div class="row">
                                                                                      <div class="col-lg-3">
                                                                                          <asp:Label ID="Label3" runat="server" Text="Supplier" CssClass="text-primary" ></asp:Label>
                                                                                      </div>
                                                                                      <div class="col-lg-9">
                                                                                          <asp:DropDownList ID="ddlSupplier" runat="server" CssClass="form-control" AppendDataBoundItems="True" DataSourceID="SqlDataSourceSuppliers" DataTextField="cProductSupplier" DataValueField="id_ProductSupplier" required="required">
                                                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                                          </asp:DropDownList>
                                                                                          <asp:SqlDataSource ID="SqlDataSourceSuppliers" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogProductSuppliesEnabled" SelectCommandType="StoredProcedure">
                                                                                               <SelectParameters>
                                                                                                    <asp:SessionParameter Name="id_system" Type="Int32" SessionField="id_system"/>
                                                                                                </SelectParameters>
                                                                                          </asp:SqlDataSource>
                                                                                      </div>
                                                                                  </div>
                                                                                  <div class="row">
                                                                                      <div class="col-lg-3">
                                                                                          <asp:Label ID="Label4" runat="server" Text="Meassure" CssClass="text-primary" ></asp:Label>
                                                                                      </div>
                                                                                      <div class="col-lg-9">
                                                                                          <asp:DropDownList ID="ddlMeassure" runat="server" CssClass="form-control" AppendDataBoundItems="True" DataSourceID="SqlDataSourceMeassure" DataTextField="cProductMeassure" DataValueField="id_ProductMeassure" required="required">
                                                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                                          </asp:DropDownList>
                                                                                          <asp:SqlDataSource ID="SqlDataSourceMeassure" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogProductMeassureEnabled" SelectCommandType="StoredProcedure">
                                                                                               <SelectParameters>
                                                                                                    <asp:SessionParameter Name="id_system" Type="Int32" SessionField="id_system"/>
                                                                                                </SelectParameters>
                                                                                          </asp:SqlDataSource>
                                                                                      </div>
                                                                                  </div>
                                                                                  <div class="row">
                                                                                      <div class="col-lg-3">
                                                                                          <asp:Label ID="Label5" runat="server" Text="CC" CssClass="text-primary" ></asp:Label>
                                                                                      </div>
                                                                                      <div class="col-lg-9">
                                                                                          <asp:TextBox type="number" id="txtCC" runat="server" Class="form-control" required="required" min="0" step="1" pattern="[0-9]" title="Numbers only"></asp:TextBox>
                                                                                      </div>
                                                                                  </div>
                                                                                  <div class="row">
                                                                                      <div class="col-lg-3">
                                                                                          <asp:Label ID="Label6" runat="server" Text="Min in Stock" CssClass="text-primary" ></asp:Label>
                                                                                      </div>
                                                                                      <div class="col-lg-9">
                                                                                          <asp:TextBox  type="number" id="txtMinStock" runat="server" Class="form-control" required="required" min="0" step="1" pattern="[0-9]" title="Numbers only" ></asp:TextBox>
                                                                                      </div>
                                                                                   </div>                                                                       
                                                                                  <div class="row">
                                                                                      <div class="col-lg-3">
                                                                                          <asp:Label ID="Label8" runat="server" Text="Product image" CssClass="text-primary" ></asp:Label>
                                                                                      </div>
                                                                                      <div class="col-lg-9">
                                                                                          <asp:FileUpload ID="FileUpload1" runat="server" CssClass="form-control"  required="required"  />
                                                                                      </div>
                                                                                  </div>
                                                                                  <div class="row">
                                                                                      <div class="col-lg-3">
                                                                                          <asp:Label ID="Label7" runat="server" Text="Enabled" CssClass="text-primary" ></asp:Label>
                                                                                      </div>
                                                                                      <div class="col-lg-9">
                                                                                          <asp:CheckBox ID="chkEnabled" runat="server"/>
                                                                                      </div>
                                                                                   </div>
                                                                                   <div runat="server" id="div_Surface" class="row">
                                                                                        <div class="col-lg-3">
                                                                                            <asp:Label ID="Label9" runat="server" Text="Surface" CssClass="text-primary" ></asp:Label>
                                                                                      </div>
                                                                                      <div class="col-lg-9">
                                                                                          <asp:DropDownList ID="ddlSurface" runat="server" CssClass="form-control" AppendDataBoundItems="True" DataSourceID="SqlDataSourceSurfaces" DataTextField="cSurface" DataValueField="id_Surface" >
                                                                                                <asp:ListItem Value="0">Select</asp:ListItem>
                                                                                          </asp:DropDownList>
                                                                                          <asp:SqlDataSource ID="SqlDataSourceSurfaces" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogSurfaces" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                                                      </div>
                                                                                    </div>                                                                                      
                                                                              <%--</div> --%>
                                                                          </div>

                                                                          <div class="modal-footer">         
                                                                               <div class="container text-center">
                                                                                    <div class="row">
                                                                                        <div class="col-lg-12">
                                                                                            <h4><strong><asp:Label ID="lblmsgStatic" runat="server" Text="" CssClass="text-danger"></asp:Label></strong></h4>
                                                                                        </div>
                                                                                    </div>
                                                                                    <div class="row">
                                                                                        <div class="col-lg-6">                                    
                                                                                            <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-primary" OnClick="btnSave_Click"  UseSubmitBehavior="true"/>
                                                                                        </div>
                                                                                        <div class="col-lg-6">
                                                                                            <asp:Button ID="btnCloseNewSave" runat="server" Text="Close" class="btn btn-secondary" UseSubmitBehavior="false" OnClick="btnCloseNewSave_Click"/>
                                                                                        </div>
                                                                                    </div>
                                                                                </div>                                                                                                                                         
                                                                          </div>
                                                                    </ContentTemplate>
                                                                       <Triggers>      
                                                                           <asp:AsyncPostBackTrigger ControlID="btnCloseNewSave" EventName="click" />      
                                                                           <asp:PostBackTrigger ControlID="btnSave" />
                                                                       </Triggers>
                                                              </asp:UpdatePanel>
                                                          </div>
                                                      </div>
                                                    </div>
                                            </ContentTemplate>
                                              
                                        </asp:UpdatePanel>
                                
                              
                                                     
                                
         </div>
    </div>
</asp:Content>
