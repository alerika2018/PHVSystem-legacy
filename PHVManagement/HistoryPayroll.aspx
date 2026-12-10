<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="HistoryPayroll.aspx.cs" Inherits="PHVManagement.HistoryPayroll" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

     <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">        
                       <div class="table-responsive">
                         <div class="container">
                            <div class="row">
                              <div class="col-lg-12">                                
                                     <asp:GridView ID="GridViewPayroll" runat="server"  AutoGenerateColumns="False" DataSourceID="SqlDataSource2" CssClass="table.m table-hover table-bordered">
                                            <Columns>
                                                <asp:BoundField DataField="Init Date" HeaderText="Init Date" ReadOnly="True" SortExpression="Init Date" />
                                                <asp:BoundField DataField="Final Date" HeaderText="Final Date" ReadOnly="True" SortExpression="Final Date" />
                                                <asp:BoundField DataField="Total" DataFormatString="{0:c}" HeaderText="Total" ReadOnly="True" SortExpression="Total" />
                                                <asp:BoundField DataField="cfile" HeaderText="File" ReadOnly="True" SortExpression="cfile" />
                                                <asp:TemplateField>
                                                    <ItemTemplate>
                                                        <button type="button" id="imgDelete" style="background-color:transparent; border-color:transparent;"  onserverclick="imgDelete_Click"  runat="server"  UseSubmitBehavior="false">                                                     
                                                            <asp:Image ID="imgPic" runat="server" ImageUrl="~/Images/delete.gif" Width="30px" Height="30px"  />
                                                        </button> 
                                                        <button type="button" id="imgLupa" style="background-color:transparent; border-color:transparent;"  onserverclick="imgLupa_Click"  runat="server"  UseSubmitBehavior="false">                                                     
                                                            <asp:Image ID="Image1" runat="server" ImageUrl="~/Images/Lupa.png" Width="30px" Height="30px"  />
                                                        </button>  
                                                        <button type="button" id="imgPrintFile_Click" style="background-color:transparent; border-color:transparent;"  onserverclick="imgPrintFile_Click"  runat="server"  UseSubmitBehavior="false">                                                     
                                                            <asp:Image ID="Image2" runat="server" ImageUrl="~/Images/print.gif" Width="30px" Height="30px"  />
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
                                         <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CheckPayrolls" SelectCommandType="StoredProcedure">
                                             <SelectParameters>
                                                 <asp:SessionParameter Name="id_System" SessionField="id_system" Type="Int32" />
                                             </SelectParameters>
                                         </asp:SqlDataSource>
                                        <asp:HiddenField ID="hdnRow" runat="server" />
                                        <asp:HiddenField ID="hdnDateInit" runat="server" />
                                        <asp:HiddenField ID="hdnDateEnd" runat="server" />                                      
                                </div>
                              </div>
                            </div>                          
                          </div>

                          <div id="modal_View" class="modal fade" data-backdrop="static" data-keyboard="false"  >
                                            <div class="modal-dialog modal-lg">            
                                                <div class="modal-content">
                                                    <div class="mx-2">
                                                        <div class="modal-header">
                                                            <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                        </div>
                                                        <div class="modal-body">  
                                                            <div class="table-responsive">
                                                            <asp:GridView ID="GridViewView" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSourceView" ShowFooter="True"  CssClass="table.m table-hover table-bordered">
                                                                <Columns>
                                                                    <asp:BoundField DataField="Init date" HeaderText="Init date" ReadOnly="True" SortExpression="Init date" />
                                                                    <asp:BoundField DataField="Final date" HeaderText="Final date" ReadOnly="True" SortExpression="Final date" />
                                                                    <asp:BoundField DataField="Store" HeaderText="Store" SortExpression="Store" />
                                                                    <asp:BoundField DataField="Artist" HeaderText="Artist" SortExpression="Artist" />
                                                                    <asp:BoundField DataField="Date" HeaderText="Date" SortExpression="Date" />
                                                                    <asp:BoundField DataField="Painting/Asisting/Bonus" HeaderText="Painting/Asisting/Bonus" SortExpression="Painting/Asisting/Bonus" />
                                                                    <asp:BoundField DataField="Type" HeaderText="Type" SortExpression="Type" />
                                                                    <asp:BoundField DataField="Payment" DataFormatString="{0:c}" HeaderText="Payment" SortExpression="Payment" />
                                                                    <asp:BoundField DataField="Pre-Sketch Payment" DataFormatString="{0:c}" HeaderText="Pre-Sketch Payment" SortExpression="Pre-Sketch Payment" />
                                                                    <asp:BoundField DataField="Pre-Paint Payment" DataFormatString="{0:c}" HeaderText="Pre-Paint Payment" SortExpression="Pre-Paint Payment" />
                                                                    <asp:BoundField DataField="SubTotal" DataFormatString="{0:c}" HeaderText="SubTotal" SortExpression="SubTotal" />
                                                                    <asp:BoundField DataField="Total by Painting/Asisting/Bonus" DataFormatString="{0:c}" HeaderText="Total by Painting/Asisting/Bonus" SortExpression="Total by Painting/Asisting/Bonus" />
                                                                    <asp:BoundField DataField="Total by Store" DataFormatString="{0:c}" HeaderText="Total by Store" SortExpression="Total by Store" />
                                                                    <asp:TemplateField HeaderText="Total by Artist">
                                                                        <FooterTemplate>
                                                                            <asp:Label ID="lblGranTotalArtist" runat="server" ForeColor="#C00000"></asp:Label>
                                                                        </FooterTemplate>
                                                                        <ItemTemplate>
                                                                            <asp:Label ID="lblTotalArtist" runat="server" Text='<%# Eval("[Total by Artist]", "{0:C}") %>'></asp:Label>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:BoundField DataField="Date saved" HeaderText="Date saved" ReadOnly="True" SortExpression="Date saved" />
                                                                </Columns>
                                                                <HeaderStyle CssClass="table-primary" />
                                                                <FooterStyle CssClass="table-primary" />
                                                                <RowStyle CssClass="" />    
                                                                <SelectedRowStyle CssClass="table-active" />
                                                                <PagerStyle CssClass="" />
                                                                <AlternatingRowStyle CssClass="" />
                                                            </asp:GridView>
                                                            </div>
                                                            <asp:SqlDataSource ID="SqlDataSourceView" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_ViewPayrollbyDates" SelectCommandType="StoredProcedure">
                                                                <SelectParameters>
                                                                    <asp:ControlParameter Name="dInitDatePayroll" Type="String" ControlID="hdnDateInit" />
                                                                    <asp:ControlParameter Name="dFinalDatePayroll" Type="String" ControlID="hdnDateEnd" />                                
                                                                    <asp:SessionParameter Name="id_System" SessionField="id_system" Type="Int32" />
                                                                </SelectParameters>
                                                            </asp:SqlDataSource>

                                                        </div>
                                                        <div class="modal-footer">
                                                            <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                                                        </div>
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
         </div>
    </div>


      
</asp:Content>
