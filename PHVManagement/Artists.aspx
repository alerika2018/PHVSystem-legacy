<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Artists.aspx.cs" Inherits="PHVManagement.Artists" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
 
  <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">
            <div class="table-responsive-md">   
                         <div class="container">
                            <div class="row">
                              <div class="col-lg-12">                                        
                                                                                                                                    
                                    
                                    <asp:Button ID="btnInactive" runat="server" Text="Go to Inactive Artists" CssClass="btn btn-primary" UseSubmitBehavior="false" OnClick="btnInactive_Click" Visible="false" />                                      
                                    <asp:GridView ID="GridViewArtist" runat="server" ShowHeader="true" AutoGenerateColumns="False" DataSourceID="SqlDataSource1"  CssClass="table.sm table-hover table-bordered table-condensed" OnRowCommand="GridViewArtist_RowCommand" >
                                        <Columns>
                                            <asp:TemplateField>
                                                <HeaderTemplate>
                                                    <asp:Button ID="btnArtNew" runat="server" Text="New" OnClick="btnArtNew_Click" CssClass="btn btn-secondary btn-sm" UseSubmitBehavior="false" /> 
                                                </HeaderTemplate>
                                                <ItemTemplate>
                                                    <asp:LinkButton ID="lnkEdit" runat="server" CssClass="btn btn-block" ToolTip ="Edit" OnClick="lnkEdit_Click" ><i class="far fa-edit"></i></asp:LinkButton>
                                                    <%--<asp:Button ID="btnEdit" runat="server" Text="Edit" CssClass="btn btn-primary btn-sm" OnClick="btn_Edit_Click" ToolTip="Edit artist" UseSubmitBehavior="false" />--%>  
                                                    <asp:Label ID="lblId" runat="server" Text='<%# Bind("id") %>' CssClass="text-white"></asp:Label> 
                                                </ItemTemplate>
                                            </asp:TemplateField>   
                                            <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
                                            <asp:BoundField DataField="Mobile" HeaderText="Mobile" SortExpression="Mobile" />
                                            <asp:BoundField DataField="Mail" HeaderText="eMail" SortExpression="Mail" />
                                            
                                            <asp:BoundField DataField="Adress" HeaderText="Adress" 
                                                SortExpression="Adress" />
                                            <%--<asp:BoundField DataField="State" HeaderText="State" SortExpression="State" />--%>
                                            <asp:BoundField DataField="City" HeaderText="City" SortExpression="City" />
                                            <asp:BoundField DataField="Zip code" HeaderText="Zip code" 
                                                SortExpression="Zip code" />                        
                                            <asp:BoundField DataField="Birthday" HeaderText="Birthday" 
                                                SortExpression="Birthday" />
                                            <asp:BoundField DataField="Init date" HeaderText="Init date" ReadOnly="True" 
                                                SortExpression="Init date" />
                                            <%--<asp:BoundField DataField="End date" HeaderText="End date" ReadOnly="True" 
                                                SortExpression="End date" />--%>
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
                             <div class="row">
                                 <div class="col-12 text-center">                                    
                                     <a href="InactiveArtists" class="text-primary">Go to Inactive Artists </a>
                                 </div>
                             </div>
                          </div>
         </div>
    </div>
  
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>"
    SelectCommand="Spd_BS_ArtistsActive" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:SessionParameter Name="id_System" SessionField="id_system" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>
      
