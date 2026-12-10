<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="miles.aspx.cs" Inherits="Miles.miles" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">    
     <meta name="viewport" content="width=device-width, initial-scale=1"/> 
    <link href="Content/bootstrap.min.css" rel="stylesheet" />
    <script src="Scripts/jquery-3.0.0.slim.min.js"></script>
    <script src="Scripts/popper.min.js"></script>
    <script src="Scripts/bootstrap.min.js"></script>    
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager runat="server"></asp:ScriptManager>
        <br />
        <div class="table-responsive">
        <div class="container">
            <div class="card border-secondary">`
              <div class="card-header">Miles</div> 
              <div class="card-body">
                  <div class="form-row">
                    <div class="col-lg-2">
                        <asp:Label runat="server" ID="Label7" Text="Code" CssClass="text-primary"></asp:Label>
                    </div>
                    <div class="col-lg-8">
                        <asp:TextBox runat="server" CssClass="form-control" ID="txtCode" placeholder="insert code"></asp:TextBox>
                    </div>
                    <div class="col-lg-2">
                        <asp:Button runat="server" CssClass="btn btn-primary form-control" Text="Search" ID="btnSearch" OnClick="btnSearch_Click"  />
                    </div>
                </div>
              </div>
            </div>
            <br />
            <div class="card border-secondary" runat="server" id="panel_trips" visible="false">
                <div class="card-header">Previous Trips</div>
                <div class="card-body">
                    <div class="form-row">
                        <div class="col-lg-12">
                            <asp:Button runat="server" ID="cmdtest" Text="test" OnClick="cmdtest_Click" Visible="false" />
                            <asp:CheckBox runat="server" ID="chkAll" Text="Show all" AutoPostBack="true" OnCheckedChanged="chkAll_CheckedChanged" />
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="col-lg-12">
                            <div class="table-responsive">
                            <%--<asp:GridView ID="GridView1" runat="server" DataSourceID="SqlDataSourceTrips" AutoGenerateColumns="False" CssClass="table table-hover table-bordered table-condensed" AllowPaging="True" PagerSettings-Position="TopAndBottom" PagerSettings-PageButtonCount="30">       --%>
                            <asp:GridView ID="GridViewTrips" OnDataBinding="GridViewTrips_DataBinding" runat="server" DataSourceID="SqlDataSourceTrips" AutoGenerateColumns="False" CssClass="table table-hover table-bordered table-condensed">       
                                <Columns>    
                                     <asp:TemplateField>
                                        <HeaderTemplate>
                                            <asp:Button ID="cmdNewTrip" runat="server" Text="+" CssClass="btn btn-danger btn-sm" OnClick="cmdNewTrip_Click" ToolTip="Add new trip" UseSubmitBehavior="false" /> 
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <asp:Button ID="cmdEditTrip" runat="server" Text="Edit" CssClass="btn btn-secondary btn-sm" OnClick="cmdEditTrip_Click" ToolTip="Edit trip" UseSubmitBehavior="false" /> 
                                        </ItemTemplate>
                                     </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Date">
                                        <ItemTemplate>
                                            <asp:HiddenField runat="server" ID="hdn_id_trip" Value='<%# Bind("id_trip") %>' />
                                            <asp:Label runat="server" ID="lblDate" text='<%# Bind("date") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Vehicle">
                                        <ItemTemplate>
                                            <asp:HiddenField runat="server" ID="hdn_id_vehicle" Value='<%# Bind("id_vehicle") %>' />
                                            <asp:Label runat="server" ID="lblVehicle" text='<%# Bind("Vehicle") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Origin">
                                        <ItemTemplate>
                                            <asp:HiddenField runat="server" ID="hdn_id_origin" Value='<%# Bind("id_origin") %>' />
                                            <asp:Label runat="server" ID="lblOrigin" text='<%# Bind("Origin") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Destination">
                                        <ItemTemplate>
                                            <asp:HiddenField runat="server" ID="hdn_id_Destination" Value='<%# Bind("id_Destination") %>' />
                                            <asp:Label runat="server" ID="lblDestination" text='<%# Bind("Destination") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>     
                                    <asp:TemplateField HeaderText="Purpose">
                                        <ItemTemplate>
                                            <asp:HiddenField runat="server" ID="hdn_id_Purpose" Value='<%# Bind("id_Purpose") %>' />
                                             <asp:Label runat="server" ID="lblPurpose" text='<%# Bind("Purpose") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Expenses">
                                        <ItemTemplate>
                                            <asp:Label runat="server" ID="lblExpenses" text='<%# Bind("Expenses") %>'></asp:Label>
                                            <asp:HiddenField runat="server" ID="hdn_start_Odometer" Value='<%# Bind("[Start Odometer]") %>' />
                                            <asp:HiddenField runat="server" ID="hdn_end_Odometer" Value='<%# Bind("[End Odometer]") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>                                    
                                    <asp:TemplateField>
                                        <ItemTemplate>  
                                            <asp:Button runat="server" CssClass="btn btn-danger form-control btn-sm" ID="cmdDelete" Text="Delete" OnClick="cmdDelete_Click" UseSubmitBehavior="false" />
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
            </div>
            <div class="card border-secondary" runat="server" id="panel_new_trip" visible="false">
              <div class="card-header"><asp:Label runat="server" ID="lblTrip" CssClass="text-primary"></asp:Label></div>
              <div class="card-body">
                <div class="form-row">
                    <div class="col-lg-2">
                        <asp:HiddenField runat="server" ID="hdn_id_trip_update" Value="0" />
                        <asp:Label runat="server" ID="Label9" Text="Date" CssClass="text-primary"></asp:Label>
                    </div>
                    <div class="col-lg-4" runat="server" id="divDate">                                                      
                        <asp:textbox class="form-control" type="date" MaxLength="10" runat="server"  id="txtDate" placeholder="__/__/____" pattern="(0[1-9]|1[012])[- /.](0[1-9]|[12][0-9]|3[01])[- /.](19|20)\d\d" title="use format mm/dd/yyyy" required="required"></asp:textbox>      
                        <asp:TextBox ID="hdnDateExtender" runat="server" Visible="false"></asp:TextBox>
                    </div>
                    <div class="col-lg-1" runat="server" id="divDateButton">         
                        <asp:ImageButton ID="imgDate" CssClass="" runat="server" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="20px" Height="20px" />   
                        <ajaxToolkit:CalendarExtender ID="CalendarExtender1" runat="server" TargetControlID="txtDate" PopupButtonID="imgDate" PopupPosition="TopRight" Format="MM/dd/yyyy" />                          
                    </div>
                    <div class="col-lg-2" runat="server" id="div1">
                        <asp:DropDownList ID="ddlHour" runat="server" CssClass="form-control" required="required">
                            <asp:ListItem Selected="True" Value="">Select</asp:ListItem>
                            <asp:ListItem Value="1">1</asp:ListItem>
                            <asp:ListItem Value="2">2</asp:ListItem>
                            <asp:ListItem Value="3">3</asp:ListItem>
                            <asp:ListItem Value="4">4</asp:ListItem>
                            <asp:ListItem Value="5">5</asp:ListItem>
                            <asp:ListItem Value="6">6</asp:ListItem>
                            <asp:ListItem Value="7">7</asp:ListItem>                                                                    
                            <asp:ListItem Value="8">8</asp:ListItem>
                            <asp:ListItem Value="9">9</asp:ListItem>
                            <asp:ListItem Value="10">10</asp:ListItem>
                            <asp:ListItem Value="11">11</asp:ListItem>                            
                            <asp:ListItem Value="12">12</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-lg-2" runat="server" id="div2">
                        <asp:DropDownList ID="ddlMinutes" runat="server" CssClass="form-control" required="required">
                            <asp:ListItem Value="00">00</asp:ListItem>
                            <asp:ListItem Value="01">01</asp:ListItem>
                            <asp:ListItem Value="02">02</asp:ListItem>
                            <asp:ListItem Value="03">03</asp:ListItem>
                            <asp:ListItem Value="04">04</asp:ListItem>
                            <asp:ListItem Value="05">05</asp:ListItem>
                            <asp:ListItem Value="06">06</asp:ListItem>
                            <asp:ListItem Value="07">07</asp:ListItem>                                                                    
                            <asp:ListItem Value="08">08</asp:ListItem>
                            <asp:ListItem Value="09">09</asp:ListItem>
                            <asp:ListItem Value="10">10</asp:ListItem>
                            <asp:ListItem Value="11">11</asp:ListItem>                            
                            <asp:ListItem Value="12">12</asp:ListItem>
                            <asp:ListItem Value="13">13</asp:ListItem>
                            <asp:ListItem Value="14">14</asp:ListItem>
                            <asp:ListItem Value="15">15</asp:ListItem>
                            <asp:ListItem Value="16">16</asp:ListItem>
                            <asp:ListItem Value="17">17</asp:ListItem>
                            <asp:ListItem Value="18">18</asp:ListItem>
                            <asp:ListItem Value="19">19</asp:ListItem>
                            <asp:ListItem Value="20">20</asp:ListItem>
                            <asp:ListItem Value="21">21</asp:ListItem>
                            <asp:ListItem Value="22">22</asp:ListItem>
                            <asp:ListItem Value="23">23</asp:ListItem>
                            <asp:ListItem Value="24">24</asp:ListItem>
                            <asp:ListItem Value="25">25</asp:ListItem>
                            <asp:ListItem Value="26">26</asp:ListItem>
                            <asp:ListItem Value="27">27</asp:ListItem>
                            <asp:ListItem Value="28">28</asp:ListItem>
                            <asp:ListItem Value="29">29</asp:ListItem>
                            <asp:ListItem Value="30">30</asp:ListItem>
                            <asp:ListItem Value="31">31</asp:ListItem>
                            <asp:ListItem Value="32">32</asp:ListItem>
                            <asp:ListItem Value="33">33</asp:ListItem>                            
                            <asp:ListItem Value="34">34</asp:ListItem>
                            <asp:ListItem Value="35">35</asp:ListItem>
                            <asp:ListItem Value="36">36</asp:ListItem>
                            <asp:ListItem Value="37">37</asp:ListItem>
                            <asp:ListItem Value="38">38</asp:ListItem>
                            <asp:ListItem Value="39">39</asp:ListItem>
                            <asp:ListItem Value="40">40</asp:ListItem>
                            <asp:ListItem Value="41">41</asp:ListItem>
                            <asp:ListItem Value="42">42</asp:ListItem>
                            <asp:ListItem Value="43">43</asp:ListItem>
                            <asp:ListItem Value="44">44</asp:ListItem>
                            <asp:ListItem Value="45">45</asp:ListItem>
                            <asp:ListItem Value="46">46</asp:ListItem>
                            <asp:ListItem Value="47">47</asp:ListItem>
                            <asp:ListItem Value="48">48</asp:ListItem>
                            <asp:ListItem Value="49">49</asp:ListItem>
                            <asp:ListItem Value="50">50</asp:ListItem>
                            <asp:ListItem Value="51">51</asp:ListItem>
                            <asp:ListItem Value="52">52</asp:ListItem>
                            <asp:ListItem Value="53">53</asp:ListItem>
                            <asp:ListItem Value="54">54</asp:ListItem>
                            <asp:ListItem Value="55">55</asp:ListItem>
                            <asp:ListItem Value="56">56</asp:ListItem>
                            <asp:ListItem Value="57">57</asp:ListItem>
                            <asp:ListItem Value="58">58</asp:ListItem>
                            <asp:ListItem Value="59">59</asp:ListItem>
                            <asp:ListItem Value="60">60</asp:ListItem>                            
                        </asp:DropDownList>
                    </div>
                    <div class="col-lg-1" runat="server" id="div3">
                        <asp:DropDownList ID="ddlAMPM" runat="server" CssClass="form-control" required="required">
                            <asp:ListItem Value="AM">AM</asp:ListItem>
                            <asp:ListItem Value="PM" Selected="True">PM</asp:ListItem>
                        </asp:DropDownList>
                    </div>                    
                </div>
                <div class="form-row">
                    <div class="col-lg-2">
                        <asp:Label runat="server" ID="lblOrigin" Text="Origin" CssClass="text-primary"></asp:Label>
                    </div>
                    <div class="col-lg-10">
                        <asp:DropDownList runat="server" ID="ddlOrigin" CssClass="form-control" AppendDataBoundItems="true" required="required" DataSourceID="SqlDataSourceOriginDestination" DataTextField="cOriginDestination" DataValueField="id_OriginDestination">
                            <asp:ListItem Value="" Text="Select"></asp:ListItem>
                        </asp:DropDownList> 
                    </div>
                </div>
                <div class="form-row">
                    <div class="col-lg-2">
                        <asp:Label runat="server" ID="Label1" Text="Destination" CssClass="text-primary"></asp:Label>
                    </div>
                    <div class="col-lg-10">
                        <asp:DropDownList runat="server" ID="ddlDestination" CssClass="form-control" AppendDataBoundItems="true" required="required" DataSourceID="SqlDataSourceOriginDestination" DataTextField="cOriginDestination" DataValueField="id_OriginDestination">
                            <asp:ListItem Value="" Text="Select"></asp:ListItem>
                        </asp:DropDownList> 
                    </div>
                </div>
                  <div class="form-row">
                    <div class="col-lg-2">
                        <asp:Label runat="server" ID="Label2" Text="Purpose" CssClass="text-primary"></asp:Label>
                    </div>
                    <div class="col-lg-10">
                        <asp:DropDownList runat="server" ID="ddlPurpose" CssClass="form-control" AppendDataBoundItems="true" required="required" DataSourceID="SqlDataSourcePurpose" DataTextField="cPurpose" DataValueField="id_Purpose">
                            <asp:ListItem Value="" Text="Select"></asp:ListItem>
                        </asp:DropDownList> 
                    </div>
                </div>
                  <hr />
                <div class="form-row">
                    <div class="col-lg-2">
                        <asp:Label runat="server" ID="Label3" Text="Vehicle" CssClass="text-primary"></asp:Label>
                    </div>
                    <div class="col-lg-10">
                        <asp:DropDownList runat="server" ID="ddlVehicle" CssClass="form-control" AppendDataBoundItems="true" required="required" DataSourceID="SqlDataSourceVehicle" DataTextField="cvehicle" DataValueField="id_vehicle" AutoPostBack="true" OnSelectedIndexChanged="ddlVehicle_SelectedIndexChanged">
                            <asp:ListItem Value="" Text="Select"></asp:ListItem>
                        </asp:DropDownList> 
                    </div>
                </div>
                <div class="form-row">
                    <div class="col-lg-2">
                        <asp:Label runat="server" ID="Label4" Text="Start Odometer" CssClass="text-primary"></asp:Label>
                    </div>
                    <div class="col-lg-10">
                       <asp:TextBox runat="server" CssClass="form-control" ID="txtStartOdometer" type="number" AutoPostBack="true" OnTextChanged="txtStartOdometer_TextChanged" ></asp:TextBox>
                    </div>
                </div>
                <div class="form-row">
                    <div class="col-lg-2">
                        <asp:Label runat="server" ID="Label5" Text="End Odometer" CssClass="text-primary"></asp:Label>
                    </div>
                    <div class="col-lg-10">
                        <asp:TextBox runat="server" CssClass="form-control" ID="txtEndOdometer" type="number" AutoPostBack="true" OnTextChanged="txtEndOdometer_TextChanged" ></asp:TextBox>
                    </div>
                </div>
                <div class="form-row">
                    <div class="col-lg-2">
                        
                    </div>
                    <div class="col-lg-10">
                        <small><asp:Label runat="server" ID="lblTotalMiles" Text="" CssClass="text-primary"></asp:Label></small>
                    </div>
                </div>
                <hr />
                <div class="form-row">
                    <div class="col-lg-2">
                        <asp:Label runat="server" ID="Label6" Text="Expenses" CssClass="text-primary"></asp:Label>
                    </div>
                    <div class="col-lg-10">
                        <asp:TextBox runat="server" ID="txtExpenses" CssClass="form-control"  placeholder="###.##" title="insert amount of money (###.##)" pattern="^\d{1,3}(,\d{3})*(\.\d+)?$" value="0" data-type="currency" ></asp:TextBox>
                    </div>
                </div>
                <hr />
                <div class="form-row">
                    <div class="col-lg-2">
                        <asp:Label runat="server" ID="Label8" Text="Notes" CssClass="text-primary"></asp:Label>
                    </div>
                    <div class="col-lg-10">
                        <asp:TextBox runat="server" ID="txtNotes" CssClass="form-control" TextMode="MultiLine" Height="70px" ></asp:TextBox>
                    </div>
                </div>
                <br />
               
                
                <div class="form-row">
                    <div class="col-lg-2"></div>
                    <div class="col-lg-4">
                         <asp:Button runat="server" id="cmdCancelTrip" CssClass="btn btn-secondary form-control" Text="Cancel trip" OnClick="cmdCancelTrip_Click" UseSubmitBehavior="false" />
                    </div>
                    <div class="col-lg-4">
                        <asp:Button runat="server" id="cmdSaveTrip" CssClass="btn btn-primary form-control" Text="Save trip" OnClick="cmdSaveTrip_Click" />
                    </div>
                    <div class="col-lg-2"></div>
                </div>
              </div>
            </div>

        </div>     
        </div>
        <asp:SqlDataSource ID="SqlDataSourceVehicle" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_MilesGetVehicles" SelectCommandType="StoredProcedure">                
            <SelectParameters>
                <asp:Parameter Name="id_system" Type="Int32" DefaultValue="1" />                
            </SelectParameters>
        </asp:SqlDataSource>
        <asp:SqlDataSource ID="SqlDataSourcePurpose" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_MilesGetPurpose" SelectCommandType="StoredProcedure">                
            <SelectParameters>
                <asp:Parameter Name="id_system" Type="Int32" DefaultValue="1" />                
            </SelectParameters>
        </asp:SqlDataSource>
        <asp:SqlDataSource ID="SqlDataSourceOriginDestination" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_MilesGetOriginsDestinations" SelectCommandType="StoredProcedure">                
            <SelectParameters>
                <asp:Parameter Name="id_system" Type="Int32" DefaultValue="1" />                
            </SelectParameters>
        </asp:SqlDataSource>
        <asp:SqlDataSource ID="SqlDataSourceTrips" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_MilesGetTrips" SelectCommandType="StoredProcedure">                
            <SelectParameters>
                <asp:Parameter Name="id_system" Type="Int32" DefaultValue="1" />     
                <asp:ControlParameter Name="all" Type="Int32" ControlID="chkAll" />
            </SelectParameters>
        </asp:SqlDataSource>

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
                    <asp:Label ID="lblDeleteMsg" runat="server" Text="You're going to permanently delete a trip, do you want to continue?"></asp:Label>
                </div>
                 <div class="modal-footer">   
                    <asp:Button ID="cmdConfirmDelete" runat="server" Text="Delete" CssClass="btn btn-primary" OnClick="cmdConfirmDelete_Click"  UseSubmitBehavior="false" />
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>        
    </div>
    <asp:HiddenField ID="hdnRow" runat="server" />
    </form>
</body>
</html>
