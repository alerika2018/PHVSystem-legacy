<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ProductMeassures.aspx.cs" Inherits="PHVManagement.ProductMeassures" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
     <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">
        <div class="table-responsive">
                         <div class="container">
                            <div class="row">
                              <div class="col-md-12">
                                
                                     
                                    <asp:GridView ID="GridViewMeassures" runat="server" AutoGenerateColumns="False" ssClass="table.m table-hover table-bordered " DataKeyNames="id_ProductMeassure" DataSourceID="SqlDataSourceMeassures" ShowHeader="true" >
                                        <Columns>                    
                                             <asp:TemplateField>
                                                    <HeaderTemplate>
                                                        <asp:Button ID="btnNew" runat="server" CommandName="New" Text="New" CssClass="btn btn-secondary btn-sm" onclick="btnNew_Click" UseSubmitBehavior="false" />
                                                    </HeaderTemplate>
                                                    <ItemTemplate>
                                                        <asp:Button ID="btnEdit" runat="server" CommandName="Edit" Text="Edit" CssClass="btn btn-primary btn-sm" onclick="btnEdit_Click" UseSubmitBehavior="false" />
                                                    </ItemTemplate>
                                             </asp:TemplateField>                                             
                                            <asp:TemplateField HeaderText="Meassure">
                                                <ItemTemplate>
                                                    <asp:HiddenField ID="hdnId" runat="server" Value='<%# Bind("id_ProductMeassure") %>' />
                                                    <asp:TextBox ID="txtMeassure" runat="server" Text='<%# Bind("cProductMeassure") %>'></asp:TextBox>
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
                            <asp:SqlDataSource ID="SqlDataSourceMeassures" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogProductMeassure" SelectCommandType="StoredProcedure">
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
                                            <div class="table text-center form-group">
                                                <div class="row">
                                                    <div class="col">
                                                        <asp:Label ID="Label1" runat="server" Cssclass="text-primary" Text="Meassure"></asp:Label>
                                                    </div>
                                                    <div class="col">
                                                        <asp:TextBox ID="txtMeassureEdit" runat="server" CssClass="form-control" required="required"></asp:TextBox>
                                                    </div>
                                                    <div class="col" >
                                                        <asp:CheckBox ID="chkEnabledEdit" runat="server" CssClass=" text-primary" Text="Enabled" Enabled="true" />
                                                    </div>
                                                </div>
                                                <div class="row">                                                   
                                                    <br />
                                                    
                                                </div>
                                                <div class="row">
                                                     <div class="col">
                                                         <asp:Label ID="lblSaveMsg" runat="server" CssClass="text-danger" Text="" Visible="true"></asp:Label>
                                                     </div>
                                                 </div>
                                                 <div class="row">
                                                     <div class="col" >                                                         
                                                          <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-primary" OnClick="btnSave_Click"  UseSubmitBehavior="true" />                                                            
                                                     </div>
                                                     <div class="col">
                                                         <asp:Button ID="btnCloseNewSave" runat="server" Text="Close" class="btn btn-secondary" UseSubmitBehavior="false" OnClick="btnCloseNewSave_Click"/>                                                         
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
