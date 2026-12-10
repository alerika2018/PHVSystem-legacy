<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ProductCategory.aspx.cs" Inherits="PHVManagement.ProductCategory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
     <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">
          <div class="table-responsive">
                         <div class="container">
                            <div class="row">
                              <div class="col-md-12">
                              
                                     
                                    <asp:GridView ID="GridViewCategories" runat="server" AutoGenerateColumns="False" CssClass="table.m table-hover table-bordered " DataKeyNames="id_productcategory" DataSourceID="SqlDataSourceCategories" ShowHeader="true"  OnRowCommand="GridViewCategories_RowCommand">
                                        <Columns>                    
                                          <asp:TemplateField>
                                                <HeaderTemplate>
                                                    <asp:Button ID="btnNew" runat="server" CommandName="New" Text="New" CssClass="btn btn-secondary btn-sm" onclick="btnNew_Click" UseSubmitBehavior="false" />
                                                </HeaderTemplate>
                                                <ItemTemplate>
                                                    <asp:Button ID="btnEdit" runat="server" CommandName="Edit" Text="Edit" CssClass="btn btn-primary btn-sm" onclick="btnEdit_Click" UseSubmitBehavior="false" />
                                                </ItemTemplate>
                                           </asp:TemplateField>                                          
                                            <asp:TemplateField HeaderText="Category">
                                                <ItemTemplate>
                                                    <asp:HiddenField ID="hdnId" runat="server" Value='<%# Bind("id_productcategory") %>' />
                                                    <asp:TextBox ID="txtCategory" runat="server" Text='<%# Bind("cProductCategory") %>' />
                                                </ItemTemplate>    
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Enabled">
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="chkEnabled" runat="server" Checked='<%# Bind("bEnabled") %>' Enabled="false"/>
                                                </ItemTemplate>                                            
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Products">
                                                <ItemTemplate>
                                                    <asp:label ID="lblProducts" runat="server" Text='<%# Bind("Products") %>' />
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
                                </div>
                              </div>
                            </div>                          
                          </div>
                          <asp:SqlDataSource ID="SqlDataSourceCategories" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogProductCategories" SelectCommandType="StoredProcedure">
                                <SelectParameters>
                                    <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                </SelectParameters>
                          </asp:SqlDataSource>
                          <asp:HiddenField ID="hdnRow" runat="server" />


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

                     <asp:UpdatePanel runat="server" ID="updatePanelTop" UpdateMode="Conditional" ChildrenAsTriggers="True">
                        <ContentTemplate>
                            <div id="modal_New_Edit" class="modal fade" data-backdrop="static" data-keyboard="false" >
                                <div class="modal-dialog modal-m">            
                                    <div class="modal-content">
                                        <div class="modal-header">
                                            <asp:Label ID="lblMsgNew_Edit" runat="server" Cssclass="modal-title text-primary"></asp:Label>
                                            <button type="button" class="close" data-dismiss="modal">&times;</button>
                                        </div>
                                        <div class="modal-body">          
                                            <asp:UpdatePanel runat="server">
	                                         <ContentTemplate>
                                                <asp:Label ID="lblIdEdit" runat="server" Visible="false"></asp:Label>
                                                <div class="">
                                                    <div class="form-group row">
                                                        <div class="col-md-4">
                                                            <asp:Label ID="Label1" runat="server" Cssclass="col-form-label text-primary" Text="Category"></asp:Label>
                                                        </div>
                                                        <div class="col-md-4">
                                                            <asp:TextBox ID="txtCategoryEdit" runat="server" CssClass="form-control" required="required"></asp:TextBox>
                                                        </div>
                                                        <div class="col-md-4" >
                                                            <asp:CheckBox ID="chkEnabledEdit" runat="server" Text="Enabled" CssClass="form-control text-primary"  />                                                            
                                                        </div>
                                                    </div>
                                                   <hr />
                                                    <div class="form-group row">
                                                         <div class="col-md">
                                                             <asp:Label ID="lblSaveMsg" runat="server" CssClass="text-danger" Text="" Visible="true"></asp:Label>
                                                         </div>
                                                     </div>
                                                     <div class="form-group row text-center">
                                                         <div class="col-md-6" >                                                         
                                                              <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="form-control btn btn-primary" OnClick="btnSave_Click"  UseSubmitBehavior="true" />                                                            
                                                         </div>
                                                         <div class="col-md-6">
                                                             <asp:Button ID="btnCloseNewSave" runat="server" Text="Close" class="form-control btn btn-secondary" UseSubmitBehavior="false" OnClick="btnCloseNewSave_Click"/>                                                         
                                                         </div>
                                                     </div>
                                                </div>
                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                             
                                        </div>
                                      
                                    </div>
                                </div>
                            </div> 
                        </ContentTemplate>
                    </asp:UpdatePanel> 
         </div>
    </div>
</asp:Content>
