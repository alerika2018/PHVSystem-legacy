<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MilesReport.aspx.cs" Inherits="PHVManagement.MilesReport" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">                     
            <div class="table-responsive">
                <div class="container">
                    <div class="row">
                        <div class="col-lg-12">
                            <div class="form-group row ">                                                                                                              
                                <div class="col-lg-1">
                                    <asp:Label ID="Label3" runat="server" Text="Initial Date" class="text-primary"></asp:Label>
                                </div>
                                <div class="col-lg-3" runat="server" id="divInitDate" >
                                    <asp:TextBox ID="txtInitDate" runat="server"  MaxLength="10" CssClass="form-control" type="date"></asp:TextBox>
                                    <asp:TextBox ID="hdnInitDateExtender" runat="server" Visible="false"></asp:TextBox>
                                </div>
                                <div class="col-lg-1" runat="server" id="divInitButtonDate" >
                                    <asp:ImageButton ID="imgInitDate" runat="server" Height="20px" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="20px" />
                                </div>
                                <div class="col-lg-1">
                                    <asp:Label ID="Label1" runat="server" Text="End Date" class="text-primary"></asp:Label>
                                </div>
                                <div class="col-lg-3" runat="server" id="divEndDate" >
                                    <asp:TextBox ID="txtEndDate" runat="server"  MaxLength="10" CssClass="form-control" type="date"></asp:TextBox>
                                    <asp:TextBox ID="hdnEndDateExtender" runat="server" Visible="false"></asp:TextBox>
                                </div>
                                <div class="col-lg-1" runat="server" id="divEndButtonDate" >
                                    <asp:ImageButton ID="imgEndDate" runat="server" Height="20px" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="20px" />
                                </div>
                                <div class="col-lg-2">
                                    <asp:Button ID="cmdSearch" runat="server" Text="Generate" CssClass="btn btn-success btn-sm form-control" OnClick="cmdSearch_Click"/>                 
                                </div>                                        
                            </div>
                        </div>

                        <div class="table-responsive " >
                            <asp:GridView ID="GVMiles" runat="server" DataSourceID="SqlDataSourceMiles" AutoGenerateColumns="False" ShowFooter="True" CssClass="table.m table-hover table-bordered">
                                <Columns>
                                    <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="True" SortExpression="Date" DataFormatString="{0:MM/dd/yyyy}" HtmlEncode="False"  />
                                    <asp:BoundField DataField="Date" HeaderText="Time" ReadOnly="True" SortExpression="Date" DataFormatString="{0:t}" HtmlEncode="False"  />
                                    <asp:BoundField DataField="Origin" HeaderText="Origin" ReadOnly="True" SortExpression="Origin" />
                                    <asp:BoundField DataField="Destination" HeaderText="Destination" ReadOnly="True" SortExpression="Destination" />
                                    <asp:BoundField DataField="Purpose" HeaderText="Purpose" ReadOnly="True" SortExpression="Purpose" />
                                    <asp:BoundField DataField="Vehicle" HeaderText="Vehicle" ReadOnly="True" SortExpression="Vehicle"/>
                                    <asp:BoundField DataField="start" HeaderText="Start" ReadOnly="True" SortExpression="start" />
                                    <asp:BoundField DataField="End" HeaderText="End" ReadOnly="True" SortExpression="End" />
                                    <asp:BoundField DataField="Total Miles" HeaderText="Miles" ReadOnly="True" SortExpression="Total Miles" />
                                    <asp:BoundField DataField="$" HeaderText="$" ReadOnly="True" SortExpression="Total $" DataFormatString = "{0:c}" />                                      
                                    <asp:BoundField DataField="Expenses" HeaderText="Expenses" ReadOnly="True" SortExpression="Expenses" DataFormatString = "{0:c}" />  
                                    
                                    <asp:TemplateField HeaderText="Notes" FooterStyle-HorizontalAlign="Center">  
                                        <ItemTemplate>                                            
                                            <asp:Label runat="server" ID="lblNotes" text='<%# Bind("Notes") %>' ></asp:Label>
                                        </ItemTemplate>
                                        <FooterTemplate > 
                                            <button type="button" id="imgPrint" style="background-color:transparent; border-color:transparent;"  onserverclick="imgPrint_ServerClick"  runat="server">
                                                <asp:Image ID="Image1" runat="server" ImageUrl="~/Images/print.gif" Width="30px" Height="30px"  />
                                            </button> 
                                        </FooterTemplate>
                                    </asp:TemplateField>                                    
                                </Columns>
                                <HeaderStyle CssClass="table-primary" />
                                <FooterStyle CssClass="table-default" />
                                <RowStyle CssClass="" />    
                                <SelectedRowStyle CssClass="table-active" />
                                <PagerStyle CssClass="" />
                                <AlternatingRowStyle CssClass="" />
                            </asp:GridView>
                        </div>

                        <asp:SqlDataSource ID="SqlDataSourceMiles" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_Miles_GetTrips_ByDates" SelectCommandType="StoredProcedure">
                            <SelectParameters>
                                <asp:SessionParameter DbType="String" Name="DateInit" SessionField="InitDate_PayRoll" />
                                <asp:SessionParameter DbType="String" Name="DateEnd" SessionField="EndDate_PayRoll" />                                
                            </SelectParameters>
                        </asp:SqlDataSource>    

                        <ajaxtoolkit:CalendarExtender ID="CalendarExtender1" runat="server" Enabled="True" PopupButtonID="imgInitDate" TargetControlID="txtInitDate" Format="MM/dd/yyyy"></ajaxtoolkit:CalendarExtender>
                        <ajaxtoolkit:CalendarExtender ID="CalendarExtender2" runat="server" Enabled="True" PopupButtonID="imgEndDate" TargetControlID="txtEndDate" Format="MM/dd/yyyy"> </ajaxtoolkit:CalendarExtender>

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
            </div>            
         </div>
    </div>
</asp:Content>
