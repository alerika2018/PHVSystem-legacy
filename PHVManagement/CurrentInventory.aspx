<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CurrentInventory.aspx.cs" Inherits="PHVManagement.CurrentInventory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
  
        <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">        
                         
						<div class="table-responsive">
                         <div class="container">
                            <div class="row">
                                <div class="col-lg-12">
                                    <h3><asp:Label runat="server" ID="lblDate" CssClass="text-primary"></asp:Label></h3>
                                </div>
                            </div>
                            <nav>
                                <div class="nav nav-tabs" id="nav-tab" role="tablist">
                                    <a class="nav-item nav-link active" id="nav-home-tab" data-toggle="tab" href="#nav-home" role="tab" aria-controls="nav-home" aria-selected="true">Monday inventory</a>
                                    <a class="nav-item nav-link" id="nav-projection-tab" data-toggle="tab" href="#nav-projection" role="tab" aria-controls="nav-projection" aria-selected="false">Projection</a>                                                                        
                                </div>
                            </nav>
                            <div class="tab-content" id="nav-tabContent">
                                <div class="tab-pane fade show active border border-secondary" id="nav-home" role="tabpanel" aria-labelledby="nav-home-tab">
                                    
                                    <div class="mx-2">   
                                        <br />
                                        <div class="row">
                                            <div class="col-lg-12">
                                                <%--table.m table-hover table-bordered--%> 
                                                <table  class="table-primary"  >
                                                    <tr>
                                                        <td style="font-weight: bold; width: 300px; border: 1px solid black">
                                                            Product
                                                        </td>
                                                        <td style="font-weight: bold; width: 70px; border: 1px solid black">
                                                            Cypress
                                                        </td>
                                                        <td style="font-weight: bold; width: 35px; border: 1px solid black">
                                                            Ord
                                                        </td>
                                                         <td style="font-weight: bold; width: 70px; border: 1px solid black">
                                                            Heights
                                                        </td>
                                                        <td style="font-weight: bold; width: 35px; border: 1px solid black">
                                                            Ord
                                                        </td>
                                                        <td style="font-weight: bold; width: 70px; border: 1px solid black">
                                                            Katy
                                                        </td> 
                                                        <td style="font-weight: bold; width: 35px; border: 1px solid black">
                                                            Ord
                                                        </td>
                                                        <td style="font-weight: bold; width: 70px; border: 1px solid black">
                                                            Memorial
                                                        </td>
                                                        <td style="font-weight: bold; width: 35px; border: 1px solid black">
                                                            Ord
                                                        </td> 
                                                        <td style="font-weight: bold; width: 70px; border: 1px solid black">
                                                            Midtown
                                                        </td>
                                                        <td style="font-weight: bold; width: 35px; border: 1px solid black">
                                                            Ord
                                                        </td>
                                                        <td style="font-weight: bold; width: 70px; border: 1px solid black">
                                                            Sugarland
                                                        </td>
                                                        <td style="font-weight: bold; width: 35px; border: 1px solid black">
                                                            Ord
                                                        </td>
                                                        <td style="font-weight: bold; width: 90px; border: 1px solid black">
                                                            Westheimer
                                                        </td>
                                                        <td style="font-weight: bold; width: 35px; border: 1px solid black">
                                                           Ord
                                                        </td>
                                                    </tr>
                                                </table>
                                                <div style="overflow-y: scroll; overflow-x: scroll; height: 500px; width: 1085px;">
                                                <asp:GridView ID="GridViewInventory1" ShowHeader="false"  runat="server" AutoGenerateColumns="False" CssClass="table.m table-hover table-bordered"  DataSourceID="SqlDataSourceInventory1"  >
                                                    <Columns>                                                                                                         
                                                        <asp:BoundField DataField="Product" HeaderText="Product" SortExpression="Product" ItemStyle-Width="300px"/>
                                                        <asp:BoundField DataField="Cypress" HeaderText="Cypress" SortExpression="Cypress" ItemStyle-Width="70px" />
                                                        <asp:BoundField DataField="Cypress_Ordered" HeaderText="Ord" SortExpression="Cypress_Ordered" ItemStyle-Width="35px"/>
                                                        <asp:BoundField DataField="Heights" HeaderText="Heights" SortExpression="Heights" ItemStyle-Width="70px"/>
                                                        <asp:BoundField DataField="Heights_Ordered" HeaderText="Ord" SortExpression="Heights_Ordered" ItemStyle-Width="35px"/>
                                                        <asp:BoundField DataField="Katy" HeaderText="Katy" SortExpression="Katy" ItemStyle-Width="70px"/>
                                                        <asp:BoundField DataField="Katy_Ordered" HeaderText="Ord" SortExpression="Katy_Ordered" ItemStyle-Width="35px"/>
                                                        <asp:BoundField DataField="Memorial" HeaderText="Memorial" SortExpression="Memorial" ItemStyle-Width="70px"/>
                                                        <asp:BoundField DataField="Memorial_Ordered" HeaderText="Ord" SortExpression="Memorial_Ordered" ItemStyle-Width="35px"/>
                                                        <asp:BoundField DataField="Midtown" HeaderText="Midtown" SortExpression="Midtown" ItemStyle-Width="70px"/>
                                                        <asp:BoundField DataField="Midtown_Ordered" HeaderText="Ord" SortExpression="Midtown_Ordered" ItemStyle-Width="35px"/>
                                                        <asp:BoundField DataField="Sugarland" HeaderText="Sugarland" SortExpression="Sugarland" ItemStyle-Width="75px"/>
                                                        <asp:BoundField DataField="Sugarland_Ordered" HeaderText="Ord" SortExpression="Sugarland_Ordered" ItemStyle-Width="35px"/>
                                                        <asp:BoundField DataField="Westheimer" HeaderText="Westheimer" SortExpression="Westheimer" ItemStyle-Width="90px"/>
                                                        <asp:BoundField DataField="Westheimer_Ordered" HeaderText="Ord" SortExpression="Westheimer_Ordered" ItemStyle-Width="35px"/>
                                                    </Columns>
                                                    <HeaderStyle CssClass="table-primary" />
                                                    <FooterStyle CssClass="table-primary" />
                                                    <RowStyle CssClass="" />    
                                                    <SelectedRowStyle CssClass="table-active" />
                                                    <PagerStyle CssClass="" />
                                                    <AlternatingRowStyle CssClass="" />
                                                </asp:GridView>
                                                </div>
                                                <br />
                                                <table  class="table-primary" style="width: 1085px">
                                                    <tr>
                                                        <td style="font-weight: bold; width: 290px; border: 1px solid black">
                                                            Product
                                                        </td>
                                                        <td style="font-weight: bold; width: 70px; border: 1px solid black">
                                                            Cypress
                                                        </td>
                                                        <td style="font-weight: bold; width: 35px; border: 1px solid black">
                                                            Need
                                                        </td>
                                                         <td style="font-weight: bold; width: 70px; border: 1px solid black">
                                                            Heights
                                                        </td>
                                                        <td style="font-weight: bold; width: 35px; border: 1px solid black">
                                                            Need
                                                        </td>
                                                        <td style="font-weight: bold; width: 70px; border: 1px solid black">
                                                            Katy
                                                        </td> 
                                                        <td style="font-weight: bold; width: 35px; border: 1px solid black">
                                                            Need
                                                        </td>
                                                        <td style="font-weight: bold; width: 70px; border: 1px solid black">
                                                            Memorial
                                                        </td>
                                                        <td style="font-weight: bold; width: 35px; border: 1px solid black">
                                                            Need
                                                        </td> 
                                                        <td style="font-weight: bold; width: 70px; border: 1px solid black">
                                                            Midtown
                                                        </td>
                                                        <td style="font-weight: bold; width: 35px; border: 1px solid black">
                                                            Need
                                                        </td>
                                                        <td style="font-weight: bold; width: 75px; border: 1px solid black">
                                                            Sugarland
                                                        </td>
                                                        <td style="font-weight: bold; width: 35px; border: 1px solid black">
                                                            Need
                                                        </td>
                                                        <td style="font-weight: bold; width: 90px; border: 1px solid black">
                                                            Westheimer
                                                        </td>
                                                        <td style="font-weight: bold; width: 35px; border: 1px solid black">
                                                           Need
                                                        </td>
                                                    </tr>
                                                </table>
                                                <div style="overflow-y: scroll; overflow-x: scroll; height: 500px; width: 1085px;">
                                                    <asp:GridView ID="GridViewInventory2" ShowHeader="false" runat="server" AutoGenerateColumns="False" CssClass="table.m table-hover table-bordered "  DataSourceID="SqlDataSourceInventory2"  >
                                                        <Columns>                                                                                                         
                                                            <asp:BoundField DataField="Product" HeaderText="Product" SortExpression="Product" ItemStyle-Width="300px"/>
                                                            <asp:BoundField DataField="Cypress" HeaderText="Cypress" SortExpression="Cypress" ItemStyle-Width="70px"/>
                                                            <asp:BoundField DataField="Cypress_Needed" HeaderText="Need" SortExpression="Cypress_Needed" ItemStyle-Width="35px"/>
                                                            <asp:BoundField DataField="Heights" HeaderText="Heights" SortExpression="Heights" ItemStyle-Width="70px" />
                                                            <asp:BoundField DataField="Heights_Needed" HeaderText="Need" SortExpression="Heights_Needed" ItemStyle-Width="35px"/>
                                                            <asp:BoundField DataField="Katy" HeaderText="Katy" SortExpression="Katy" ItemStyle-Width="70px"/>
                                                            <asp:BoundField DataField="Katy_Needed" HeaderText="Need" SortExpression="Katy_Needed" ItemStyle-Width="35px"/>
                                                            <asp:BoundField DataField="Memorial" HeaderText="Memorial" SortExpression="Memorial" ItemStyle-Width="70px"/>
                                                            <asp:BoundField DataField="Memorial_Needed" HeaderText="Need" SortExpression="Memorial_Needed" ItemStyle-Width="35px"/>
                                                            <asp:BoundField DataField="Midtown" HeaderText="Midtown" SortExpression="Midtown" ItemStyle-Width="70px"/>
                                                            <asp:BoundField DataField="Midtown_Needed" HeaderText="Need" SortExpression="Midtown_Needed" ItemStyle-Width="35px"/>
                                                            <asp:BoundField DataField="Sugarland" HeaderText="Sugarland" SortExpression="Sugarland" ItemStyle-Width="75px"/>
                                                            <asp:BoundField DataField="Sugarland_Needed" HeaderText="Need" SortExpression="Sugarland_Needed" ItemStyle-Width="35px"/>
                                                            <asp:BoundField DataField="Westheimer" HeaderText="Westheimer" SortExpression="Westheimer" ItemStyle-Width="90px"/>
                                                            <asp:BoundField DataField="Westheimer_Needed" HeaderText="Need" SortExpression="Westheimer_Needed" ItemStyle-Width="35px" />
                                                        </Columns>
                                                        <HeaderStyle CssClass="table-primary" />
                                                        <FooterStyle CssClass="table-primary" />
                                                        <RowStyle CssClass="" />    
                                                        <SelectedRowStyle CssClass="table-active" />
                                                        <PagerStyle CssClass="" />
                                                        <AlternatingRowStyle CssClass="" />
                                                    </asp:GridView>
                                                </div>
                                                 <br /> <br />
                                            </div>
                                        </div>
                                     </div>    
                                </div>
                                <div class="tab-pane fade border border-secondary"  id="nav-projection" role="tabpanel" aria-labelledby="nav-projection-tab">
                                    <div class="mx-2 ">    
                                        <br />
                                        <asp:GridView ID="GridViewProjection" runat="server" AutoGenerateColumns="False" CssClass="table.m table-hover table-bordered "  DataSourceID="SqlDataSourceInventoryProjection"  Height="400px">
                                            <Columns>                                                                                                         
                                                <asp:BoundField DataField="Surface" HeaderText="Product" SortExpression="Product" />
                                                <asp:BoundField DataField="Cypress" HeaderText="Cypress" SortExpression="Cypress" />
                                                <asp:BoundField DataField="Cypress_Used" HeaderText="Used" SortExpression="Cypress_Used" />
                                                <asp:BoundField DataField="Heights" HeaderText="Heights" SortExpression="Heights" />
                                                <asp:BoundField DataField="Heights_Used" HeaderText="Used" SortExpression="Heights_Used" />
                                                <asp:BoundField DataField="Katy" HeaderText="Katy" SortExpression="Katy" />
                                                <asp:BoundField DataField="Katy_Used" HeaderText="Used" SortExpression="Katy_Used" />
                                                <asp:BoundField DataField="Memorial" HeaderText="Memorial" SortExpression="Memorial" />
                                                <asp:BoundField DataField="Memorial_Used" HeaderText="Used" SortExpression="Memorial_Used" />
                                                <asp:BoundField DataField="Midtown" HeaderText="Midtown" SortExpression="Midtown" />
                                                <asp:BoundField DataField="Midtown_Used" HeaderText="Used" SortExpression="Midtown_Used"/>
                                                <asp:BoundField DataField="Sugarland" HeaderText="Sugarland" SortExpression="Sugarland" />
                                                <asp:BoundField DataField="Sugarland_Used" HeaderText="Used" SortExpression="Sugarland_Used" />
                                                <asp:BoundField DataField="Westheimer" HeaderText="Westheimer" SortExpression="Westheimer" />
                                                <asp:BoundField DataField="Westheimer_Used" HeaderText="Used" SortExpression="Westheimer_Used" />
                                            </Columns>
                                            <HeaderStyle CssClass="table-primary" />
                                            <FooterStyle CssClass="table-primary" />
                                            <RowStyle CssClass="" />    
                                            <SelectedRowStyle CssClass="table-active" />
                                            <PagerStyle CssClass="" />
                                            <AlternatingRowStyle CssClass="" />
                                        </asp:GridView>
                                         <br /> <br />
                                    </div>
                                </div>
                            </div>
                                     
                        <asp:SqlDataSource ID="SqlDataSourceInventoryProjection" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_ActiveInventoryProjection" SelectCommandType="StoredProcedure">                
                            <SelectParameters>
                                <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                            </SelectParameters>
                        </asp:SqlDataSource>
                        <asp:SqlDataSource ID="SqlDataSourceInventory1" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_ActiveInventory1" SelectCommandType="StoredProcedure">                
                            <SelectParameters>
                                <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                            </SelectParameters>
                        </asp:SqlDataSource>
                        <asp:SqlDataSource ID="SqlDataSourceInventory2" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_ActiveInventory2" SelectCommandType="StoredProcedure">                
                            <SelectParameters>
                                <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                            </SelectParameters>
                        </asp:SqlDataSource>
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
</asp:Content>
