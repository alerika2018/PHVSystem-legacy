<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="StudioCheckList.aspx.cs" Inherits="PHVManagement.StudioCheckList" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">        
            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>                        
                        <div class="form-group row">
                            <div class="col-lg-2">
                                <asp:Label runat="server" Text="Studio" CssClass="text-primary"></asp:Label>
                            </div>
                            <div class="col-lg-10">
                                <asp:DropDownList ID="ddlStudio" runat="server" CssClass="form-control" AppendDataBoundItems="True" DataSourceID="SqlDataSourceStores" DataTextField="cname" DataValueField="id_store"  required="required">
                                    <asp:ListItem Value="">Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="form-group row">
                            <div class="col-lg-2">
                                <asp:Label runat="server" Text="Date and Time" CssClass="text-primary"></asp:Label>
                            </div>
                            <div class="col-lg-5" runat="server" id="divDateText">
                                <asp:TextBox runat="server" ID="txtDate" CssClass="form-control" type="date" placeholder="__/__/____" pattern="(0[1-9]|1[012])[- /.](0[1-9]|[12][0-9]|3[01])[- /.](19|20)\d\d" title="use format mm/dd/yyyy" required="required"></asp:TextBox>
                                <asp:TextBox runat="server" ID="hdnDateExtender" Visible="false"></asp:TextBox>                                
                            </div>
                            <div class="col-lg-1" runat="server" id="divDateButton">
                                <asp:ImageButton ID="imgDate"  runat="server" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="20px" Height="20px" /> 
                                <ajaxToolkit:CalendarExtender ID="CalendarExtender1" runat="server" TargetControlID="txtdate" PopupButtonID="imgDate" PopupPosition="BottomRight" Format="MM/dd/yyyy" />  
                            </div>
                            <div class="col-lg-4">
                                 <asp:DropDownList ID="ddlHour" runat="server" CssClass="form-control" required="required">
                                    <asp:ListItem Selected="True" Value="">Select</asp:ListItem>
                                     <asp:ListItem Value="8:00AM">8:00 AM</asp:ListItem>
                                     <asp:ListItem Value="8:30AM">8:30 AM</asp:ListItem>
                                    <asp:ListItem Value="9:00AM">9:00 AM</asp:ListItem>                                    
                                    <asp:ListItem Value="9:30AM">9:30 AM</asp:ListItem>
                                    <asp:ListItem Value="10:00AM">10:00 AM</asp:ListItem>
                                    <asp:ListItem Value="10:30AM">10:30 AM</asp:ListItem>
                                    <asp:ListItem Value="11:00AM">11:00 AM</asp:ListItem>
                                    <asp:ListItem Value="11:30AM">11:30 AM</asp:ListItem>
                                    <asp:ListItem Value="12:00PM">12:00 PM</asp:ListItem>
                                    <asp:ListItem Value="12:30PM">12:30 PM</asp:ListItem>
                                    <asp:ListItem Value="1:00PM">1:00 PM</asp:ListItem>
                                    <asp:ListItem Value="1:30PM">1:30 PM</asp:ListItem>
                                    <asp:ListItem Value="2:00PM">2:00 PM</asp:ListItem>
                                    <asp:ListItem Value="2:30PM">2:30 PM</asp:ListItem>
                                    <asp:ListItem Value="3:00PM">3:00 PM</asp:ListItem>
                                    <asp:ListItem Value="3:30PM">3:30 PM</asp:ListItem>
                                    <asp:ListItem Value="4:00PM">4:00 PM</asp:ListItem>
                                    <asp:ListItem Value="4:30PM">4:30 PM</asp:ListItem>
                                    <asp:ListItem Value="5:00PM">5:00 PM</asp:ListItem>
                                    <asp:ListItem Value="5:30PM">5:30 PM</asp:ListItem>
                                    <asp:ListItem Value="6:00PM">6:00 PM</asp:ListItem>
                                    <asp:ListItem Value="6:30PM">6:30 PM</asp:ListItem>
                                    <asp:ListItem Value="7:00PM">7:00 PM</asp:ListItem>
                                    <asp:ListItem Value="7:30PM">7:30 PM</asp:ListItem>
                                    <asp:ListItem Value="8:00PM">8:00 PM</asp:ListItem>
                                    <asp:ListItem Value="8:30PM">8:30 PM</asp:ListItem>
                                    <asp:ListItem Value="9:00PM">9:00 PM</asp:ListItem>
                                    <asp:ListItem Value="9:30PM">9:30 PM</asp:ListItem>
                                    <asp:ListItem Value="10:00PM">10:00 PM</asp:ListItem>
                                    <asp:ListItem Value="10:30PM">10:30 PM</asp:ListItem>
                                    <asp:ListItem Value="11:00PM">11:00 PM</asp:ListItem>
                                    <asp:ListItem Value="11:30PM">11:30 PM</asp:ListItem>
                                    <asp:ListItem Value="12:00AM">12:00 AM</asp:ListItem>
                                </asp:DropDownList> 
                            </div>
                        </div>

                        <div class="form-group row">
                            <div class="col-lg-2">
                                <asp:Label runat="server" Text="Last Class Date and Time" CssClass="text-primary"></asp:Label>
                            </div>
                            <div class="col-lg-5" runat="server" id="divLastClassDateText">
                                <asp:TextBox runat="server" ID="txtLastTimeClass" CssClass="form-control" type="date" placeholder="__/__/____" pattern="(0[1-9]|1[012])[- /.](0[1-9]|[12][0-9]|3[01])[- /.](19|20)\d\d" title="use format mm/dd/yyyy" required="required"></asp:TextBox>
                                <asp:TextBox runat="server" ID="hdnLastClassDateExtender" Visible="false"></asp:TextBox>                                
                            </div>
                            <div class="col-lg-1" runat="server" id="divLastClassDateButton">
                                <asp:ImageButton ID="imgLastClassDate"  runat="server" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="20px" Height="20px" /> 
                                <ajaxToolkit:CalendarExtender ID="CalendarExtender2" runat="server" TargetControlID="txtdate" PopupButtonID="imgLastClassDate" PopupPosition="BottomRight" Format="MM/dd/yyyy" />  
                            </div>
                            <div class="col-lg-4">
                                 <asp:DropDownList ID="ddlLastClassHour" runat="server" CssClass="form-control" required="required">
                                    <asp:ListItem Selected="True" Value="">Select</asp:ListItem>
                                     <asp:ListItem Value="8:00AM">8:00 AM</asp:ListItem>
                                     <asp:ListItem Value="8:30AM">8:30 AM</asp:ListItem>
                                    <asp:ListItem Value="9:00AM">9:00 AM</asp:ListItem>                                    
                                    <asp:ListItem Value="9:30AM">9:30 AM</asp:ListItem>
                                    <asp:ListItem Value="10:00AM">10:00 AM</asp:ListItem>
                                    <asp:ListItem Value="10:30AM">10:30 AM</asp:ListItem>
                                    <asp:ListItem Value="11:00AM">11:00 AM</asp:ListItem>
                                    <asp:ListItem Value="11:30AM">11:30 AM</asp:ListItem>
                                    <asp:ListItem Value="12:00PM">12:00 PM</asp:ListItem>
                                    <asp:ListItem Value="12:30PM">12:30 PM</asp:ListItem>
                                    <asp:ListItem Value="1:00PM">1:00 PM</asp:ListItem>
                                    <asp:ListItem Value="1:30PM">1:30 PM</asp:ListItem>
                                    <asp:ListItem Value="2:00PM">2:00 PM</asp:ListItem>
                                    <asp:ListItem Value="2:30PM">2:30 PM</asp:ListItem>
                                    <asp:ListItem Value="3:00PM">3:00 PM</asp:ListItem>
                                    <asp:ListItem Value="3:30PM">3:30 PM</asp:ListItem>
                                    <asp:ListItem Value="4:00PM">4:00 PM</asp:ListItem>
                                    <asp:ListItem Value="4:30PM">4:30 PM</asp:ListItem>
                                    <asp:ListItem Value="5:00PM">5:00 PM</asp:ListItem>
                                    <asp:ListItem Value="5:30PM">5:30 PM</asp:ListItem>
                                    <asp:ListItem Value="6:00PM">6:00 PM</asp:ListItem>
                                    <asp:ListItem Value="6:30PM">6:30 PM</asp:ListItem>
                                    <asp:ListItem Value="7:00PM">7:00 PM</asp:ListItem>
                                    <asp:ListItem Value="7:30PM">7:30 PM</asp:ListItem>
                                    <asp:ListItem Value="8:00PM">8:00 PM</asp:ListItem>
                                    <asp:ListItem Value="8:30PM">8:30 PM</asp:ListItem>
                                    <asp:ListItem Value="9:00PM">9:00 PM</asp:ListItem>
                                    <asp:ListItem Value="9:30PM">9:30 PM</asp:ListItem>
                                    <asp:ListItem Value="10:00PM">10:00 PM</asp:ListItem>
                                    <asp:ListItem Value="10:30PM">10:30 PM</asp:ListItem>
                                    <asp:ListItem Value="11:00PM">11:00 PM</asp:ListItem>
                                    <asp:ListItem Value="11:30PM">11:30 PM</asp:ListItem>
                                    <asp:ListItem Value="12:00AM">12:00 AM</asp:ListItem>
                                </asp:DropDownList> 
                            </div>
                        </div>
                        <div class="form-group row">
                            <div class="col-lg-2">
                                <asp:Label runat="server" Text="Last Class Artist" CssClass="text-primary"></asp:Label>
                            </div>
                            <div class="col-lg-10">
                                <asp:DropDownList ID="ddlArtist" runat="server" CssClass="form-control" AppendDataBoundItems="true" DataSourceID="SqlDataSourceArtist" DataTextField="cnameartist" DataValueField="id_artist"  required="required">
                                    <asp:ListItem Value="">Select</asp:ListItem>
                                </asp:DropDownList>  
                            </div>
                        </div>
                              
                            <div class="row">
                                <div class="col-lg-2">
                                </div>
                                <div class="col-lg-6">
                                    <div class="table-responsive">
                                    <asp:GridView ID="GridViewCheckList" runat="server" AutoGenerateColumns="False" CssClass="table.sm table-hover table-bordered table-condensed" DataSourceID="SqlDataSource_StudioCheckList"  OnRowDataBound="GridViewCheckList_RowDataBound">
                                        <Columns>
                                            <asp:BoundField DataField="cStudioGradedCategory" HeaderText="Category" SortExpression="cStudioGradedCategory" />
                                            <asp:TemplateField HeaderText="Task">                                                
                                                <ItemTemplate>
                                                    <asp:HiddenField runat="server" ID="hdnID" Value='<%# Bind("id_StudioGradedCheckList") %>' />                                                    
                                                    <asp:label ID="lblTask" runat="server" Text='<%# Bind("ctask") %>' ></asp:label> 
                                                </ItemTemplate>                                                
                                            </asp:TemplateField>                                                                         
                                            <asp:TemplateField HeaderText="Notes">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtNotes" runat="server"></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Done?">
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="chkCheck" runat="server" />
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
                                <div class="col-lg-2">
                                </div>
                            </div>
                        <br />
                        <div class="form-group row">
                            <div class="col-lg-12">
                                <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-primary form-control" OnClick="btnSave_Click"/>
                            </div>
                        </div>
                         
                    </ContentTemplate>
                <Triggers>
                    <asp:PostBackTrigger ControlID="GridViewCheckList" />
                    <asp:PostBackTrigger ControlID="btnSave" />
                </Triggers>
            </asp:UpdatePanel>
         </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource_StudioCheckList" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_StudioCheckList" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceStores" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogStores" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSourceArtist" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogArtist" SelectCommandType="StoredProcedure">                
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

    <div id="modal_continue" class="modal fade" data-backdrop="static" data-keyboard="false" >
        <div class="modal-dialog modal-md">            
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title text-primary">Message</h4>
                    <asp:HiddenField ID="hdn_option" runat="server" />
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                </div>
                <div class="modal-body">                      
                    <asp:Label ID="lblContinueMsg" runat="server" Text=""></asp:Label>                                            
                </div>
                <div class="modal-footer">   
                    <asp:Button ID="cmdConfirmContinue" runat="server" Text="Continue" CssClass="btn btn-primary form-control" OnClick="cmdConfirmContinue_Click"  UseSubmitBehavior="false" />                    
                    <button type="button" class="btn btn-secondary form-control" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
