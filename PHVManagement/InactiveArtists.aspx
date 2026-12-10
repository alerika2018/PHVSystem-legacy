<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="InactiveArtists.aspx.cs" Inherits="PHVManagement.InactiveArtists" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

 <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">
            <div class="table-responsive">
                         <div class="container">
                            <div class="row">
                              <div class="col-md-12">
                                
                                    <asp:GridView ID="GridViewArtist" AllowPaging="true" PageSize="10"  runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource1"  CssClass="table table-hover table-bordered table-condensed" >
                                        <Columns>
                                                <asp:TemplateField HeaderText="Name">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblName" runat="server" Text='<%# Bind("Name") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>                                                
                                                <asp:BoundField DataField="Mobile" HeaderText="Mobile" SortExpression="Mobile" />
                                                <asp:BoundField DataField="Mail" HeaderText="Mail" SortExpression="Mail" />
                                                <%--<asp:BoundField DataField="Adress" HeaderText="Adress" SortExpression="Adress" />
                                                <asp:BoundField DataField="State" HeaderText="State" SortExpression="State" />
                                                <asp:BoundField DataField="City" HeaderText="City" SortExpression="City" />
                                                <asp:BoundField DataField="Zip code" HeaderText="Zip code" SortExpression="Zip code" />                        
                                                <asp:BoundField DataField="Birthday" HeaderText="Birthday" SortExpression="Birthday" />--%>
                                                <asp:BoundField DataField="Init date" HeaderText="Init date" ReadOnly="True" SortExpression="Init date" />
                                                <asp:BoundField DataField="End date" HeaderText="End date" ReadOnly="True" SortExpression="End date" />
                                                <asp:TemplateField>
                                                    <ItemTemplate>
                                                        <asp:Button ID="cmdActivate" runat="server" Text="Activate Artist" CssClass="btn btn-primary" OnClick="cmdActivate_Click" UseSubmitBehavior="false"/>
                                                        <asp:Label ID="lblId" runat="server" Text='<%# Bind("id") %>' CssClass="text-white"></asp:Label>                                                         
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

                          <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>"
                          SelectCommand="Spd_BS_ArtistsInActive" SelectCommandType="StoredProcedure">
                              <SelectParameters>
                                   <asp:SessionParameter Name="id_System" SessionField="id_system" Type="Int32" />
                              </SelectParameters>
                          </asp:SqlDataSource>
         </div>
    </div>


<asp:UpdatePanel runat="server" ID="updatePanelTop" UpdateMode="Conditional" ChildrenAsTriggers="True">
<ContentTemplate>
        <div id="modal_Activate" class="modal fade" data-backdrop="static" data-keyboard="false" >
        <div class="modal-dialog modal-md">            
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title text-primary">Reactivate Artist</h4>
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                </div>
                <div class="modal-body">                      
                    <h4><asp:Label runat="server" ID="lblReactivateName"></asp:Label></h4>
                </div>
               
                 <div class="modal-footer">                    
                    <div class="container text-center">
                            <div class="row">
                                <div class="col-12">
                                    <asp:UpdatePanel runat="server" >
                                        <ContentTemplate>
                                            <h4><strong><asp:Label ID="lblmsgStatic" runat="server" Text="" CssClass="text-danger"></asp:Label></strong></h4>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-6">            
                                     <asp:UpdatePanel runat="server" >
                                        <ContentTemplate>
                                            <asp:Button runat="server" Text="Reactivate" CssClass="btn btn-primary btn-md" id="btnReActivate" OnClick="btnReActivate_Click" />                                                                
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                                <div class="col-6">
                                    <asp:Button runat="server" Text="Close" CssClass="btn btn-secondary" id="btnClose" OnClick="btnClose_Click" UseSubmitBehavior="false" />      
                                    <%--<button type="button" class="btn btn-secondary" runat="server" data-dismiss="modal">Close</button>--%>
                                </div>
                            </div>
                        </div>
                    </div>
            </div>
        </div>        
    </div>
</ContentTemplate>
</asp:UpdatePanel> 

 <asp:HiddenField ID="hdnRow" runat="server" />
 <asp:HiddenField ID="hdn_id_artist" runat="server" />

</asp:Content>
