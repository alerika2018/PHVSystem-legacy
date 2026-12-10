<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ReviewBonus.aspx.cs" Inherits="PHVManagement.ReviewBonus" EnableEventValidation="false" %>


<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

       <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">        
            <%--<asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate> --%>      
            
                         <div class="container">
                            <div class="row">
                              <div class="col-md-12">
                                <div class="table-responsive">
                
                                    <asp:GridView ID="GridViewReviewBonus" runat="server" DataSourceID="SqlDataSourceToReviwed" AutoGenerateColumns="False" CssClass="table.m table-hover table-bordered" ShowFooter="True">               
                                        <Columns>
                                            <asp:TemplateField HeaderText="Team Member">
                                                <ItemTemplate>
                                                    <asp:Hiddenfield ID="hdnID" runat="server"  Value='<%# Bind("[ID]") %>' ></asp:Hiddenfield>
                                                    <asp:Label ID="lblArtist" runat="server"  Text='<%# Bind("[Artist]") %>' ></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>                                            
                                                           
                                            <asp:TemplateField HeaderText="Store">                        
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlStores" CssClass="form-control" runat="server" AppendDataBoundItems="True" DataSourceID="SqlDataSourceStores" DataTextField="cname" DataValueField="id_store" SelectedValue='<%# Bind("id_store") %>' required="required">
                                                        <asp:ListItem Value="">Select</asp:ListItem>
                                                    </asp:DropDownList>
                                                </ItemTemplate>                        
                                            </asp:TemplateField>                                            
                                            <asp:TemplateField HeaderText="Date">
                                                <ItemTemplate>
                                                    <table >
                                                        <tr>
                                                            <td >
                                                                <asp:TextBox ID="txtDate" type="date"  CssClass="form-control" runat="server" MaxLength="10" Text='<%# Bind("[Date]") %>' required="required" ></asp:TextBox>
                                                                <asp:TextBox ID="hdnDateExtender" runat="server" Visible="false"></asp:TextBox>
                                                            </td>
                                                            <td >
                                                                <asp:ImageButton ID="imgCal" runat="server" Height="23px" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="23px" />
                                                            </td>
                                                        </tr>
                                                    </table>                            
                                                    <ajaxToolkit:calendarextender ID="CalendarExtender1" runat="server" PopupButtonID="imgCal" PopupPosition="BottomRight" TargetControlID="txtDate" Format="MM/dd/yyyy"></ajaxToolkit:calendarextender>                            
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Amount">
                                                <ItemTemplate>
                                                    <table >
                                                        <tr>
                                                            <td>
                                                                <asp:TextBox ID="txtAmount" CssClass="form-control"  runat="server" Text='<%# Bind("Amount") %>' min="1" placeholder="###.##" title="insert amount of money (###.##)" pattern="^\d{1,3}(,\d{3})*(\.\d+)?$" value="" data-type="currency"  required="required"></asp:TextBox>
                                                            </td>
                                                        </tr>
                                                     <%--   <tr>
                                                            <td>
                                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtAmount" ErrorMessage="Invalid Amount" ValidationExpression="\d*\.?\d*" ></asp:RegularExpressionValidator>
                                                            </td>
                                                        </tr>--%>
                                                    </table>
                                                </ItemTemplate>
                                            </asp:TemplateField>                        
                                            <asp:TemplateField HeaderText="Description">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtDescription" CssClass="form-control" runat="server" Height="42px" Text='<%# Bind("Description") %>' TextMode="MultiLine"  Width="400px"></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>                       
                                            <asp:TemplateField ItemStyle-HorizontalAlign="Center" HeaderStyle-Width="50">
                                                <ItemTemplate >
                                                    <asp:CheckBox ID="chkReview" runat="server"  />
                                                </ItemTemplate>
                                                <FooterTemplate>
                                                    <asp:Button ID="cmdReviewAll" runat="server" CssClass="btn btn-primary" onclick="cmdReviewAll_Click" Text="Review all" ToolTip="Review all marked"  />
                                                </FooterTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:Button ID="cmdDeleteReviewBonus"  runat="server" Text="Delete" CommandName="Del" onclick="cmdDeleteReviewBonus_Click" CssClass="btn btn-danger form-control"/>  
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

                                    <br />
                                    <asp:label ID="lblBonusReviewed" Text="Showing reviewed bonus for present month" runat="server"></asp:label>
                                    <asp:GridView ID="GridViewBonusReviewed" runat="server" DataSourceID="SqlDataSourceBonusReviewed" AutoGenerateColumns="False" CssClass="table.m table-hover table-bordered" >                        
                                        <Columns>                                                        
                                            <asp:TemplateField HeaderText="Team Member">
                                                <ItemTemplate>
                                                    <asp:Hiddenfield ID="hdnID" runat="server"  Value='<%# Bind("[ID]") %>' ></asp:Hiddenfield>
                                                    <asp:Label ID="lblArtist" runat="server"  Text='<%# Bind("[Artist]") %>' ></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>                                            
                                            <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="True" SortExpression="Date" />
                                            <asp:BoundField DataField="Amount" HeaderText="Amount" SortExpression="Amount" />
                                            <asp:BoundField DataField="Store" HeaderText="Store" SortExpression="Store" />
                                            <asp:BoundField DataField="Description" HeaderText="Description" SortExpression="Description" />                            
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:Button ID="cmdDeleteReviewed" runat="server" onclick="cmdDeleteReviewed_Click" CssClass="btn btn-danger" Text="Delete"  />                                                    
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

                                    <asp:SqlDataSource ID="SqlDataSourceToReviwed" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_ListBonus_To_Review" SelectCommandType="StoredProcedure">
                                        <SelectParameters>
                                            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                                        </SelectParameters>
                                    </asp:SqlDataSource>
                                    <asp:SqlDataSource ID="SqlDataSourceStores" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogStores" SelectCommandType="StoredProcedure">
                                        <SelectParameters>
                                            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                                        </SelectParameters>
                                    </asp:SqlDataSource>
                                    <asp:SqlDataSource ID="SqlDataSourceBonusReviewed" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_ListBonusReviewedByMonth" SelectCommandType="StoredProcedure">
                                        <SelectParameters>
                                            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                                        </SelectParameters>
                                    </asp:SqlDataSource>

                                    <asp:HiddenField ID="hdnRow" runat="server" />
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

                    <%--</ContentTemplate>
            </asp:UpdatePanel>--%>
         </div>
    </div>

</asp:Content>
