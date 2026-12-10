<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManagerTasks.aspx.cs" Inherits="PHVManagement.ManagerTasks" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
      <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">        
            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>     
                        <div class="row">
                            <div class="col-lg-8">
                                <div class="for-group row">
                                    <div class="col-lg-2">
                                        <asp:Label runat="server" Text="Studio" CssClass="text-primary"></asp:Label>
                                    </div>
                                    <div class="col-lg-10">
                                        <asp:DropDownList ID="ddlStudio" runat="server" CssClass="form-control" AppendDataBoundItems="True" DataSourceID="SqlDataSourceStores" DataTextField="cname" DataValueField="id_store"  required="required">
                                            <asp:ListItem Value="">Select</asp:ListItem>
                                        </asp:DropDownList>
                                        <asp:HiddenField runat="server" ID="hdnid_store" />
                                    </div>
                                </div>
                                <div class="for-group row">
                                    <div class="col-lg-2">
                                        <asp:Label runat="server" Text="Date" CssClass="text-primary"></asp:Label>
                                    </div>
                                    <div class="col-lg-9" runat="server" id="divDateText">
                                        <asp:TextBox runat="server" ID="txtDate" CssClass="form-control" type="date" placeholder="__/__/____" pattern="(0[1-9]|1[012])[- /.](0[1-9]|[12][0-9]|3[01])[- /.](19|20)\d\d" title="use format mm/dd/yyyy" required="required"></asp:TextBox>
                                        <asp:TextBox runat="server" ID="hdnDateExtender" Visible="false"></asp:TextBox>
                                        <asp:HiddenField runat="server" ID="hdnDayNumber" />
                                    </div>
                                    <div class="col-lg-1" runat="server" id="divDateButton">
                                        <asp:ImageButton ID="imgDate"  runat="server" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="20px" Height="20px" /> 
                                        <ajaxToolkit:CalendarExtender ID="CalendarExtender1" runat="server" TargetControlID="txtdate" PopupButtonID="imgDate" PopupPosition="BottomRight" Format="MM/dd/yyyy" />  
                                    </div>
                                </div>
                                <br />
                                <div class="for-group row">
                                    <div class="col-lg-12">
                                        <asp:Button runat="server" ID="btnSearch" CssClass="btn btn-primary form-control" Text="Search" OnClick="btnSearch_Click" />
                                    </div>
                                </div>
                            </div>
                            <div class="col-lg-4">
                                <div class="table-responsive">
                                    <div class="container">
                                        <asp:GridView ID="GridViewTaskByStudioDay" runat="server" ShowFooter="true" AutoGenerateColumns="False" DataSourceID="SqlDataSourceTasks"  CssClass="table.sm table-hover table-bordered table-condensed">
                                            <Columns>
                                                <asp:TemplateField HeaderText="Task">                                                
                                                    <ItemTemplate>
                                                        <asp:HiddenField runat="server" ID="hdnID" Value='<%# Bind("id_activity") %>' />                                                    
                                                        <asp:label ID="lblTask" runat="server" Text='<%# Bind("Task") %>' required="required"></asp:label> 
                                                    </ItemTemplate>                                                
                                                </asp:TemplateField>   
                                                <asp:TemplateField HeaderText="Enabled">                                                
                                                    <ItemTemplate>
                                                        <asp:CheckBox runat="server" ID="chkEnabled" />
                                                    </ItemTemplate>  
                                                    <FooterTemplate>
                                                        <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-secondary btn-sm" OnClick="btnSave_Click" />
                                                    </FooterTemplate>
                                                </asp:TemplateField>                                           
                                            </Columns>
                                            <HeaderStyle CssClass="table-primary" />
                                            <FooterStyle CssClass="table-primary" />
                                            <RowStyle CssClass="" />    
                                            <SelectedRowStyle CssClass="table-active" />
                                            <PagerStyle CssClass="" />
                                            <AlternatingRowStyle CssClass="" />
                                        </asp:GridView>
                                        <asp:SqlDataSource ID="SqlDataSourceTasks" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetActivitiesByStudioDay" SelectCommandType="StoredProcedure">
                                            <SelectParameters>
                                                <asp:SessionParameter Name="id_System" SessionField="id_system" Type="Int32" />
                                                <asp:ControlParameter ControlID="ddlStudio" Name="id_store" Type="Int32" PropertyName="SelectedValue" />
                                                <asp:ControlParameter ControlID="hdnDayNumber" Name="id_day" Type="Int32" PropertyName="Value" />
                                            </SelectParameters>
                                        </asp:SqlDataSource>
                                    </div>                          
                                </div>
                            </div>
                        </div>
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="GridViewTaskByStudioDay" />
                    </Triggers>
            </asp:UpdatePanel>
         </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSourceStores" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogStores" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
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
</asp:Content>
