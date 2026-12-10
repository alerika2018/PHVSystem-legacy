<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Payroll.aspx.cs" Inherits="PHVManagement.Payroll" %>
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
                        <asp:Button ID="cmdCalculate" runat="server" Text="Generate" CssClass="btn btn-success btn-sm form-control" OnClick="cmdCalculate_Click"/>                                        
                    </div>                                        
                </div>
            
                <div class="table-responsive " style="min-height: 250px">
                    <asp:GridView ID="GVPayroll" runat="server" DataSourceID="SqlDataSourcePayroll" AutoGenerateColumns="False" ShowFooter="True" CssClass="table.m table-hover table-bordered">
                        <Columns>
                            <asp:BoundField DataField="Store" HeaderText="Store" ReadOnly="True" SortExpression="Store" />
                            <asp:BoundField DataField="Artist" HeaderText="Artist" ReadOnly="True" SortExpression="Artist" />
                            <asp:BoundField DataField="Date 1" HeaderText="Date" ReadOnly="True" SortExpression="Date 1" DataFormatString="{0:MM/dd/yyyy}" HtmlEncode="False" />
                            <asp:BoundField DataField="Hour" HeaderText="Hour" ReadOnly="True" SortExpression="Date 1" DataFormatString="{0:t}" HtmlEncode="False" />
                            <asp:BoundField DataField="Painting/Asisting/Bonus" HeaderText="Painting/Asisting/Bonus" ReadOnly="True" SortExpression="Painting/Asisting/Bonus" />
                            <asp:BoundField DataField="Type" HeaderText="Type" ReadOnly="True" SortExpression="Type" />
                            <asp:BoundField DataField="Payment" HeaderText="Payment" ReadOnly="True" DataFormatString = "{0:c}"  SortExpression="Payment" />
                            <asp:BoundField DataField="Pre-SKetch Payment" HeaderText="Pre-SKetch Payment" DataFormatString = "{0:c}" ReadOnly="True" SortExpression="Pre-SKetch Payment" />
                            <asp:BoundField DataField="Pre-Paint Payment" HeaderText="Pre-Paint Payment" DataFormatString = "{0:c}" ReadOnly="True" SortExpression="Pre-Paint Payment" />
                            <asp:BoundField DataField="Offsite Extra Hours" HeaderText="Offsite Extra Hours" ReadOnly="True" SortExpression="Offsite Extra Hours" />
                            <asp:BoundField DataField="Offsite Extra Hours Payment" HeaderText="Offsite Extra Hours Payment" DataFormatString = "{0:c}"  ReadOnly="True" SortExpression="Offsite Extra Hours Payment" />                            
                            <asp:BoundField DataField="SubTotal" HeaderText="SubTotal" ReadOnly="True" DataFormatString = "{0:c}" SortExpression="SubTotal" />
                            <asp:TemplateField HeaderText="Total by Painting/Asisting/Bonus">
                                <ItemTemplate>
                                    <asp:Label ID="lblTotalByPainting_Artisting_Bonus" runat="server" Text='<%# String.Format("{0:C}",Eval("[Total by Painting/Asisting/Bonus]")) %>'></asp:Label>
                                </ItemTemplate>
                                <FooterTemplate>
                                    <button type="button" id="imgSave" style="background-color:transparent; border-color:transparent;"  onserverclick="imgSave_Click"  runat="server"  UseSubmitBehavior="false">                                                     
                                        <asp:Image ID="imgPic" runat="server" ImageUrl="~/Images/save.png" Width="30px" Height="30px"  />
                                    </button> 
                                    <button type="button" id="imgPrint" style="background-color:transparent; border-color:transparent;"  onserverclick="imgPrint_Click"  runat="server"  UseSubmitBehavior="false">                                                     
                                        <asp:Image ID="Image1" runat="server" ImageUrl="~/Images/print.gif" Width="30px" Height="30px"  />
                                    </button> 
                                </FooterTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Total by Store and Artist">
                                <ItemTemplate>
                                    <asp:Label ID="lblTotalByStore" runat="server" Text='<%# String.Format("{0:C}",Eval("[Total by Store and Artist]")) %>'></asp:Label>
                                </ItemTemplate>
                                <FooterTemplate>
                                    <asp:Button ID="cmdDuplicated" runat="server" onclick="cmdDuplicated_Click" Text="RDP" ToolTip="Review Duplicated Paintings" />
                                </FooterTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Total by Artist">
                                <FooterTemplate>
                                    <asp:Label ID="lblGranTotalArtist" runat="server" ForeColor="Red"></asp:Label>
                                </FooterTemplate>
                                <ItemTemplate>
                                    <asp:Label ID="lblTotalArtist" runat="server" Text='<%# String.Format("{0:C}",Eval("[Total by Artist]")) %>'></asp:Label>
                                </ItemTemplate>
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
        </div>
    </div>
                            
    <asp:SqlDataSource ID="SqlDataSourcePayroll" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_VerNominaxFechasPaymentByArtist" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:SessionParameter DbType="String" Name="DateIni" SessionField="InitDate_PayRoll" />
            <asp:SessionParameter DbType="String" Name="DateEnd" SessionField="EndDate_PayRoll" />
            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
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
    
</asp:Content>
