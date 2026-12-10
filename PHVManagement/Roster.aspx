<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Roster.aspx.cs" Inherits="PHVManagement.Roster" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

     <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">
        
            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
                
                         <div class="container">
                            <div class="row">
                              <div class="col-md-12">
                                <div class="table-responsive">
                                    <asp:GridView ID="GridViewRoster" runat="server" CssClass="table.m table-hover table-bordered"  AutoGenerateColumns="False" DataSourceID="SqlDataSourceRoster" >                    
                                        <Columns>
                                            <asp:BoundField DataField="Name" HeaderText="Name" ReadOnly="True" SortExpression="Name" />
                                            <asp:BoundField DataField="Profile" HeaderText="Profile" ReadOnly="True" SortExpression="Profile" />
                                            <asp:BoundField DataField="Birthday" HeaderText="Birthday" ReadOnly="True" SortExpression="Birthday" />
                                            <asp:BoundField DataField="Mail" HeaderText="Mail" ReadOnly="True" SortExpression="Mail" />
                                            <asp:BoundField DataField="Phone" HeaderText="Phone" ReadOnly="True" SortExpression="Phone" />
                                            <asp:BoundField DataField="Home Store" HeaderText="Home Store" ReadOnly="True" SortExpression="Home Store" />
                                        </Columns>
                                        <HeaderStyle CssClass="table-primary" />
                                        <FooterStyle CssClass="table-primary" />
                                        <RowStyle CssClass="" />    
                                        <SelectedRowStyle CssClass="table-active" />
                                        <PagerStyle CssClass="" />
                                        <AlternatingRowStyle CssClass="" />
                                    </asp:GridView>
                                    <asp:SqlDataSource ID="SqlDataSourceRoster" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_Roster" SelectCommandType="StoredProcedure">
                                        <SelectParameters>
                                            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                        </SelectParameters>
                                    </asp:SqlDataSource>            
                                </div>
                              </div>
                            </div>          
                          </div>
                    </ContentTemplate>
            </asp:UpdatePanel>
         </div>
    </div>


     
</asp:Content>
