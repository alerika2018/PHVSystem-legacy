<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Msgs.aspx.cs" Inherits="PHVManagement.Msgs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
       <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">        
            <%--<asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate> --%>               
						<div class="table-responsive">
                         <div class="container">
                            <div class="row">
                              <div class="col-lg-12">
                    
                                   <div class="card border-secondary mb-3" >
                                      <div class="card-header">Message to team</div>
                                      <div class="card-body">
                                        <div class="form-row">
                                            <asp:Label runat="server" Text="Message" CssClass="text-primary "></asp:Label>
                                            <asp:TextBox ID="txtMsgEverybody" runat="server" TextMode="MultiLine" Height="100px" CssClass="form-control"></asp:TextBox>
                                        </div>
                                          <br />
                                        <div class="form-row">
                                            <asp:Label runat="server" Text="Dates to show message" CssClass="text-primary "></asp:Label>
                                        </div>
                                          <br />
                                        <div class="form-row">
                                            <div class="col-lg-1">
                                                <asp:Label runat="server" Text="Initial Date" CssClass="text-primary "></asp:Label>
                                            </div>
                                            <div class="col-lg-3" runat="server" id="divInitDate">
                                                <asp:TextBox ID="txtDateInit" Type="date" runat="server" Text="" CssClass="form-control"></asp:TextBox>
                                                 <asp:TextBox ID="hdnDateInitExtender" runat="server" Visible="false"></asp:TextBox>
                                            </div>
                                            <div class="col-lg-1" runat="server" id="divInitDateButton" >
                                            <asp:ImageButton ID="cmdDateInit" runat="server" ImageUrl="~/Images/Calendar_scheduleHS.png" />
                                            </div>
                                            <ajaxToolkit:calendarextender ID="calExtDateInit" runat="server" PopupButtonID="cmdDateInit" PopupPosition="BottomRight" TargetControlID="txtDateInit" Format="MM/dd/yyyy"></ajaxToolkit:calendarextender>
                                            <div class="col-lg-1">
                                                <asp:Label runat="server" Text="End Date" CssClass="text-primary "></asp:Label>
                                            </div>
                                            <div class="col-lg-3" runat="server" id="divEndDate">
                                                <asp:TextBox ID="txtDateEnd" runat="server" Type="date" Text="" CssClass="form-control"></asp:TextBox>
                                                 <asp:TextBox ID="hdnDateEndExtender" runat="server" Visible="false"></asp:TextBox>
                                            </div>
                                            <div class="col-lg-1" runat="server" id="divEndDateButton">
                                                <asp:ImageButton ID="cmdDateEnd" runat="server" ImageUrl="~/Images/Calendar_scheduleHS.png" />
                                            </div>
                                            <ajaxToolkit:calendarextender ID="calExtDateEnd" runat="server" PopupButtonID="cmdDateEnd" PopupPosition="BottomRight" TargetControlID="txtDateEnd" Format="MM/dd/yyyy"></ajaxToolkit:calendarextender>  
                                            <div class="col-lg-2">
                                                <asp:Button runat="server" ID="btn_Save" Text="Save" CssClass="btn btn-primary form-control" OnClick="btn_Save_Click" />
                                            </div>
                                        </div>
                                      </div>
                                    </div>
                                  <br />
                                  <div class="card border-secondary mb-3" >
                                      <div class="card-header">Message to a team member</div>
                                      <div class="card-body">
                                         <asp:GridView ID="GridViewMsg" runat="server" AutoGenerateColumns="False" CssClass="table.m table-hover table-bordered" DataSourceID="SqlDataSourceMsgs" >
                                        <Columns>
                                            <asp:TemplateField HeaderText="User">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblUser" runat="server" CssClass="label" Text='<%# Eval("[User]") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
                                            <asp:TemplateField HeaderText="Message">
                                                <ItemTemplate>                                         
                                                    <asp:TextBox ID="txtMsg" runat="server" Height="58px" Text='<%# Eval("[cMsg]") %>' TextMode="MultiLine" CssClass="form-control" Width="500"></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Initial Date">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtDateInit" runat="server" Type="date" Text='<%# Eval("[dDateInit]") %>'  MaxLength="10"></asp:TextBox>
                                                    <asp:TextBox ID="hdnDateInitExtender" runat="server" Visible="false"></asp:TextBox>
                                                    <asp:ImageButton ID="cmdDateInit" runat="server" ImageUrl="~/Images/Calendar_scheduleHS.png" />
                                                    <ajaxToolkit:calendarextender ID="calExtDateInit" runat="server" PopupButtonID="cmdDateInit" PopupPosition="BottomRight" TargetControlID="txtDateInit" Format="MM/dd/yyyy"></ajaxToolkit:calendarextender>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="End Date">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtDateEnd" runat="server" type="date" Text='<%# Eval("[dDateEnd]") %>'  MaxLength="10"></asp:TextBox>
                                                    <asp:TextBox ID="hdnDateEndExtender" runat="server" Visible="false"></asp:TextBox>
                                                    <asp:ImageButton ID="cmdDateEnd" runat="server" ImageUrl="~/Images/Calendar_scheduleHS.png" />
                                                    <ajaxToolkit:calendarextender ID="calExtDateEnd" runat="server" PopupButtonID="cmdDateEnd" PopupPosition="BottomRight" TargetControlID="txtDateEnd" Format="MM/dd/yyyy"></ajaxToolkit:calendarextender>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:ImageButton ID="btnSaveMsgUser" runat="server" Height="20px" ImageUrl="~/Images/save.png" onclick="btnSaveMsgUser_Click" Width="20px"  />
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

                                    <asp:SqlDataSource ID="SqlDataSourceMsgs" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_MsgsToUsers" SelectCommandType="StoredProcedure">
                                        <SelectParameters>
                                            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                        </SelectParameters>
                                    </asp:SqlDataSource>
                                    <asp:HiddenField ID="hdnRow" runat="server" />

                                </div>
                              </div>
                            </div>                          
                         </div>
                    <%--</ContentTemplate>
            </asp:UpdatePanel>--%>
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
</asp:Content>
