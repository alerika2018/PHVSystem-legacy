<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PayrollNotifications.aspx.cs" Inherits="PHVManagement.PayrollNotifications" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">       
                <div class="form-group row ">                                                                                                              
                    <div class="col-lg-1">
                        <asp:Label ID="Label3" runat="server" Text="Initial Date" class="text-primary"></asp:Label>
                    </div>
                    <div class="col-lg-3" runat="server" id="divInitDate" >
                        <asp:TextBox ID="txtInitDate" runat="server"  MaxLength="10" CssClass="form-control" type="date"></asp:TextBox>
                        <asp:TextBox ID="hdnInitDateExtender" runat="server" Visible="false"></asp:TextBox>
                    </div>
                    <div class="col-lg-1" runat="server" id="divInitButtonDate" >
                        <asp:ImageButton ID="imgCal1Noti" runat="server" Height="20px" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="20px" />
                    </div>
                    <div class="col-lg-1">
                        <asp:Label ID="Label4" runat="server" Text="End Date" class="text-primary"></asp:Label>
                    </div>
                    <div class="col-lg-3" runat="server" id="divEndDate" >
                        <asp:TextBox ID="txtEndDate" runat="server"  MaxLength="10" CssClass="form-control" type="date"></asp:TextBox>
                        <asp:TextBox ID="hdnEndDateExtender" runat="server" Visible="false"></asp:TextBox>
                    </div>
                    <div class="col-lg-1" runat="server" id="divEndButtonDate" >
                        <asp:ImageButton ID="imgCal2Noti" runat="server" Height="20px" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="20px" />
                    </div>
                    <div class="col-lg-2">
                        <asp:Button ID="cmdSearch" runat="server" Text="Generate" CssClass="form-control btn btn-success" OnClick="cmdSearch_Click"/>                        
                    </div>                                        
                </div>
            
                <div class="table-responsive " style="min-height: 250px">
                    <asp:GridView ID="GridViewNotifications" runat="server" DataSourceID="SqlDataSourceNotifications" AutoGenerateColumns="False" ShowFooter="True" CssClass="table.m table-hover table-bordered">                        
                        <Columns>
                            <asp:BoundField DataField="Initial date" HeaderText="Initial date" SortExpression="Initial date" />
                            <asp:BoundField DataField="Final date" HeaderText="End date" SortExpression="Final date" />
                            <asp:BoundField DataField="Artist" HeaderText="Artist" SortExpression="Artist" />
                            <asp:BoundField DataField="File" HeaderText="File" SortExpression="File" />
                            <asp:TemplateField HeaderText="Mail">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtMail" runat="server" Height="24px" Text='<%# Bind("Mail") %>' Type="email" required="required" ></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="Last date sent" HeaderText="Last date sent"  SortExpression="Last date sent" />
                            <asp:BoundField DataField="Success" HeaderText="Success" ReadOnly="True" SortExpression="Success" />
                            <asp:TemplateField>
                                <ItemTemplate>
                                    <button type="button" id="imgDownload" style="background-color:transparent; border-color:transparent;" onserverclick="imgDownload_ServerClick" ToolTip="Download file"   runat="server"  UseSubmitBehavior="false">                                                     
                                        <asp:Image ID="imgPic" runat="server" ImageUrl="~/Images/download_pdf.jpg" Width="30px" Height="30px"  />
                                    </button>                                              
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Send">
                                <FooterTemplate>                                            
                                    <button type="button" id="imgSendAll" style="background-color:transparent; border-color:transparent;" onserverclick="imgSendAll_ServerClick" ToolTip="Send All"  runat="server"  UseSubmitBehavior="false">                                                     
                                        <asp:Image ID="imgPic2" runat="server" ImageUrl="~/Images/mail_all.jpg" Width="53px" Height="79px"  />
                                    </button>  
                                </FooterTemplate>
                                <ItemTemplate>                                            
                                    <button type="button" id="imgMail" style="background-color:transparent; border-color:transparent;" onserverclick="imgMail_ServerClick" ToolTip="Send to artist"  runat="server"  UseSubmitBehavior="false">                                                     
                                        <asp:Image ID="imgPic3" runat="server" ImageUrl="~/Images/mail.jpg"  Width="30px" Height="30px"  />
                                    </button>  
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
    <asp:SqlDataSource ID="SqlDataSourceNotifications" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_PayrollNotificationList" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:ControlParameter ControlID="txtInitDate" Name="dInitDatePayroll" PropertyName="Text" Type="String" />
            <asp:ControlParameter ControlID="txtEndDate" Name="dFinalDatePayroll" PropertyName="Text" Type="String" />
            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>
    <ajaxToolkit:CalendarExtender ID="CalendarExtender1" runat="server" Enabled="True" PopupButtonID="imgCal1Noti" TargetControlID="txtInitDate" Format="MM/dd/yyyy"></ajaxToolkit:CalendarExtender>
    <ajaxToolkit:CalendarExtender ID="CalendarExtender2" runat="server" Enabled="True" PopupButtonID="imgCal2Noti" TargetControlID="txtEndDate" Format="MM/dd/yyyy"></ajaxToolkit:CalendarExtender>
    <asp:HiddenField ID="hdnRowNotification" runat="server" />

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
