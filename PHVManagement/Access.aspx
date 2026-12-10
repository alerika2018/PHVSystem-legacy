<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Access.aspx.cs" Inherits="PHVManagement.Access" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
     <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">                                  
            <div class="table-responsive">
            <div class="container">
                <div class="row">
                    <div class="col-lg-12">
                        <div class="row">
                            <div class="col-lg-2"></div>
                            <div class="col-lg-8">
                            <asp:GridView ID="GridViewAccess" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSourceAccess" CssClass="table.sm table-hover table-bordered table-condensed">            
                                <Columns>
                                    <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" ReadOnly="True" />
                                    <asp:BoundField DataField="IP" HeaderText="IP" SortExpression="IP" ReadOnly="True" />                
                                    <asp:BoundField DataField="Explorer" HeaderText="Explorer" ReadOnly="True" SortExpression="Explorer" />
                                    <asp:BoundField DataField="Version" HeaderText="Version" ReadOnly="True" SortExpression="Version" />
                                    <asp:BoundField DataField="SO" HeaderText="SO" ReadOnly="True" SortExpression="SO" />
                                    <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="True" SortExpression="Date" />                
                                </Columns>
                                <HeaderStyle CssClass="table-primary" />
                                <FooterStyle CssClass="table-primary" />
                                <RowStyle CssClass="" />    
                                <SelectedRowStyle CssClass="table-active" />
                                <PagerStyle CssClass="" />
                                <AlternatingRowStyle CssClass="" />  
                            </asp:GridView>     
                            </div>
                            <div class="col-lg-2"></div>
                        </div>
                            <asp:SqlDataSource ID="SqlDataSourceAccess" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_AccessByAllUsers" SelectCommandType="StoredProcedure">
                                <SelectParameters>
                                    <asp:SessionParameter Name="id_System" SessionField="id_system" Type="Int32" />
                                </SelectParameters>
                            </asp:SqlDataSource>    
                        </div>
                    </div>
                </div>                          
            </div>            
         </div>
    </div>
</asp:Content>
