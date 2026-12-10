<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Users.aspx.cs" Inherits="PHVManagement.Users" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<%--    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">                    
            <div class="container">
                <div class="row">
                    <div class="col-md-12">
                        <div class="table-responsive">--%>
                            <br />
                            <asp:GridView ID="GridViewUsers" runat="server" DataSourceID="SqlDataSourceUsers" AutoGenerateColumns="False" CssClass="table.m table-hover table-bordered " >
                                <HeaderStyle CssClass="table-primary" />
                                <Columns>
                                    <asp:TemplateField>
                                        <HeaderTemplate>
                                            <asp:Button ID="btnNew" runat="server" Text="New" CssClass="btn btn-secondary" OnClick="btnNew_Click" UseSubmitBehavior="false"  />
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <asp:Button ID="btnEdit" runat="server" Text="Edit" CssClass="btn btn-primary" OnClick="btnEdit_Click" UseSubmitBehavior="false" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="User name" HeaderText="User name" SortExpression="User name" />
                                    <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
                                    <asp:BoundField DataField="Mobile" HeaderText="Mobile" SortExpression="Mobile" />
                                    <asp:BoundField DataField="Mail" HeaderText="Mail" SortExpression="Mail" />
                                    <asp:BoundField DataField="Birthday" HeaderText="Birthday" ReadOnly="True" SortExpression="Birthday" />
                                    <asp:BoundField DataField="Artist" HeaderText="Artist" SortExpression="Artist" />
                                    <asp:BoundField DataField="Door code" HeaderText="Door code" SortExpression="Door code" />
                                    <asp:BoundField DataField="Profile" HeaderText="Profile" SortExpression="Profile" />
                                    <asp:CheckBoxField DataField="View Everyone Info" HeaderText="View Everyone Info" SortExpression="View Everyone Info" />
                                    <asp:CheckBoxField DataField="Bonus Private Party" HeaderText="Bonus Private Party" SortExpression="Bonus Private Party" />
                                    <asp:BoundField DataField="Init date" HeaderText="Init date" ReadOnly="True" SortExpression="Init date" />
                                    
                                </Columns>
                                <FooterStyle CssClass="table-primary" />
                                <RowStyle CssClass="" />    
                                <SelectedRowStyle CssClass="table-active" />
                                <PagerStyle CssClass="" />
                                <AlternatingRowStyle CssClass="" />
                            </asp:GridView>
                            <br />
                            <div class="row">
                                <div class="col-lg-12 text-center">
                                    <asp:Button ID="btnInactive" runat="server" Text="Show inactive users" CssClass="btn btn-secondary" UseSubmitBehavior="false" OnClick="btnInactive_Click"  />
                                </div>                                
                            </div>
                            <div id="modal_InactiveUsers" class="modal fade" data-backdrop="static" data-keyboard="false" >
                                <div class="modal-dialog modal-lg">            
                                    <div class="modal-content">
                                        <div class="modal-header">
                                            <h4 class="modal-title text-primary"><asp:Label ID="Label13" runat="server" Text="Inactive Users" ></asp:Label> </h4>
                                            <button type="button" class="close" data-dismiss="modal">&times;</button>
                                        </div>
                                        <div class="modal-body">
                                            <div class="table-responsive">
                                            <asp:GridView ID="GridViewInactiveUsers" runat="server" CssClass="table.m table-hover table-bordered " DataSourceID="SqlDataSourceInactiveUsers" AutoGenerateColumns="False">
                                                <Columns>
                                                    <asp:TemplateField HeaderText="User Name">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblUserName" runat="server" Text='<%# Eval("[User name]") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
                                                    <asp:BoundField DataField="Mobile" HeaderText="Mobile" SortExpression="Mobile" />
                                                    <asp:BoundField DataField="Mail" HeaderText="Mail" SortExpression="Mail" />                                              
                                                    <asp:BoundField DataField="Init date" HeaderText="Init date" ReadOnly="True" SortExpression="Init date" />
                                                    <asp:BoundField DataField="End date" HeaderText="End date" ReadOnly="True" SortExpression="End date" />
                                                    <asp:TemplateField>
                                                        <ItemTemplate>
                                                            <asp:Button ID="cmdActivate" runat="server" onclick="cmdActivate_Click" Text="Activate User" CssClass="btn btn-primary  btn-sm" UseSubmitBehavior="false" />
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                </Columns>
                                                <FooterStyle CssClass="table-primary" />
                                                <RowStyle CssClass="" />    
                                                <SelectedRowStyle CssClass="table-active" />
                                                <PagerStyle CssClass="" />
                                                <AlternatingRowStyle CssClass="" />
                                                <HeaderStyle CssClass="table-primary" />
                                            </asp:GridView>
                                            </div>
                                            <asp:SqlDataSource ID="SqlDataSourceInactiveUsers" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_AllInactiveUsers" SelectCommandType="StoredProcedure">
                                                <SelectParameters>
                                                    <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                                </SelectParameters>
                                            </asp:SqlDataSource>
                                        </div>
                                        <div class="modal-footer">
                                            <button class="btn btn-secondary" data-dismiss="modal" type="button">Close</button>
                                        </div>
                                    </div>
                                </div>
                            </div>


                            <asp:UpdatePanel runat="server" ID="updatePanelTop" UpdateMode="Conditional" ChildrenAsTriggers="True">
                                <ContentTemplate>
                                          <div id="modal_Edit" class="modal fade" data-backdrop="static" data-keyboard="false" >
                                                <div class="modal-dialog modal-lg">            
                                                    <div class="modal-content">
                                                            <div class="modal-header">
                                                                <h4 class="modal-title text-primary"><asp:Label ID="lblTitle" runat="server"></asp:Label> </h4>

                                                                <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                            </div>
                                                            <div class="modal-body">                                                                
                                                                        <asp:UpdatePanel runat="server">
	                                                                        <ContentTemplate>
                                                                                <div class="form-group row">
                                                                                    <div class="col-lg-2">
                                                                                        <asp:Label ID="Label1" runat="server" Text="User Name" CssClass="text-primary" for="lblUserName"></asp:Label>
                                                                                    </div>
                                                                                    <div class="col-lg-10">
                                                                                        <asp:TextBox ID="txtUserName" runat="server" CssClass="form-control" required="required" AutoPostBack="true" OnTextChanged="txtUserName_TextChanged" MaxLength="11"></asp:TextBox>
                                                                                        <asp:Label ID="lblMsgUser" runat="server" Text="Label" CssClass="text-danger" ></asp:Label>
                                                                                    </div>
                                                                                </div>                                                                        
                                                                                <div class="form-group row">
                                                                                    <div class="col-lg-2">
                                                                                        <asp:Label ID="Label6" runat="server" Text="Artist" CssClass="text-primary" for="ddlArtist"></asp:Label>
                                                                                    </div>
                                                                                    <div class="col-lg-10">                                                                               
                                                                                                <asp:DropDownList ID="ddlArtist" runat="server" CssClass="form-control" AppendDataBoundItems="True" DataSourceID="SqlDataSourceArtist" DataTextField="cnameartist" DataValueField="id_artist" Font-Size="Smaller" AutoPostBack="True" onselectedindexchanged="ddlArtist_SelectedIndexChanged" >
                                                                                                    <asp:ListItem Value="">Select</asp:ListItem>
                                                                                                </asp:DropDownList>
                                                                                                <asp:SqlDataSource ID="SqlDataSourceArtist" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogArtist" SelectCommandType="StoredProcedure">
                                                                                                    <SelectParameters>
                                                                                                        <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                                                                                    </SelectParameters>
                                                                                                </asp:SqlDataSource>                                                                                    
                                                                                    </div>
                                                                                </div>
                                                                                <div class="form-group row">
                                                                                    <div class="col-lg-2">
                                                                                        <asp:Label ID="Label2" runat="server" Text="Full Name" CssClass="text-primary" for="lblFullName"></asp:Label>
                                                                                    </div>
                                                                                    <div class="col-lg-10">
                                                                                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" required="required" AutoPostBack="true" OnTextChanged="txtFullName_TextChanged" ></asp:TextBox>
                                                                                        <asp:Label ID="lblMsgName" runat="server" Text="Label" CssClass="text-danger" ></asp:Label>
                                                                                    </div>
                                                                                </div>
                                                                                <div class="form-group row">
                                                                                    <div class="col-lg-2">
                                                                                        <asp:Label ID="Label3" runat="server" Text="Mobile" CssClass="text-primary" for="txtMobile"></asp:Label>
                                                                                    </div>
                                                                                    <div class="col-lg-10">
                                                                                        <input id="txtMobile" runat="server" type="text" class="form-control" onkeyup="PhoneFormat('MainContent_txtMobile')" maxlength="12" placeholder="###-###-####" pattern="\d{3}[\-]\d{3}[\-]\d{4}" title="use format ###-###-####" required />
                                                                                    </div>
                                                                                </div>
                                                                                <div class="form-group row">
                                                                                    <div class="col-lg-2">
                                                                                        <asp:Label ID="Label4" runat="server" Text="Mail" CssClass="text-primary" for="txtMail"></asp:Label>
                                                                                    </div>
                                                                                    <div class="col-lg-10">
                                                                                        <asp:Textbox id="txtEmail" runat="server" type="email" class="form-control" placeholder="user@domian.xxx" required="required" pattern="[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,}$" title="please provide a valid email address"></asp:Textbox>
                                                                                    </div>
                                                                                </div>
                                                                                <div class="form-group row">
                                                                                    <div class="col-lg-2">
                                                                                        <asp:Label ID="Label5" runat="server" Text="Birthday" CssClass="text-primary" for="ddlMobile"></asp:Label>
                                                                                    </div>
                                                                                    <div class="col-lg-5">
                                                                                        <select runat="server" id="ddlMonth" class="form-control" required>
                                                                                            <option value="">Choose</option>
                                                                                            <option value="1">Jan</option>
                                                                                            <option value="2">Feb</option>
                                                                                            <option value="3">Mar</option>
                                                                                            <option value="4">Apr</option>
                                                                                            <option value="5">May</option>
                                                                                            <option value="6">Jun</option>
                                                                                            <option value="7">Jul</option>
                                                                                            <option value="8">Agu</option>
                                                                                            <option value="9">Sep</option>
                                                                                            <option value="10">Oct</option>
                                                                                            <option value="11">Nov</option>
                                                                                            <option value="12">Dec</option>
                                                                                        </select>
                                                                                    </div>
                                                                                    <div class="col-lg-5">
                                                                                        <select runat="server" id="ddlDay" class="form-control"  required>
                                                                                            <option value="">Choose</option>
                                                                                            <option value="1">1</option>
                                                                                            <option value="2">2</option>
                                                                                            <option value="3">3</option>
                                                                                            <option value="4">4</option>
                                                                                            <option value="5">5</option>
                                                                                            <option value="6">6</option>
                                                                                            <option value="7">7</option>
                                                                                            <option value="8">8</option>
                                                                                            <option value="9">9</option>
                                                                                            <option value="10">10</option>
                                                                                            <option value="11">11</option>
                                                                                            <option value="12">12</option>
                                                                                            <option value="13">13</option>
                                                                                            <option value="14">14</option>
                                                                                            <option value="15">15</option>
                                                                                            <option value="16">16</option>
                                                                                            <option value="17">17</option>
                                                                                            <option value="18">18</option>
                                                                                            <option value="19">19</option>
                                                                                            <option value="20">20</option>
                                                                                            <option value="21">21</option>
                                                                                            <option value="22">22</option>
                                                                                            <option value="23">23</option>
                                                                                            <option value="24">24</option>
                                                                                            <option value="25">25</option>
                                                                                            <option value="26">26</option>
                                                                                            <option value="27">27</option>
                                                                                            <option value="28">28</option>
                                                                                            <option value="29">29</option>
                                                                                            <option value="30">30</option>
                                                                                            <option value="31">31</option>
                                                                                        </select>
                                                                                    </div>                                                                          
                                                                                </div>                          
                                                                            </ContentTemplate>                                                                                   
                                                                        </asp:UpdatePanel>
                                                                        <div class="form-group row">
                                                                            <div class="col-lg-2">
                                                                                <asp:Label ID="Label7" runat="server" Text="Door Code" CssClass="text-primary" for="txtDoorCode"></asp:Label>
                                                                            </div>
                                                                            <div class="col-lg-10">
                                                                                <asp:TextBox ID="txtDoorCode" runat="server" CssClass="form-control" MaxLength="6"></asp:TextBox>
                                                                            </div>
                                                                        </div>
                                                                        <div class="form-group row">
                                                                            <div class="col-lg-2">
                                                                                <asp:Label ID="Label8" runat="server" Text="Profile" CssClass="text-primary" for="ddlProfile"></asp:Label>
                                                                            </div>
                                                                            <div class="col-lg-10">
                                                                                <asp:DropDownList ID="ddlProfiles" runat="server" AppendDataBoundItems="True" CssClass="form-control" DataSourceID="SqlDataSourceProfiles" DataTextField="cprofile" DataValueField="id_profile" Font-Size="Smaller" required="required" >
                                                                                    <asp:ListItem Value="">Select</asp:ListItem>
                                                                                </asp:DropDownList>
                                                                                <asp:SqlDataSource ID="SqlDataSourceProfiles" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogProfiles" SelectCommandType="StoredProcedure">
                                                                                    <SelectParameters>
                                                                                        <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                                                                    </SelectParameters>
                                                                                </asp:SqlDataSource>
                                                                            </div>
                                                                        </div>
                                                                        <div class="form-group row">
                                                                            <div class="col-lg-2">
                                                                                <asp:Label ID="Label9" runat="server" Text="View everyone info" CssClass="text-primary" for="chkViewEveryOneInfo"></asp:Label>
                                                                            </div>
                                                                            <div class="col-lg-10">
                                                                                <asp:CheckBox ID="chkViewEveryOneInfo" runat="server" CssClass="form-control" /> 
                                                                            </div>
                                                                        </div>
                                                                        <div class="form-group row">
                                                                            <div class="col-lg-2">
                                                                                <asp:Label ID="Label10" runat="server" Text="Bonus for PP" CssClass="text-primary" for="chkBonusPrivateParty"></asp:Label>
                                                                            </div>
                                                                            <div class="col-lg-10">
                                                                                <asp:CheckBox ID="chkBonusPrivateParty" runat="server" CssClass="form-control" /> 
                                                                            </div>
                                                                        </div>
                                                                        <asp:UpdatePanel runat="server">
	                                                                        <ContentTemplate>
                                                                        <asp:Panel ID="PanelDates" runat="server">
                                                                            <div class="form-group row">
                                                                                <div class="col-lg-2">
                                                                                    <asp:Label ID="Label11" runat="server" Text="Initial Date" CssClass="text-primary" for="txtInitDate"></asp:Label>
                                                                                </div>
                                                                                <div class="col-lg-10">
                                                                                    <asp:Textbox ID="txtInitDate" runat="server" CssClass="form-control" ReadOnly="true" > </asp:Textbox>
                                                                                </div>
                                                                            </div>
                                                                            <div class="form-group row">
                                                                                <div class="col-lg-2">
                                                                                    <asp:Label ID="Label12" runat="server" Text="End Date" CssClass="text-primary" for="txtEndDate"></asp:Label>
                                                                                </div>
                                                                                <div class="col-lg-9" runat="server" id="divEndDate">
                                                                                    <asp:Textbox ID="txtEndDate" runat="server" CssClass="form-control" type="date" OnTextChanged="txtEndDate_TextChanged" > </asp:Textbox>
                                                                                     <asp:TextBox ID="hdnDateExtender" runat="server" Visible="false"></asp:TextBox>
                                                                                    <asp:Label ID="lblMsgEndDate" runat="server" Text="Label" CssClass="text-danger" ></asp:Label>
                                                                                </div>
                                                                                <div class="col-lg-1" runat="server" id="divEndDateButton">
                                                                                    <asp:ImageButton ID="imgEndDate" runat="server" Height="20px" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="20px" />                                                                                                            
                                                                                    <ajaxtoolkit:CalendarExtender ID="CalendarExtender1" runat="server" Enabled="True" PopupButtonID="imgEndDate" TargetControlID="txtEndDate" Format="MM/dd/yyyy"> </ajaxtoolkit:CalendarExtender>
                                                                                </div>
                                                                            </div>
                                                                        </asp:Panel>                                                                     
                                                                                <div class="form-group row">                                                                          
                                                                                    <div class="col-lg-6 text-center">
                                                                                        <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-primary form-control" UseSubmitBehavior="true"  OnClick="btnSave_Click" />
                                                                                    </div>
                                                                                    <div class="col-lg-6 text-center">
                                                                                        <asp:Button ID="btnClose" runat="server" Text="Close" CssClass="btn btn-secondary form-control" OnClick="btnClose_Click" UseSubmitBehavior="false" />                                                                                        
                                                                                    </div>
                                                                                </div>
                                                                            </ContentTemplate>  
                                                                         <Triggers>    
                                                                             <asp:PostBackTrigger ControlID="btnClose" />
                                                                             <asp:PostBackTrigger ControlID="btnSave" />
                                                                         </Triggers>
                                                                    </asp:UpdatePanel>
                                                                    <div class="col-lg-1"></div>
                                                                </div>
                                                            </div>
                                                    </div>
                                                </div>
                                          </div>
                                </ContentTemplate>
                            </asp:UpdatePanel>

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
                            <asp:SqlDataSource ID="SqlDataSourceUsers" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_AllUsers" SelectCommandType="StoredProcedure">
                                <SelectParameters>                                
                                    <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                </SelectParameters>
                            </asp:SqlDataSource>
                            <asp:HiddenField ID="hdnRow" runat="server" />
         <%--               </div>
                    </div>
                </div>                          
            </div>                  
         </div>
    </div>--%>

</asp:Content>
