<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Bonus.aspx.cs" Inherits="PHVManagement.Bonus" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
     <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">
        
          <%--  <asp:UpdatePanel runat="server" ID="updatePanelTop" UpdateMode="Conditional" ChildrenAsTriggers="True">
                <ContentTemplate>--%>
                <div class="table-responsive">
                         <div class="container">
                            <div class="row">
                              <div class="col-md-12">
                                
                                    <nav>
                                      <div class="nav nav-tabs" id="nav-tab" role="tablist">
                                        <a class="nav-item nav-link active" id="nav-home-tab" data-toggle="tab" href="#nav-newBonus" role="tab" aria-controls="nav-home" aria-selected="true">New Bonus</a>
                                        <a class="nav-item nav-link" id="nav-profile-tab" data-toggle="tab" href="#nav-savedBonus" role="tab" aria-controls="nav-profile" aria-selected="false">Saved Bonus</a>                                        
                                      </div>
                                    </nav>
                                    <div class="tab-content" id="nav-tabContent">
                                      <div class="tab-pane fade show active border border-secondary" id="nav-newBonus" role="tabpanel" aria-labelledby="nav-home-tab">
                                          <div class="mx-2 row">                                                    
                                                    <div class="col-lg-12">
                                                        <br />
                                                        <div class="form-group">
                                                            <div class="row">
                                                                <div class="col-lg-6">
                                                                    <label for="ddlArtist" class="text-primary">Artist</label>
                                                                    <asp:DropDownList ID="ddlArtist" runat="server" CssClass="form-control" AppendDataBoundItems="true" DataSourceID="SqlDataSourceArtist" DataTextField="cnameartist" DataValueField="id_artist" required="required">
                                                                            <asp:ListItem Value="0">Select</asp:ListItem>
                                                                    </asp:DropDownList> 
                                                                </div>
                                                                <div class="col-lg-6">
                                                                    <label for="ddlStudio" class="text-primary">Studio</label>
                                                                    <asp:DropDownList ID="ddlStudio" runat="server" CssClass="form-control" AppendDataBoundItems="True" DataSourceID="SqlDataSourceStores" DataTextField="cname" DataValueField="id_store" required="required">
                                                                        <asp:ListItem Value="">Select</asp:ListItem>
                                                                    </asp:DropDownList>
                                                                </div>                                                                
                                                            </div>                                                            
                                                        </div>
                                                        <div class="form-group">
                                                            <div class="row">    
                                                                <div class="col-lg-6">
                                                                    <div class="row">
                                                                        <div class="col-lg-12">
                                                                            <label for="txtDate" class="text-primary">Date</label>
                                                                        </div>
                                                                    </div>
                                                                    <div class="row">
                                                                        <div runat="server" id="divDate" class="col-lg-11">                                                                            
                                                                            <asp:textbox class="form-control" type="date" MaxLength="10" runat="server"  id="txtDate" placeholder="__/__/____" pattern="(0[1-9]|1[012])[- /.](0[1-9]|[12][0-9]|3[01])[- /.](19|20)\d\d" title="use format mm/dd/yyyy" required="required"></asp:textbox>      
                                                                            <asp:TextBox ID="hdnDateExtender" runat="server" Visible="false"></asp:TextBox>
                                                                        </div>
                                                                        <div runat="server" id="divDateButton" class="col-lg-1">
                                                                            <asp:ImageButton ID="imgDate" CssClass="" runat="server" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="20px" Height="20px" />                                                                    
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <div class="col-lg-6">
                                                                    <label for="txtAmount" class="text-primary">Amount</label>
                                                                    <asp:textbox ID="txtAmount" class="form-control" runat="server"  placeholder="###.##" title="insert amount of money (###.##)" pattern="^\d{1,3}(,\d{3})*(\.\d+)?$" value="" data-type="currency"  required="required"></asp:textbox>
                                                                </div>
                                                            </div>                                                            
                                                        </div>
                                                        <ajaxToolkit:CalendarExtender ID="CalendarExtender1" runat="server" TargetControlID="txtDate" PopupButtonID="imgDate" PopupPosition="TopRight" Format="MM/dd/yyyy" />                                                                     
                                                        <div class="form-group">
                                                            <div class="row">
                                                                <div class="col-lg-12">
                                                                    <label for="txtDescription" class="text-primary">Description</label>
                                                                    <asp:textbox ID="txtDescription" class="form-control" runat="server" required="required" TextMode="MultiLine" ></asp:textbox>                                                                                                                                                                                                              
                                                                </div>                                                                
                                                            </div>
                                                        </div>
                                                        <div class="form-group">
                                                            <div class="row">
                                                                <%--<div class="col-4"></div>--%>
                                                                <div class="col-12 text-center">
                                                                        <asp:LinkButton ID="lnkUpSaveBonus" runat="server" CssClass="btn btn-block btn-primary" ToolTip ="Save" OnClick="lnkUpSaveBonus_Click" ><i class="far fa-save"></i> Save Bonus</asp:LinkButton>
                                                                        <%--<asp:Button runat="server" ID="btnSaveBonus" Text="Save Bonus" CssClass="btn btn-primary btn-block" OnClick="btnSaveBonus_Click"/>--%>
                                                                </div>
                                                                <%--<div class="col-4"></div>--%>
                                                            </div>
                                                        </div>
                                                    </div>                                                    
                                          </div>    
                                          <br /><br />
                                      </div>

                                      <div class="tab-pane fade border border-secondary"  id="nav-savedBonus" role="tabpanel" aria-labelledby="nav-profile-tab">
                                          <div class="mx-2">
                                              <br />
                                              <%-- AQUI VA EL GRID --%>
                                              <div class="table-responsive">
                                               <asp:GridView ID="GridViewBonus" runat="server" DataSourceID="SqlDataSourceBonus" AutoGenerateColumns="False" CssClass="table table-hover table-bordered table-condensed">       
                                                        <Columns>    
                                                            <asp:TemplateField headertext="Artist">
                                                                <ItemTemplate>
                                                                    <asp:HiddenField ID="hdnId" runat="server" Value='<%# Bind("ID") %>' ></asp:hiddenfield>
                                                                    <asp:Label runat="server" ID="lblArtist" Text='<%# Bind("Artist") %>'></asp:Label>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>                                                            
                                                            <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="True" SortExpression="Date" />
                                                            <asp:BoundField DataField="Amount" HeaderText="Amount" SortExpression="Amount" />
                                                            <asp:BoundField DataField="Store" HeaderText="Store" SortExpression="Store" />
                                                            <asp:BoundField DataField="Description" HeaderText="Description" SortExpression="Description" />
                                                            <asp:TemplateField>
                                                                <ItemTemplate>              
                                                                    <asp:LinkButton runat="server" CssClass="btn btn-danger btn-block" ToolTip ="Delete" ID="lnkDelete" OnClick="lnkDelete_Click" ><i class="fa fa-trash"></i></asp:LinkButton>
                                                                    <%--<asp:Button ID="cmdDelete" runat="server" Text="Delete" CssClass="btn btn-danger" OnClick="cmdDelete_Click" ToolTip="Delete bonus" UseSubmitBehavior="false" />--%>  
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
                                      <asp:SqlDataSource ID="SqlDataSourceArtist" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogArtist" SelectCommandType="StoredProcedure">                
                                            <SelectParameters>
                                                <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                                            </SelectParameters>
                                       </asp:SqlDataSource>
                                       <asp:SqlDataSource ID="SqlDataSourceStores" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogStores" SelectCommandType="StoredProcedure">
                                            <SelectParameters>
                                                <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                                            </SelectParameters>
                                        </asp:SqlDataSource>
                                        <asp:SqlDataSource ID="SqlDataSourceBonus" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_ListBonusNew" SelectCommandType="StoredProcedure">
                                            <SelectParameters>
                                                <asp:ControlParameter ControlID="ddlArtist" Name="id_Artist" PropertyName="SelectedValue" Type="String"/>
                                                <asp:SessionParameter Name="bViewEveryoneInfo" SessionField="ViewEveryoneInfo" Type="Int32"  />                 
                                                <asp:SessionParameter  Name="id_system" SessionField="id_system" Type="Int32" />
                                            </SelectParameters>
                                        </asp:SqlDataSource>
                                    </div>
                                </div>
                              </div>
                            </div>                          
                          </div>
                    <%--</ContentTemplate>
                    
                    <Triggers >
                       <asp:PostBackTrigger ControlID="cmdDelete" />                                               
                       <asp:PostBackTrigger ControlID="btnSaveBonus" />                                               
                    </Triggers>
            </asp:UpdatePanel>  --%>                  
         </div>
    </div>

    <br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br />
     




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
    <asp:HiddenField ID="hdnRow" runat="server" />
</asp:Content>
