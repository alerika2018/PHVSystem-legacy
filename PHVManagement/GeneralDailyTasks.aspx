<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="GeneralDailyTasks.aspx.cs" Inherits="PHVManagement.GeneralDailyTasks" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">        
            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
                        <div class="row">
                            <div class="col-lg-6">
                                <div class="card border-secondary " >
                                    <div class="card-header" style="height:32px;" >
                                        <asp:Label runat="server" Text="Modify or Add New Tasks" CssClass="text-primary"></asp:Label>
                                    </div>
                                    <div class="card-body">  
                                        <div class="table-responsive">
                                                 <asp:GridView ID="GridViewTasks" runat="server" ShowFooter="true" AutoGenerateColumns="False" DataSourceID="SqlDataSourceTasksAll"  CssClass="table.sm table-hover table-bordered table-condensed"  >
                                                    <Columns>
                                                        <asp:TemplateField HeaderText="Task">                                                
                                                            <ItemTemplate>
                                                                <asp:HiddenField runat="server" ID="hdnID" Value='<%# Bind("id") %>' />
                                                                <asp:HiddenField runat="server" ID="hdnCountRows" Value='<%# Bind("CountRows") %>' />
                                                                <asp:TextBox ID="txtTask" runat="server" Text='<%# Bind("Task") %>'  Width="350px"></asp:TextBox> 
                                                            </ItemTemplate>
                                                            <FooterTemplate>
                                                                <asp:TextBox ID="txtNewTask" runat="server" Text="" placeholder="New Task Name" Width="350px"></asp:TextBox> 
                                                            </FooterTemplate>
                                                        </asp:TemplateField>   
                                                        <asp:TemplateField ItemStyle-HorizontalAlign="Center" HeaderText="Enabled" FooterStyle-HorizontalAlign="Center" >                                                
                                                            <ItemTemplate >
                                                                <asp:CheckBox runat="server" ID="chkEnabled" Checked='<%# Bind("Enabled") %>'  />
                                                            </ItemTemplate>
                                                             <FooterTemplate>
                                                                <asp:CheckBox runat="server" ID="chkNewEnabled" Checked="true" ReadOnly="true"/>
                                                            </FooterTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField FooterStyle-HorizontalAlign="Center" >                                                
                                                            <ItemTemplate>
                                                                <asp:Button runat="server" ID="btnUpdate" CssClass="btn btn-success btn-sm" Text="Update" OnClick="btnUpdate_Click" />
                                                            </ItemTemplate>
                                                            <FooterTemplate >
                                                                <asp:Button runat="server" ID="btnSave" CssClass="btn btn-secondary btn-sm" Text="Save" OnClick="btnSave_Click" />
                                                            </FooterTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField>                                                
                                                            <ItemTemplate>
                                                                <asp:Button runat="server" ID="btnDelete" CssClass="btn btn-danger btn-sm" Text="Delete" OnClick="btnDelete_Click" />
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
                                                <asp:HiddenField runat="server" ID="hdnOption" />
                                                <asp:HiddenField runat="server" ID="hdnRow" />                                    
                                        </div>
                                    </div>
                                 </div>
                            </div>
                            <div class="col-lg-6">
                                <div class="card border-secondary " >
                                    <div class="card-header" style="height:32px;" >
                                        <asp:Label runat="server" Text="Setup Tasks by Studio/Day" CssClass="text-primary"></asp:Label>
                                    </div>
                                    <div class="card-body"> 
                                        <div class="form-group row">
                                            <div class="col-lg-2">
                                                <asp:Label runat="server" CssClass="text-primary" Text="Studio"></asp:Label>
                                            </div>
                                            <div class="col-lg-10">
                                                <asp:DropDownList ID="ddlStudio" runat="server" CssClass="form-control" AppendDataBoundItems="True" DataSourceID="SqlDataSourceStudios" DataTextField="cname" DataValueField="id_store" AutoPostBack="True" OnSelectedIndexChanged="ddlStudio_SelectedIndexChanged">
                                                    <asp:ListItem Value="0">Select</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                        <div class="form-group row">
                                            <div class="col-lg-2">
                                                <asp:Label runat="server" CssClass="text-primary" Text="Day"></asp:Label>
                                            </div>
                                            <div class="col-lg-10">
                                                <asp:DropDownList runat="server" ID="ddlDay" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDay_SelectedIndexChanged">
                                                    <asp:ListItem Value="0" Text="Select" Selected="True"></asp:ListItem>
                                                    <asp:ListItem Value="1" Text="Monday"></asp:ListItem>
                                                    <asp:ListItem Value="2" Text="Tuesday"></asp:ListItem>
                                                    <asp:ListItem Value="3" Text="Wednesday"></asp:ListItem>
                                                    <asp:ListItem Value="4" Text="Thursday"></asp:ListItem>
                                                    <asp:ListItem Value="5" Text="Friday"></asp:ListItem>
                                                    <asp:ListItem Value="6" Text="Saturday"></asp:ListItem>
                                                    <asp:ListItem Value="7" Text="Sunday"></asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                        <div class="form-group row">
                                            <div class="col-lg-12">
                                                <div class="table-responsive">
                                                    <asp:GridView ID="GridViewTaskByStudioDay" runat="server" ShowFooter="true" AutoGenerateColumns="False" DataSourceID="SqlDataSourceTasks"  CssClass="table.sm table-hover table-bordered table-condensed">
                                                        <Columns>
                                                            <asp:TemplateField HeaderText="Task">                                                
                                                                <ItemTemplate>
                                                                    <asp:HiddenField runat="server" ID="hdnID" Value='<%# Bind("id") %>' />                                                    
                                                                    <asp:label ID="lblTask" runat="server" Text='<%# Bind("Task") %>' required="required"></asp:label> 
                                                                </ItemTemplate>                                                
                                                            </asp:TemplateField>   
                                                            <asp:TemplateField ItemStyle-HorizontalAlign="Center" HeaderText="Enabled" FooterStyle-HorizontalAlign="Center" >                                                
                                                                <ItemTemplate>
                                                                    <asp:CheckBox runat="server" ID="chkEnabled" />
                                                                </ItemTemplate>     
                                                                <FooterTemplate>
                                                                    <asp:Button runat="server" ID="btnSaveTasksByDay" CssClass="btn btn-secondary btn-sm" Text="Save" OnClick="btnSaveTasksByDay_Click" />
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
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
						
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="GridViewTaskByStudioDay" />
                        <asp:PostBackTrigger ControlID="GridViewTasks" />
                    </Triggers>
            </asp:UpdatePanel>
         </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSourceTasks" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GeneralActivityListForManager" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:SessionParameter Name="id_System" SessionField="id_system" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>
     <asp:SqlDataSource ID="SqlDataSourceTasksAll" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GeneralActivityCompleteListForManager" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:SessionParameter Name="id_System" SessionField="id_system" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceStudios" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogStores" SelectCommandType="StoredProcedure">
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
