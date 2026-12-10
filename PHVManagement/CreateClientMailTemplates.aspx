<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CreateClientMailTemplates.aspx.cs" Inherits="PHVManagement.CreateClientMailTemplates" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
     <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">                                  
						<div class="table-responsive">
                         <div class="container">
                            <div class="row">
                              <div class="col-lg-12">
                                 <asp:GridView ID="GridViewTemplates" runat="server" CssClass="table.m table-hover table-bordered" AutoGenerateColumns="False" DataSourceID="SqlDataSourceTemplates" ShowFooter="True">
                                    <Columns>    
                                        <asp:TemplateField>
                                                <HeaderTemplate>
                                                    <asp:Button ID="btnNew" runat="server" CommandName="New" Text="New" CssClass="btn btn-secondary btn-sm" onclick="btnNew_Click" UseSubmitBehavior="false" />
                                                </HeaderTemplate>
                                                <ItemTemplate>
                                                    <asp:Button ID="btnEdit" runat="server" CommandName="Edit" Text="Edit" CssClass="btn btn-primary btn-sm" onclick="btnEdit_Click" UseSubmitBehavior="false" />
                                                </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="ID" HeaderText="" SortExpression="ID" ItemStyle-ForeColor="Transparent" >
                                            <ItemStyle ForeColor="Transparent"></ItemStyle>
                                        </asp:BoundField>
                                        <asp:BoundField DataField="Template" HeaderText="Template" SortExpression="Template" />
                                        <asp:TemplateField HeaderText="Enabled">
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkEnabled" Enabled="false" runat="server" Checked='<%# Bind("Enabled") %>' />                                            
                                            </ItemTemplate>
                                        </asp:TemplateField>                                        
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Button ID="cmdDelete" runat="server" CssClass="btn-danger btn-danger" Text="Delete" OnClick="cmdDelete_Click"  />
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

                                <asp:SqlDataSource ID="SqlDataSourceTemplates" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetListCustomerMailsTemplates" SelectCommandType="StoredProcedure">
                                    <SelectParameters>
                                        <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                    </SelectParameters>
                                </asp:SqlDataSource>
                                <asp:HiddenField ID="hdnRow" runat="server" />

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

                                  <div id="modal_Edit" class="modal fade" data-backdrop="static" data-keyboard="false" >
                                        <div class="modal-dialog modal-md">            
                                            <div class="modal-content">
                                                <div class="modal-header">
                                                    <h4><asp:Label runat="server" CssClass="modal-title text-primary" ID="lblChangeTitle"></asp:Label></h4>
                                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                </div>
                                                <div class="modal-body">                      
                                                    <div class="form-row">
                                                        <div class="col-md-1"></div>
                                                        <div class="col-md-1">
                                                            <asp:Label ID="lblId" runat="server" Text="" CssClass="text-primary"></asp:Label>
                                                            <asp:Label ID="Label1" runat="server" Text="Template Name" CssClass="text-primary"></asp:Label>
                                                        </div>
                                                        <div class="col-md-9">
                                                            <asp:TextBox ID="txtTemplateName" runat="server" required="required"></asp:TextBox>
                                                        </div>
                                                        <div class="col-md-1"></div>
                                                    </div>
                                                    <div class="form-row">
                                                        <div class="col-md-1"></div>
                                                        <div class="col-md-1">
                                                            <asp:Label ID="Label2" runat="server" Text="Enabled" CssClass="text-primary"></asp:Label>
                                                        </div>
                                                        <div class="col-md-9">
                                                            <asp:CheckBox ID="chkEnabled" runat="server" />
                                                        </div>
                                                        <div class="col-md-1"></div>
                                                    </div>
                                                </div>
                                                <div class="modal-footer">                    
                                                    <asp:button ID="btnSaveEdit" runat="server" CssClass="btn btn-primary" Text="Save" OnClick="btnSaveEdit_Click" ></asp:button>
                                                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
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
                                </div>
                              </div>
                            </div>                          
                         </div>
                    
         </div>
    </div>
</asp:Content>
