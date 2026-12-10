<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Profiles.aspx.cs" Inherits="PHVManagement.Profiles" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;"></div>
        <div class="card-body">       
            <div class="table-responsive">
            <div class="container">
                <div class="row">
                    <div class="col-md-12">
                        
                            <asp:GridView ID="GridViewProfiles" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSourceProfiles" ShowFooter="True" CssClass="table.sm table-hover table-bordered table-condensed">
                                <Columns>                        
                                    <asp:TemplateField HeaderText="">
                                        <HeaderTemplate>
                                            <asp:Button ID="cmdSaveNew" runat="server" Text="New" CssClass="btn btn-secondary" OnClick="cmdSaveNew_Click" UseSubmitBehavior="false" />
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <asp:Button ID="cmdEdit" runat="server" Text="Edit" CssClass="btn btn-primary" OnClick="cmdEdit_Click" UseSubmitBehavior="false"/>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Profile">                                                                                
                                        <ItemTemplate>
                                            <asp:Label ID="lblidProfile" runat="server" Text='<%# Bind("id_profile") %>' ForeColor="Transparent"></asp:Label>
                                            <asp:Label ID="lblProfile" runat="server" Text='<%# Bind("Profile") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>                                    
                                    <asp:TemplateField HeaderText="Users">
                                        <ItemTemplate>
                                            <asp:Label ID="lblUsers" runat="server" Text='<%# Bind("Users") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Enabled">
                                        <ItemTemplate>
                                            <asp:CheckBox ID="chkEnabled" runat="server" Checked='<%# Bind("Enabled") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField>                                                        
                                        <ItemTemplate>
                                            <asp:Button ID="cmdDelete" runat="server" CssClass="btn btn-danger" Text="Delete" OnClick="cmdDelete_Click" UseSubmitBehavior="false" />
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
                            <asp:HiddenField ID="hdnRow" runat="server" />
                            <asp:SqlDataSource ID="SqlDataSourceProfiles" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_ProfilesCountUsers" SelectCommandType="StoredProcedure">
                                <SelectParameters>
                                    <asp:SessionParameter Name="id_System" SessionField="id_system" Type="Int32" />
                                </SelectParameters>
                            </asp:SqlDataSource>

                            <div id="modal_NewProfile" class="modal fade" data-backdrop="static" data-keyboard="false"  >
                                <div class="modal-dialog modal-lg">            
                                    <div class="modal-content">
                                        <div class="mx-2">
                                            <div class="modal-header">
                                                <h4 class="modal-title text-primary"><asp:label id="lblModalTitle" runat="server"></asp:label></h4>                    
                                                <button type="button" class="close" data-dismiss="modal">&times;</button>
                                            </div>
                                            <asp:UpdatePanel runat="server">
	                                            <ContentTemplate>
                                                    <div class="modal-body">
                                                        <div class="form-group row">
                                                            <div class="col-md-1"></div>
                                                            <div class="col-md-2">                                                                
                                                                <asp:Label ID="Label1" runat="server" Text="Profile" CssClass="text-primary" for="txtProfile"></asp:Label>
                                                                <asp:Label ID="lblEditIdProfile" runat="server" Text="" ></asp:Label>
                                                            </div>
                                                            <div class="col-md-8">
                                                                <asp:TextBox ID="txtProfile" runat="server" CssClass="form-control" required="required" AutoPostBack="true" OnTextChanged="txtProfile_TextChanged"></asp:TextBox>
                                                            </div>
                                                            <div class="col-md-1"></div>
                                                        </div>
                                                        <div class="form-group row">
                                                            <div class="col-md-1"></div>
                                                            <div class="col-md-2">
                                                                <asp:Label ID="Label2" runat="server" Text="Enabled" CssClass="text-primary" for="chkEnabled"></asp:Label>                                                                
                                                            </div>
                                                            <div class="col-md-8">                                                                                                                     
                                                                <asp:CheckBox ID="chkEditEnabled" runat="server" CssClass="form-control" />                                                           
                                                            </div>
                                                            <div class="col-md-1"></div>
                                                        </div>        
                                                        <asp:Panel runat="server" ID="panelUsers">
                                                            <div class="form-group row">
                                                                <div class="col-md-1"></div>
                                                                <div class="col-md-2">
                                                                    <asp:Label ID="lblEditUsersTitle" runat="server" Text="Users" CssClass="text-primary" for="lblEditUsers"></asp:Label>
                                                                </div>
                                                                <div class="col-md-8">         
                                                                    <asp:Label ID="lblEditUsers" runat="server" Text="" CssClass="form-control"></asp:Label>   
                                                                </div>
                                                                <div class="col-md-1"></div>
                                                            </div>
                                                        </asp:Panel>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </div>
                                            <div class="modal-footer">             
                                                <div class="container text-center">
                                                    <div class="row">
                                                        <div class="col-md-12">
                                                            <asp:UpdatePanel runat="server" ID="up2">
	                                                            <ContentTemplate>
                                                                    <h4><strong><asp:Label ID="lblmsgStatic" runat="server" Text="" CssClass="text-danger"></asp:Label></strong></h4>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                    </div>
                                                    <div class="row">
                                                        <div class="col-md-6">                                    
                                                            <asp:Button runat="server" Text="Save" CssClass="btn btn-primary btn-md" id="btnSave" OnClick="btnSave_Click"/>                                                                
                                                        </div>
                                                        <div class="col-md-6">
                                                            <asp:button type="button" ID="btnClose" class="btn btn-secondary" runat="server" Text="Close" OnClick="btnClose_Click" UseSubmitBehavior="false"></asp:button>                                                            
                                                        </div>
                                                    </div>
                                                </div>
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
                </div>                          
            </div>   
        </div>
    </div>

</asp:Content>
