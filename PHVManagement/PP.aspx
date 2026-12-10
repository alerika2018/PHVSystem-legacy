<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PP.aspx.cs" Inherits="PHVManagement.PP" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
  
    <script type="text/javascript">
       
    </script>

     <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">        
            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>                
                         <div class="container">
                            <div class="row">
                              <div class="col-md-12">
                                <div class="table-responsive">
                                    <div class="form-group">                                        
                                        <div class="card border-secondary mb-3" >
                                            <div class="card-header text-primary">
                                                <asp:CheckBox ID="chkPP" runat="server" CssClass="form-control text-warning" text="Is this an Offsite Private Party?" AutoPostBack="true" OnCheckedChanged="chkPP_CheckedChanged"/>
                                            </div>
                                            <div class="card-body">
                                                <div class="form-group row no-gutters">
                                                    <asp:Label ID="Label3" runat="server" Text="Studio" CssClass="col-lg-2 col-form-label text-primary" ></asp:Label>                                         
                                                    <div class="col-lg-4">
                                                        <asp:DropDownList ID="ddlStores" runat="server" CssClass="form-control" AppendDataBoundItems="True" DataSourceID="SqlDataSourceStores" DataTextField="cname" DataValueField="id_store" required="required">
                                                            <asp:ListItem Value="">Select</asp:ListItem>
                                                        </asp:DropDownList>
                                                        <asp:SqlDataSource ID="SqlDataSourceStores" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogStores" SelectCommandType="StoredProcedure">
                                                            <SelectParameters>
                                                                <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                                            </SelectParameters>                                                    
                                                        </asp:SqlDataSource>
                                                    </div>  
                                                    <%--<div class="col-lg-2"></div>--%>
                                                    <asp:Label ID="Label1" runat="server" Text="Host Name" CssClass="col-lg-2 col-form-label text-primary"></asp:Label>  
                                                    <div class="col-lg-2 ">
                                                        <asp:TextBox ID="txtFirstName" runat="server" placeholder="First name" required="required" CssClass="form-control "></asp:TextBox>
                                                    </div>
                                                    <div class="col-lg-2 ">
                                                        <asp:TextBox ID="txtLastName" runat="server" placeholder="Last name" required="required" CssClass="form-control"></asp:TextBox>
                                                    </div>                                           
                                                </div>
                                                <div class="form-group row no-gutters">                                            
                                                    <asp:Label ID="Label2" runat="server" Text="Phone Number" CssClass="col-lg-2 col-form-label text-primary "></asp:Label>
                                                    <div class="col-lg-4">
                                                        <asp:TextBox ID="txtPhone" runat="server" MaxLength="12" CssClass="form-control" onkeyup="PhoneFormat('MainContent_txtPhone')" pattern="\d{3}[\-]\d{3}[\-]\d{4}" title="use format ###-###-####"   placeholder="###-###-####" required="required"></asp:TextBox>
                                                    </div>
                                                    <%--<div class="col-lg-2"></div>--%>
                                                    <div class="col-lg-2">
                                                        <asp:Label ID="Label4" runat="server"  Text="Email Address" CssClass="col-form-label text-primary"></asp:Label>
                                                    </div>
                                                     <div class="col-lg-4" >
                                                         <asp:TextBox ID="txtMail" runat="server" Type="email" CssClass="form-control" placeholder="user@domian.xxx" required="required" pattern="[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,}$" title="please provide a valid email address"></asp:TextBox>
                                                     </div>                                     
                                                </div>    
                                                <div class="form-group row no-gutters" runat="server" id="company_row">  
                                                    <asp:Label ID="Label25" runat="server" Text="Company name" CssClass="col-lg-2 col-form-label text-primary "></asp:Label>
                                                     <div class="col-lg-4">
                                                        <asp:TextBox runat="server" id="txtCompany" CssClass="form-control" ></asp:TextBox>
                                                     </div>
                                                    <div class="col-lg-6">
                                                    </div>
                                                </div>
                                                <div class="form-group row  no-gutters" > 
                                                    <div class="col-lg-2">
                                                        <asp:Label ID="Label5" runat="server"   CssClass="col-form-label text-primary" Text="Time Class"></asp:Label>
                                                    </div>
                                                    <div class="col-lg-4">
                                                        <asp:DropDownList ID="ddlTypeClass" runat="server" AppendDataBoundItems="True" CssClass="form-control" required="required">
                                                            <asp:ListItem Value="">Select</asp:ListItem>
                                                            <asp:ListItem Value="1">1.5 hours painting (kids)</asp:ListItem>
                                                            <asp:ListItem Value="2">2 hours painting</asp:ListItem>
                                                            <asp:ListItem Value="3">3 hours painting</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                    <%--<div class="col-lg-2">                                                
                                                    </div>  --%>                                         
                                                    <div class="col-lg-2">
                                                        <asp:Label ID="Label6" runat="server"   CssClass="col-form-label text-primary" Text="Event Date and Time"></asp:Label>
                                                    </div>
                                                    <div class="col-lg-2">
                                                        <div class="row no-gutters" >
                                                            <div class="col-lg-10 " runat="server" id="divDate">
                                                                <asp:TextBox ID="txtDate" type="date" runat="server" CssClass="form-control" MaxLength="10" required="required"></asp:TextBox>
                                                                <asp:TextBox ID="hdnDateExtender" runat="server" Visible="false"></asp:TextBox>
                                                            </div>
                                                            <div class="col-lg-2 text-left" runat="server" id="divDateButton">
                                                                <asp:ImageButton ID="imgCal" runat="server" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="22px" Height="22px" />
                                                                <ajaxToolkit:CalendarExtender ID="CalendarExtender1" runat="server" PopupButtonID="imgCal" TargetControlID="txtDate" Format="MM/dd/yyyy"></ajaxToolkit:CalendarExtender>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="col-lg-2">
                                                        <asp:DropDownList ID="ddlHour" runat="server" class="form-control" required="required">
                                                            <asp:ListItem Selected="True" Value="">Select</asp:ListItem>
                                                            <asp:ListItem Value="09:00">9:00 AM</asp:ListItem>                                    
                                                            <asp:ListItem Value="09:30">9:30 AM</asp:ListItem>
                                                            <asp:ListItem Value="10:00">10:00 AM</asp:ListItem>
                                                            <asp:ListItem Value="10:30">10:30 AM</asp:ListItem>
                                                            <asp:ListItem Value="11:00">11:00 AM</asp:ListItem>
                                                            <asp:ListItem Value="11:30">11:30 AM</asp:ListItem>
                                                            <asp:ListItem Value="12:00">12:00 PM</asp:ListItem>
                                                            <asp:ListItem Value="12:30">12:30 PM</asp:ListItem>
                                                            <asp:ListItem Value="13:00">1:00 PM</asp:ListItem>
                                                            <asp:ListItem Value="13:30">1:30 PM</asp:ListItem>
                                                            <asp:ListItem Value="14:00">2:00 PM</asp:ListItem>
                                                            <asp:ListItem Value="14:30">2:30 PM</asp:ListItem>
                                                            <asp:ListItem Value="15:00">3:00 PM</asp:ListItem>
                                                            <asp:ListItem Value="15:30">3:30 PM</asp:ListItem>
                                                            <asp:ListItem Value="16:00">4:00 PM</asp:ListItem>
                                                            <asp:ListItem Value="16:30">4:30 PM</asp:ListItem>
                                                            <asp:ListItem Value="17:00">5:00 PM</asp:ListItem>
                                                            <asp:ListItem Value="17:30">5:30 PM</asp:ListItem>
                                                            <asp:ListItem Value="18:00">6:00 PM</asp:ListItem>
                                                            <asp:ListItem Value="18:30">6:30 PM</asp:ListItem>
                                                            <asp:ListItem Value="19:00">7:00 PM</asp:ListItem>
                                                            <asp:ListItem Value="19:30">7:30 PM</asp:ListItem>
                                                            <asp:ListItem Value="20:00">8:00 PM</asp:ListItem>
                                                            <asp:ListItem Value="20:30">8:30 PM</asp:ListItem>
                                                            <asp:ListItem Value="21:00">9:00 PM</asp:ListItem>
                                                            <asp:ListItem Value="21:30">9:30 PM</asp:ListItem>
                                                            <asp:ListItem Value="22:00">10:00 PM</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>  
                                                </div>                                                                                
                                                <div class="form-group row  no-gutters" > 
                                                    <div class="col-lg-2">
                                                        <asp:Label ID="Label7" runat="server" Text="Approximate # of Guests " CssClass="col-form-label text-primary"></asp:Label>
                                                    </div>
                                                    <div class="col-lg-4">
                                                        <asp:Textbox id="txtGuests" runat="server" Class="form-control" type="number"  min="0" step="1" pattern="[0-9]" title="Numbers only" required="required"></asp:Textbox>
                                                    </div>
                                                    <%--<div class="col-lg-2">
                                                    </div>--%>
                                                    <div class="col-lg-2">
                                                        <asp:Label ID="Label20" runat="server" Text="Passcode" CssClass="col-form-label text-primary" ></asp:Label>
                                                    </div>
                                                    <div class="col-lg-4">
                                                        <asp:TextBox ID="txtPasscode" runat="server" Class="form-control"></asp:TextBox>
                                                    </div>
                                                    <%--<div class="col-lg-2">
                                                    </div>--%>
                                                </div>                                       
                                                <div class="form-group row  no-gutters" > 
                                                    <div class="col-lg-2">
                                                        <asp:Label ID="Label19" runat="server"  CssClass="col-form-label text-primary"  Text="Party Title" ></asp:Label>
                                                    </div>
                                                    <div class="col-lg-4">
                                                        <asp:TextBox ID="txtPartyOccasion" runat="server" Class="form-control" required="required"></asp:TextBox>
                                                    </div>
                                                    <div class="col-lg-2">
                                                        <asp:Label ID="Label8" runat="server"  CssClass="col-form-label text-primary"  Text="Art Type" ></asp:Label>
                                                    </div>
                                                    <div class="col-lg-2">
                                                        <asp:RadioButtonList runat="server" ID="OpArtType" CssClass="form_control" RepeatColumns="2">
                                                            <asp:ListItem Selected="True" Text="PWAT Art" Value="1"></asp:ListItem>
                                                            <asp:ListItem Text="Custom Art" Value="2"></asp:ListItem>
                                                        </asp:RadioButtonList>
                                                    </div>
                                                    <div class="col-lg-2">
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <hr runat="server" id="line_Event"/>
                                        <div class="card border-secondary mb-3" runat="server" id="card_EventAdress">
                                            <div class="card-header text-primary">Event Address</div>
                                            <div class="card-body">
                                                <div class="form-group row  no-gutters" >
                                                    <div class="col-lg-2">
                                                        <asp:Label ID="Label18" runat="server" Text="Event Address" CssClass="col-form-label text-secondary"></asp:Label>
                                                    </div>
                                                    <div class="col-lg-4">
                                                        <asp:TextBox ID="txtEventAddress" runat="server" CssClass="form-control" required="required"></asp:TextBox>                                                                            
                                                    </div>
                                                    <%--<div class="col-lg-2">
                                                    </div>--%>
                                                    <div class="col-lg-2">
                                                        <asp:Label ID="Label21" runat="server" Text="Event Address 2" CssClass="col-form-label text-secondary"></asp:Label>
                                                    </div>
                                                    <div class="col-lg-4">
                                                        <asp:TextBox ID="txtEventAddress2" runat="server" CssClass="form-control"></asp:TextBox>   
                                                    </div>
                                                    <%--<div class="col-lg-2">
                                                    </div>--%>
                                                </div>                                            
                                                <div class="form-group row  no-gutters" >
                                                    <div class="col-lg-2">
                                                        <asp:Label ID="Label22" runat="server" Text="Event City" CssClass="col-form-label text-secondary"></asp:Label>
                                                    </div>
                                                    <div class="col-lg-4">
                                                        <asp:TextBox ID="txtEventCity" runat="server" CssClass="form-control" required="required"></asp:TextBox>                                                                            
                                                    </div>
                                                    <%--<div class="col-lg-2">
                                                    </div>--%>
                                                    <div class="col-lg-2">
                                                        <asp:Label ID="Label23" runat="server" Text="Event State" CssClass="col-form-label text-secondary"></asp:Label>
                                                    </div>
                                                    <div class="col-lg-4">
                                                        <asp:DropDownList ID="ddlEventState" runat="server" DataSourceID="SqlDataSourceStates" DataTextField="state" DataValueField="id_state"  CssClass="form-control" required="required" AppendDataBoundItems="True">
                                                            <asp:ListItem Value="">Select</asp:ListItem>
                                                        </asp:DropDownList>                                                                             
                                                    </div>
                                                    <%--<div class="col-lg-2">
                                                    </div>--%>
                                                </div>
                                                <div class="form-group row  no-gutters" >
                                                    <div class="col-lg-2">
                                                        <asp:Label ID="Label24" runat="server" Text="Event Zip Code" CssClass="col-form-label text-secondary"></asp:Label>
                                                    </div>
                                                    <div class="col-lg-4">
                                                        <asp:TextBox ID="txtEventZipCode" type="number" CssClass="form-control" runat="server" required="required" placeholder="#####" maxlength="5" pattern="[0-9]{5}" title="please enter a valid zip code"></asp:TextBox>
                                                    </div>
                                                    <%--<div class="col-lg-2">
                                                    </div>--%>
                                                    <div class="col-lg-4">
                                                        <asp:CheckBox runat="server" ID="chkUseSameAddress" CssClass="form-fontrol" AutoPostBack="true" Text="Use this address as CC billing address" OnCheckedChanged="chkUseSameAddress_CheckedChanged" />
                                                    </div>
                                                    <div class="col-lg-2">
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <hr />
                                        <div class="card border-secondary mb-3" >
                                            <div class="card-header text-primary">CC Information</div>
                                            <div class="card-body">
                                                <div class="form-group row  no-gutters" > 
                                                    <div class="col-lg-2">                                                
                                                    </div>
                                                    <div class="col-10">
                                                        <div class="form-group row  no-gutters" > 
                                                            <div class="col-lg-2">
                                                                <asp:Label ID="Label12" runat="server" text="Name on Card" CssClass="col-form-label text-secondary"  ></asp:Label>
                                                            </div>
                                                            <div class="col-lg-4">
                                                                <asp:TextBox ID="txtNameCard" runat="server" CssClass="form-control" required="required"></asp:TextBox>
                                                            </div>
                                                            <%--<div class="col-lg-2">
                                                            </div>--%>
                                                            <div class="col-lg-2">
                                                                <asp:Label ID="Label9" runat="server" Text="Credit Card #" CssClass="col-form-label text-secondary"></asp:Label>
                                                            </div>
                                                            <div class="col-lg-4">                                                       
                                                                <asp:TextBox ID="txtNumberCard" type="number" runat="server" MaxLength="16" Class="form-control"  OnTextChanged="txtNumberCard_TextChanged" AutoPostBack="true"   placeholder="No spaces please." required="required" pattern="[0-9]{16}" title="Numbers only" ></asp:TextBox>                                                        
                                                                <small class="text-danger"><asp:Label runat="server" ID="lblCardValidator"></asp:Label></small>
                                                            </div>     
                                                            <%--<div class="col-lg-2">
                                                            </div>--%>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="form-group row  no-gutters" > 
                                                    <div class="col-lg-2">
                                                    </div>          
                                                    <div class="col-lg-10">
                                                        <div class="form-group row  no-gutters" >
                                                            <div class="col-lg-2">
                                                                <asp:Label ID="Label14" runat="server" Text="Security Code" CssClass="col-form-label text-secondary"></asp:Label>
                                                            </div>
                                                            <div class="col-lg-4">
                                                                <asp:TextBox ID="txtSecurityCode" type="number"  runat="server" Class="form-control" placeholder="No spaces please." MaxLength="4" required="required" pattern="[0-9]+" title="Numbers only" ></asp:TextBox>
                                                            </div>
                                                            <%--<div class="col-lg-2">
                                                            </div>--%>
                                                            <div class="col-lg-2">
                                                                <asp:Label ID="Label10" runat="server" Text="Expiration Date" CssClass="col-form-label text-secondary"></asp:Label>
                                                            </div>
                                                            <div class="col-lg-2">
                                                                <asp:DropDownList ID="ddlExpirationCardMonth" runat="server" required="required" CssClass="form-control">
                                                                    <asp:ListItem Value="">Select</asp:ListItem>
                                                                    <asp:ListItem Value="01">01-January</asp:ListItem>
                                                                    <asp:ListItem Value="02">02-February</asp:ListItem>
                                                                    <asp:ListItem Value="03">03-March</asp:ListItem>
                                                                    <asp:ListItem Value="04">04-April</asp:ListItem>
                                                                    <asp:ListItem Value="05">05-May</asp:ListItem>
                                                                    <asp:ListItem Value="06">06-June</asp:ListItem>
                                                                    <asp:ListItem Value="07">07-July</asp:ListItem>
                                                                    <asp:ListItem Value="08">08-August</asp:ListItem>
                                                                    <asp:ListItem Value="09">09-September</asp:ListItem>
                                                                    <asp:ListItem Value="10">10-October</asp:ListItem>
                                                                    <asp:ListItem Value="11">11-November</asp:ListItem>
                                                                    <asp:ListItem Value="12">12-December</asp:ListItem>
                                                                </asp:DropDownList>                                                
                                                            </div>
                                                            <div class="col-lg-2">
                                                                <asp:DropDownList ID="ddlExpirationDateYear" runat="server" required="required" CssClass="form-control" AppendDataBoundItems="true">
                                                                    <asp:ListItem Value="">Select</asp:ListItem>
                                                                </asp:DropDownList>
                                                            </div>
                                                           <%-- <div class="col-lg-2">
                                                            </div>--%>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="form-group row  no-gutters" >                                                     
                                                        <div class="col-lg-2">
                                                        </div>  
                                                        <div class="col-lg-10">
                                                            <div class="card border-secondary mb-3" >
                                                                  <div class="card-header text-primary">Billing Information</div>
                                                                  <div class="card-body">
                                                                    <div class="form-group row  no-gutters" runat="server" id="card_row_billing1" >                                                    
                                                                        <div class="col-lg-2">
                                                                            <asp:Label ID="Label13" runat="server" Text="Billing Address" CssClass="col-form-label text-secondary"></asp:Label>
                                                                        </div>
                                                                        <div class="col-lg-4">
                                                                            <asp:TextBox ID="txtBillingAddress" runat="server" CssClass="form-control" required="required"></asp:TextBox>                                                                            
                                                                        </div>
                                                                        <%--<div class="col-lg-2">
                                                                        </div>--%>
                                                                        <div class="col-lg-2">
                                                                            <asp:Label ID="Label15" runat="server" Text="Billing Address 2" CssClass="col-form-label text-secondary"></asp:Label>
                                                                        </div>
                                                                        <div class="col-lg-4">
                                                                            <asp:TextBox ID="txtBillingAddress2" runat="server" CssClass="form-control"></asp:TextBox>   
                                                                        </div>
                                                                        <%--<div class="col-lg-2">
                                                                        </div>--%>
                                                                    </div>
                                                                    <div class="form-group row  no-gutters" runat="server" id="card_row_billing2" >  
                                                                       <div class="col-lg-2">
                                                                            <asp:Label ID="Label16" runat="server" Text="Billing City" CssClass="col-form-label text-secondary"></asp:Label>
                                                                        </div>
                                                                        <div class="col-lg-4">
                                                                            <asp:TextBox ID="txtBillingCity" runat="server" CssClass="form-control" required="required"></asp:TextBox>                                                                            
                                                                        </div>
                                                                        <%--<div class="col-lg-2">
                                                                        </div>--%>
                                                                        <div class="col-lg-2">
                                                                            <asp:Label ID="Label17" runat="server" Text="Billing State" CssClass="col-form-label text-secondary"></asp:Label>
                                                                        </div>
                                                                        <div class="col-lg-4">
                                                                            <asp:DropDownList ID="ddlStates" runat="server" DataSourceID="SqlDataSourceStates" DataTextField="state" DataValueField="id_state"  CssClass="form-control" required="required" AppendDataBoundItems="True">
                                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                            </asp:DropDownList>                                                                              
                                                                        </div>
                                                                        <%--<div class="col-lg-2">
                                                                        </div>--%>
                                                                    </div>
                                                                      <div class="form-group row  no-gutters" >                                                    
                                                                        <div class="col-lg-2">
                                                                            <asp:Label ID="Label11" runat="server" Text="Billing Zip Code" CssClass="col-form-label text-secondary"></asp:Label>
                                                                        </div>
                                                                        <div class="col-lg-4">
                                                                            <asp:TextBox ID="txtZipCode" type="number" CssClass="form-control" runat="server" required="required" placeholder="#####" maxlength="5" pattern="[0-9]{5}" title="please enter a valid zip code"></asp:TextBox>
                                                                        </div>
                                                                        <div class="col-lg-6">
                                                                        </div>
                                                                    </div>
                                                                  </div>                                                      
                                                            </div>
                                                        </div>                                                    
                                                </div>
                                            </div>
                                        </div>
                                        <hr />
                                        <div class="card border-secondary mb-3" >
                                            <div class="card-header text-primary">Comments/Additional Information</div>
                                            <div class="card-body">
                                                <div class="form-group row  no-gutters" >                                                                     
                                                    <div class="col-lg-12">
                                                        <asp:TextBox ID="txtComents"  runat="server" CssClass="form-control" Height="100px" TextMode="MultiLine" MaxLength="1000"></asp:TextBox>
                                                    </div>                                                   
                                                </div>
                                                <div class="form-group row" >
                                                    <div class="col-lg-12 text-center">  
                                                        <asp:Button ID="cmdSubmit" runat="server" Text="Submit" CssClass="btn btn-primary form-control"  OnClick="cmdSubmit_Click"  />
                                                    </div>
                                                </div>
                                                
                                            </div>
                                        </div>         
                                    </div>
                                </div>
                              </div>
                            </div>                          
                             <asp:SqlDataSource ID="SqlDataSourceStates" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_States" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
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
                        
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="cmdSubmit" />
                    </Triggers>
            </asp:UpdatePanel>
         </div>
    </div>
</asp:Content>
