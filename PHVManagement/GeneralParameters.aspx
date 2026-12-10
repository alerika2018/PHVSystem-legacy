<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="GeneralParameters.aspx.cs" Inherits="PHVManagement.GeneralParameters" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">


    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">            
            
            <div class="card border-secondary">
                <div class="card-header">
                    System Title
                </div>
                <div class="card-body">
                    <div class="form-group">                        
                        <input id="txtTitle" runat="server" type="text" class="form-control" placeholder="insert the title for the navigation bar" maxlength="15"  />
                        <small class="form-text text-muted">15 characters max</small>
                    </div>
                </div>
            </div>
            <br />
            <div class="card border-secondary">
                <div class="card-header">
                    Email Account(s) Password
                </div>
                <div class="card-body">
                     <asp:GridView ID="GridStores" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSourceStores" CssClass="table table-hover table-bordered table-condensed"  >
                         <Columns>     
                            <asp:BoundField DataField="Store" HeaderText="Studio" ReadOnly="True" SortExpression="Store" />                                                    
                            <asp:BoundField DataField="Mail" HeaderText="Email" ReadOnly="True" SortExpression="Mail" />                                                    
                            <asp:TemplateField HeaderText="Password" >
                                <ItemTemplate >
                                    <asp:TextBox ID="txtPassword" type="text"  runat="server" Text="" TextMode="Password"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>                    
                            <asp:TemplateField HeaderText="Confirm Password" >
                                <ItemTemplate >
                                    <asp:TextBox ID="txtConfirmPassword" type="text"  runat="server" Text="" TextMode="Password"></asp:TextBox>                                    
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
                     <asp:SqlDataSource ID="SqlDataSourceStores" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_Stores" SelectCommandType="StoredProcedure">
                        <SelectParameters>
                            <asp:SessionParameter Name="id_System" SessionField="id_system" Type="Int32" />
                        </SelectParameters>
                    </asp:SqlDataSource> 
                </div>
            </div>
            <br />
            <div class="card border-secondary">
                <div class="card-header">
                    Inventory Notifications
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-lg-2">
                            <asp:Label runat="server" Text="Email account(s)" CssClass="text-primary"></asp:Label>
                        </div>
                        <div class="col-lg-10">
                            <asp:TextBox runat="server" ID="txtEmailAccountsInventoryNotifications" CssClass="form-control"></asp:TextBox>
                        </div>
                    </div>
                </div>
            </div>
            <br />

            <div class="form-group">
                <div class="row">
                    <div class="col-lg-12 text-center">
                        <asp:Button ID="cmdSave" runat="server" Text="Save" CssClass="btn-primary btn btn-lg" OnClick="cmdSave_Click" ></asp:Button>          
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
