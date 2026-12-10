<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Surfaces.aspx.cs" Inherits="PHVManagement.Surfaces" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">                     
						<div class="table-responsive">
                            <div class="container">
                                <div class="row">
                                    <div class="col-lg-12">
                                        <asp:GridView ID="GridViewSurfaces" runat="server" AutoGenerateColumns="False" CssClass="table.m table-hover table-bordered "  DataSourceID="SqlDataSourceSurfaces"  >
                                                    <Columns>                 
                                                        <asp:TemplateField HeaderText="Surface">
                                                            <HeaderTemplate>
                                                                <asp:Button ID="cmdAddSurface" runat="server" Text="Add Surface" CssClass="btn btn-secondary" OnClick="cmdAddSurface_Click" />
                                                            </HeaderTemplate>
                                                            <ItemTemplate >
                                                                <asp:HiddenField runat="server" ID="hdnID" Value='<%# Eval("ID") %>' />
                                                                <asp:Label runat="server" ID="lblSurface" Text='<%# Eval("Surface") %>'></asp:Label>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:BoundField DataField="Products" HeaderText="Products" SortExpression="Products" />
                                                        <asp:BoundField DataField="Paintings" HeaderText="Paintings" SortExpression="Paintings" />                                                        
                                                        <asp:TemplateField >
                                                            <ItemTemplate>
                                                                <asp:Button id="cmdDelete" runat="server" Text="Delete" CssClass="btn btn-danger" OnClick="cmdDelete_Click" />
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
                                        <asp:SqlDataSource ID="SqlDataSourceSurfaces" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetSurfaces" SelectCommandType="StoredProcedure">                
                                            <SelectParameters>
                                                <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                                            </SelectParameters>
                                        </asp:SqlDataSource>
                                    </div>
                                </div>
                            </div>                          
                         </div>
         </div>
    </div>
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

     <div id="modal_Add" class="modal fade" data-backdrop="static" data-keyboard="false" >
        <div class="modal-dialog modal-sm">            
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title text-primary">Add New Surface</h4>
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                </div>
                <div class="modal-body">                      
                    <div class="row">
                        <div class="col-lg-3">
                            <asp:Label runat="server" Text="Surface" CssClass="text-primary"></asp:Label>
                        </div>
                        <div class="col-lg-9">
                            <asp:TextBox runat="server" ID="txtSurface" CssClass="form-control"></asp:TextBox>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">                    
                    <asp:Button runat="server" ID="cmdNewSurface" OnClick="cmdNewSurface_Click" CssClass="btn btn-primary" Text="Add" />
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>        
    </div>

    <div id="modal_Delete" class="modal fade" data-backdrop="static" data-keyboard="false" >
        <div class="modal-dialog modal-sm">            
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title text-primary">Message</h4>
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                </div>
                <div class="modal-body">                      
                    <asp:Label ID="lblDeleteMsg" runat="server" Text="You're going to permanently delete a bouns, do you want to continue?"></asp:Label>
                </div>
                 <div class="modal-footer">   
                    <asp:Button ID="cmdConfirmDelete" runat="server" Text="Delete" CssClass="btn btn-primary" OnClick="cmdConfirmDelete_Click"  UseSubmitBehavior="false" />
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>        
    </div>
</asp:Content>