<asp:UpdatePanel runat="server" ID="updatePanelTop" UpdateMode="Conditional" ChildrenAsTriggers="True">
<ContentTemplate>

    <div id="modal_NewArtist" class="modal fade" data-backdrop="static" data-keyboard="false"  >
        <div class="modal-dialog modal-md">            
            <div class="modal-content">
                <div class="mx-2">
                    <div class="modal-header">
                        <h4 class="modal-title text-primary"><asp:label id="lblModalTitle" runat="server"></asp:label></h4>                    
                        <button type="button" class="close" data-dismiss="modal">&times;</button>
                    </div>
                    <asp:UpdatePanel ID="updatePanelInside" runat="server">
                    <ContentTemplate>
                        <div class="modal-body">                    
                            <div class="row">
                                <div class="col-lg-6">
                                    <div class="form-group row">
                                        <asp:HiddenField ID="hdn_id_artist" runat="server" />
                                        <label class="text-primary" for="txtName" style="min-width:70px;">Name</label>
                                        <input type="text" runat="server" id="txtName" class="form-control" placeholder="name of the artist" required />
                                    </div>
                                </div>
                                <div class="col-lg-6">
                                    <div class="form-group row">
                                        <label class="text-primary" for="txtMobile" style="min-width:70px;">Mobile</label>                                        
                                        <input id="txtMobile" runat="server" type="text" class="form-control" onkeyup="PhoneFormat('MainContent_txtMobile')" maxlength="12" placeholder="###-###-####" pattern="\d{3}[\-]\d{3}[\-]\d{4}" title="use format ###-###-####" required />
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-lg-6">
                                    <div class="form-group row">
                                        <label class="text-primary" for="txtAddress" style="min-width:70px;">Address</label>
                                        <input id="txtAddress" runat="server" type="text" class="form-control" required />
                                    </div>
                                </div>
                                <div class="col-lg-6">
                                    <div class="form-group row">
                                        <label class="text-primary" for="ddlState" style="min-width:70px;">State</label>
                                           <asp:DropDownList CssClass="form-control" ID="ddlStates" runat="server" DataSourceID="SQDSStates" DataTextField="state" DataValueField="id_state" AppendDataBoundItems="True" required="required">
                                                <asp:ListItem Value="">Select</asp:ListItem>
                                            </asp:DropDownList>
                                            <asp:SqlDataSource ID="SQDSStates" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_States" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-lg-6">
                                    <div class="form-group row">
                                        <label class="text-primary" for="txtZipcode" style="min-width:70px;">Zip code</label>
                                        <input type="text" runat="server" id="txtZipcode" class="form-control" required placeholder="#####" maxlength="5" pattern="[0-9]{5}" title="please enter a valid zip code"/>
                                    </div>
                                </div>
                                <div class="col-lg-6">
                                    <div class="form-group row">
                                        <label class="text-primary" for="txtCity" style="min-width:70px;">City</label>
                                        <input id="txtCity" runat="server" type="text" class="form-control" required />
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-lg-6">
                                    <div class="form-group row">
                                        <label class="text-primary" for="txtEmail" style="min-width:70px;">E-mail</label>
                                        <asp:TextBox ID="txtEmail" runat="server" required="required" type="email" placeholder="user@domian.xxx" class="form-control" pattern="[A-Za-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,}$"></asp:TextBox>
                                        <%--<input id="txtEmail" runat="server" type="text" class="form-control" placeholder="user@domian.xxx" required pattern="[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,}$" title="please provide a valid email address"/>--%>
                                    </div>
                                </div>
                                <div class="col-lg-6">
                                    <div class="form-group">
                                        <div class="row">
                                            <label class="text-primary" for="ddlMonth" style="min-width:70px;">Birthday</label>
                                        </div>
                                        <div class="row">
                                            <div class="col-lg-6">
                                                <select runat="server" id="ddlMonth" class="form-control"  required>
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
                                            <div class="col-lg-6">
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
                                    </div>
                                </div>
                            </div>         
                              <div class="row">
                                    <div class="col-lg-6">                                        
                                            <div class="row">
                                                <div class="col-lg-12">
                                                    <label class="text-primary" for="TxtBeginDate">Initial Date</label>   
                                                </div>  
                                            </div>
                                            <div class="row">
                                                <div class="col-lg-10" runat="server" id="divInitDateTextBox">
                                                    <asp:TextBox ID="TxtBeginDate" type="Date" CssClass="form-control" runat="server" MaxLength="10" Text="" placeholder="__/__/____" pattern="(0[1-9]|1[012])[- /.](0[1-9]|[12][0-9]|3[01])[- /.](19|20)\d\d" title="use format mm/dd/yyyy" required="required"></asp:TextBox>
                                                    <asp:TextBox ID="hdnDateExtender" runat="server" Visible="false"></asp:TextBox>
                                                </div>
                                                <div class="col-lg-1 text-left" runat="server" id="divInitDateButton">
                                                    <asp:ImageButton ID="imgInitDate" CssClass="" runat="server" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="20px" Height="20px" />                                                
                                                </div>
                                            </div>                                        
                                    </div>
                                    <div class="col-lg-6">                                        
                                            <div class="row">
                                                <div class="col-lg-12">
                                                    <label class="text-primary" for="txtEndDate" style="min-width:70px;">End Date</label>
                                                </div>
                                            </div>
                                            <div class="row">
                                                <div class="col-lg-10" runat="server" id="divEndDateTextBox">
                                                    <asp:TextBox ID="txtEndDate" type="Date" CssClass="form-control" runat="server" MaxLength="10" Text="" placeholder="__/__/____" pattern="(0[1-9]|1[012])[- /.](0[1-9]|[12][0-9]|3[01])[- /.](19|20)\d\d" title="use format mm/dd/yyyy"></asp:TextBox>
                                                    <asp:TextBox ID="hdnDateExtender2" runat="server" Visible="false"></asp:TextBox>
                                                </div>
                                                <div class="col-lg-1 text-center" runat="server" id="divEndDateButton">
                                                    <asp:ImageButton ID="imgEndDate" CssClass="" runat="server" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="20px" Height="20px" />                                                
                                                </div>                                            
                                            </div>                                        
                                    </div>
                               </div> 
                            <ajaxToolkit:CalendarExtender ID="CalendarExtender1" runat="server" TargetControlID="TxtBeginDate" PopupButtonID="imgInitDate" PopupPosition="BottomRight" Format="MM/dd/yyyy" />
                            <ajaxToolkit:CalendarExtender ID="CalendarExtender2" runat="server" TargetControlID="txtEndDate" PopupButtonID="imgEndDate" PopupPosition="BottomRight" Format="MM/dd/yyyy"/>
                                         <div class="row">
                                                <div class="col-lg-12">
                                                    <div class="form-group row">
                                                        <label class="text-primary" for="chkStudios" style="min-width:70px;">Studios</label>                                    
                                                        <asp:CheckBoxList ID="chkStudios" CssClass="form-control" runat="server" DataSourceID="SqlDataSourceStudios" DataTextField="cname" DataValueField="id_store" RepeatDirection="Horizontal" RepeatColumns="4"></asp:CheckBoxList>
                                                         <asp:SqlDataSource ID="SqlDataSourceStudios" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogStores" SelectCommandType="StoredProcedure">
                                                              <SelectParameters>
                                                                    <asp:SessionParameter Name="id_System" SessionField="id_system" Type="Int32" />
                                                                </SelectParameters>
                                                        </asp:SqlDataSource>
                                                    </div>
                                                </div>                        
                                        </div>                   
                    
                        </div>
                        <div class="modal-footer">             
                            <div class="container text-center">
                                <div class="row">
                                    <div class="col-lg-12">
                                        <h4><strong><asp:Label ID="lblmsgStatic" runat="server" Text="" CssClass="text-danger"></asp:Label></strong></h4>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-lg-6">                                                                
                                        <asp:LinkButton ID="lnkUpSave" runat="server" CssClass="btn btn-block btn-primary" ToolTip ="Save" OnClick="lnkUpSave_Click" ><i class="far fa-save"></i> Save</asp:LinkButton>
                                        <%--<asp:Button runat="server" Text="Save" CssClass="btn btn-primary btn-md" id="btnSave" OnClick="btnSave_Click"/>--%>                                                                
                                    </div>
                                    <div class="col-lg-6">
                                        <asp:button type="button" ID="btnClose" class="btn btn-secondary btn-block" runat="server"  Text="Close" OnClick="btnClose_Click" UseSubmitBehavior="false"></asp:button>
                                        <%--<button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>--%>
                                    </div>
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
    <Triggers>      
       <asp:AsyncPostBackTrigger ControlID="btnClose" EventName="Click" />
   </Triggers>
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

 <asp:HiddenField ID="hdnRow" runat="server" />

</asp:Content>
