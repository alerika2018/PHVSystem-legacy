<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CustomerMailsSent.aspx.cs" Inherits="PHVManagement.CustomerMailsSent" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
   <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">        
            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>                
						<div class="table-responsive">
                         <div class="container">
                            <div class="row">
                              <div class="col-lg-12">
                                  <div class="form-row">
                                      <div class="col-lg-1">
                                          <asp:Label ID="Label3" runat="server" Text="Keyword" CssClass="text-primary" for="txtKeyword"></asp:Label>
                                      </div>
                                      <div class="col-lg-9">
                                          <asp:TextBox ID="txtKeyword" runat="server" CssClass="form-control"></asp:TextBox>
                                      </div>
                                      <div class="col-lg-2">
                                          <asp:Button ID="cmdSearch" runat="server" Text="Search" CssClass="btn btn-primary" OnClick="cmdSearch_Click" />
                                      </div>
                                  </div>
                                    <br />
                                  <asp:GridView ID="GridView1" runat="server"  AutoGenerateColumns="False" GridLines="Vertical" DataSourceID="SqlDataSource1" CssClass="table.sm table-hover table-bordered table-condensed" AllowPaging="True" PageSize="30" PagerSettings-Position="TopAndBottom">                    
                                        <Columns>
                                            <asp:BoundField DataField="Type" HeaderText="Type" SortExpression="Type" />
                                            <asp:BoundField DataField="To" HeaderText="To" SortExpression="To" />
                                            <asp:BoundField DataField="CC" HeaderText="CC" SortExpression="CC" />
                                            <asp:BoundField DataField="BCC" HeaderText="BCC" SortExpression="BCC" />
                                            <asp:BoundField DataField="From" HeaderText="From" SortExpression="From" />
                                            <asp:BoundField DataField="Subject" HeaderText="Subject" SortExpression="Subject" />                        
                                            <asp:BoundField DataField="Sent by" HeaderText="Sent by" SortExpression="Sent by" />
                                            <asp:BoundField DataField="Sent date" HeaderText="Sent date" SortExpression="Sent date" />
                                            <asp:BoundField DataField="Success" HeaderText="Success" ReadOnly="True" SortExpression="Success" />
                                        </Columns>
                                         <HeaderStyle CssClass="table-primary" />
                                        <FooterStyle CssClass="table-primary" />
                                        <RowStyle CssClass="" />    
                                        <SelectedRowStyle CssClass="table-active" />
                                        <PagerStyle CssClass="" />
                                        <AlternatingRowStyle CssClass="" />
                                </asp:GridView>
                                 <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CustomerMailsSent" SelectCommandType="StoredProcedure">
                                     <SelectParameters>
                                         <asp:ControlParameter ControlID="hdnSearch" Name="and" PropertyName="Value" Type="String" />
                                         <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                     </SelectParameters>
                                 </asp:SqlDataSource>
                                  <asp:HiddenField runat="server" ID="hdnSearch" Value="." />
                                </div>
                              </div>
                            </div>                          
                         </div>
                    </ContentTemplate>
            </asp:UpdatePanel>
         </div>
    </div>
</asp:Content>
