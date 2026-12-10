<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ReviewInventory.aspx.cs" Inherits="PHVManagement.ReviewInventory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
     <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">       
            <div class="table-responsive">
            <div class="container">
                <div class="row">
                    <div class="col-md-12">
            
                            <nav>
                                <div class="nav nav-tabs" id="nav-tab" role="tablist">
                                    <a class="nav-item nav-link active" id="nav-search-tab" data-toggle="tab" href="#nav-searches" role="tab" aria-controls="nav-home" aria-selected="true">Search</a>
                                    <a class="nav-item nav-link" id="nav-surface-tab" data-toggle="tab" href="#nav-surfaces" role="tab" aria-controls="nav-profile" aria-selected="false">Surfaces</a>                                        
                                    <a class="nav-item nav-link" id="nav-paints-tab" data-toggle="tab" href="#nav-paints" role="tab" aria-controls="nav-profile" aria-selected="false">Paint and Mediums</a> 
                                    <a class="nav-item nav-link" id="nav-general-tab" data-toggle="tab" href="#nav-general" role="tab" aria-controls="nav-profile" aria-selected="false">General Supplies</a>  
                                    <a class="nav-item nav-link" id="nav-promotionals-tab" data-toggle="tab" href="#nav-promotionals" role="tab" aria-controls="nav-profile" aria-selected="false">Promotionals and more</a>                                      
                                    <a class="nav-item nav-link" id="nav-candleSupplies-tab" data-toggle="tab" href="#nav-candleSupplies" role="tab" aria-controls="nav-profile" aria-selected="false">Candle Supplies</a>  
                                    <a class="nav-item nav-link" id="nav-candleFragance-tab" data-toggle="tab" href="#nav-candleFragance" role="tab" aria-controls="nav-profile" aria-selected="false">Candle Fragance</a>  
                                </div>
                            </nav>
                            <div class="tab-content" id="nav-tabContent">
                                <div class="tab-pane fade show active border border-secondary" id="nav-searches" role="tabpanel" aria-labelledby="nav-home-tab">
                                    <br /><br />
                                    <div class="mx-2"> 
                                        <div class="row">                                            
                                            <div class="col-lg-1">
                                                <asp:Label Text="Month" runat="server" CssClass="text-primary"></asp:Label>
                                            </div>
                                            <div class="col-lg-4">
                                                <asp:DropDownList ID="ddlMonths" runat="server" CssClass="form-control  ">
                                                    <asp:ListItem Value="0">Select</asp:ListItem>
                                                    <asp:ListItem Value="1">January</asp:ListItem>
                                                    <asp:ListItem Value="2">February</asp:ListItem>
                                                    <asp:ListItem Value="3">March</asp:ListItem>
                                                    <asp:ListItem Value="4">April</asp:ListItem>
                                                    <asp:ListItem Value="5">May</asp:ListItem>
                                                    <asp:ListItem Value="6">June</asp:ListItem>
                                                    <asp:ListItem Value="7">July</asp:ListItem>
                                                    <asp:ListItem Value="8">August</asp:ListItem>
                                                    <asp:ListItem Value="9">September</asp:ListItem>
                                                    <asp:ListItem Value="10">October</asp:ListItem>
                                                    <asp:ListItem Value="11">November</asp:ListItem>
                                                    <asp:ListItem Value="12">December</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                            <div class="col-lg-1">
                                                <asp:Label Text="Year" runat="server" CssClass="text-primary"></asp:Label>
                                            </div>
                                            <div class="col-lg-4">
                                                <asp:DropDownList ID="ddlYear" runat="server" CssClass="form-control" DataSourceID="SqlDataSourceYears" DataTextField="YearNum" DataValueField="YearNum"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSourceYears" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" 
                                                    SelectCommand="Spd_GetYears" SelectCommandType="StoredProcedure">
                                                </asp:SqlDataSource>
                                            </div>
                                            <div class="col-lg-2">
                                                <asp:Button runat="server" Text="Search" CssClass="btn btn-primary form-control" ID="btnSearch" OnClick="btnSearch_Click" />
                                            </div>                                            
                                        </div>
                                        <br />
                                        <div class="row">
                                            <div class="col-2">
                                            </div>
                                            <div class="col-8">
                                                <asp:GridView ID="GridViewInventory" runat="server" CssClass="table.sm table-hover table-bordered table-condensed" AutoGenerateColumns="False" DataSourceID="SqlDataSourceInventories" OnRowCommand="GridViewInventory_RowCommand">
                                                    <Columns>
                                                        <asp:TemplateField>
                                                            <ItemTemplate>
                                                                <asp:LinkButton ID="lnkSelect" runat="server" CommandName="Select" 
                                                                    ForeColor="#0033CC" onclick="lnkSelect_Click">Select</asp:LinkButton>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="True" SortExpression="Date" />
                                                        <asp:BoundField DataField="Studio" HeaderText="Studio" SortExpression="Studio" />
                                                        <asp:BoundField DataField="Created by" HeaderText="Created by" SortExpression="Created by" />
                                                        <asp:TemplateField HeaderText="Editable">
                                                            <ItemTemplate>
                                                                <asp:CheckBox ID="chkEditable" runat="server" Checked="<%# Bind('Editable') %>"  />
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                         <asp:BoundField DataField="Finished" HeaderText="Finished" SortExpression="Finished" />
                                                         <asp:BoundField DataField="Date Finished" HeaderText="Date Finished" SortExpression="Date Finished" />
                                                    </Columns>
                                                    <HeaderStyle CssClass="table-primary" />
                                                    <FooterStyle CssClass="table-primary" />
                                                    <RowStyle CssClass="" />    
                                                    <SelectedRowStyle CssClass="table-active" />
                                                    <PagerStyle CssClass="" />
                                                    <AlternatingRowStyle CssClass="" />
                                                </asp:GridView>
                                                <asp:SqlDataSource ID="SqlDataSourceInventories" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" 
                                                SelectCommand="Spd_BS_SearchInventories" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="ddlMonths" Name="month" PropertyName="SelectedValue" Type="Int32" />
                                                        <asp:ControlParameter ControlID="ddlYear" Name="year" PropertyName="SelectedValue" Type="Int32" />
                                                        <asp:SessionParameter Name="id_System" SessionField="id_system" Type="Int32" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                                <asp:TextBox ID="txtStudio" runat="server" Visible="False"></asp:TextBox>
                                                <asp:TextBox ID="txtDate" runat="server" Visible="False"></asp:TextBox>
                                            </div>
                                            <div class="col-2">
                                            </div>
                                        </div>                                   
                                    </div>
                                </div>
                                <div class="tab-pane fade border border-secondary"  id="nav-surfaces" role="tabpanel" aria-labelledby="nav-profile-tab">
                                    <div class="mx-2 ">    
                                        <br />
                                        <div class="row">
                                            <div class="col-lg-2">
                                            </div>
                                            <div class="col-lg-1">
                                                <strong><asp:Label CssClass="text-primary" ID="lbl1" runat="server" Text="Studio:"></asp:Label></strong>
                                            </div>
                                            <div class="col-lg-1.5">
                                                <asp:Label CssClass="" ID="lblStudioSurfaces" runat="server" Text=""></asp:Label>
                                            </div>
                                            <div class="col-lg-1">
                                                <strong><asp:Label CssClass="text-primary" ID="lbl2" runat="server" Text="Date:"></asp:Label></strong>
                                            </div>
                                            <div class="col-lg-1.5">
                                                <asp:Label CssClass="" ID="lblDateSurfaces" runat="server" Text=""></asp:Label>
                                            </div>
                                            <div class="col-lg-5">
                                            </div>
                                        </div>
                                        <br />
                                        <div class="row">
                                            <div class="col-lg-2">
                                            </div>
                                            <div class="col-lg-8">
                                                <asp:GridView ID="GridViewSurfaces" runat="server" CssClass="table.sm table-hover table-bordered table-condensed" AutoGenerateColumns="False" DataSourceID="SqlDataSourceSurfaces" ShowFooter="True">
                                                    <Columns>                                                        
                                                        <asp:TemplateField>                           
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblStudio" runat="server" Text='<%# Eval("[Studio]") %>' ></asp:Label>
                                                            </ItemTemplate>                           
                                                        </asp:TemplateField>   
                                                        <asp:TemplateField ItemStyle-HorizontalAlign="Left">                           
                                                            <ItemTemplate  >
                                                                <asp:Label ID="lblProduct" runat="server" Text='<%# Eval("[Product]") %>' ></asp:Label>
                                                                <asp:HiddenField ID="hdnID" runat="server" Value='<%# Eval("[id_InventoryItems]") %>' ></asp:HiddenField>
                                                        </ItemTemplate>                           
                                                        </asp:TemplateField>                                                           
                                                        <asp:TemplateField>
                                                            <ItemTemplate>
                                                                <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("cUrlImage") %>' Height="30" Width="30" />
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:BoundField DataField="InStock" HeaderText="InStock" ReadOnly="True" SortExpression="InStock" />
                                                        <asp:BoundField DataField="Singles" HeaderText="Singles" SortExpression="Singles" />
                                                        <asp:BoundField DataField="Need" HeaderText="Need" ReadOnly="True" SortExpression="Need" />
                                                        <asp:BoundField DataField="Need2" HeaderText="How Many" SortExpression="Need2" />
                                                        <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="True" SortExpression="Date" />
                                                        <asp:TemplateField HeaderText="Ordered">
                                                            <ItemTemplate>
                                                               <asp:DropDownList ID="ddlOrdered" runat="server" SelectedValue="<%# Bind('iordered') %>">
                                                                                            <asp:ListItem>0</asp:ListItem>
                                                                                            <asp:ListItem>1</asp:ListItem>
                                                                                            <asp:ListItem>2</asp:ListItem>
                                                                                            <asp:ListItem>3</asp:ListItem>
                                                                                            <asp:ListItem>4</asp:ListItem>
                                                                                            <asp:ListItem>5</asp:ListItem>
                                                                                            <asp:ListItem>6</asp:ListItem>
                                                                                            <asp:ListItem>7</asp:ListItem>   
                                                                                            <asp:ListItem>8</asp:ListItem>
                                                                                            <asp:ListItem>9</asp:ListItem>
                                                                                            <asp:ListItem>10</asp:ListItem>
                                                                                            <asp:ListItem>11</asp:ListItem>
                                                                                            <asp:ListItem>12</asp:ListItem>
                                                                                            <asp:ListItem>13</asp:ListItem>
                                                                                            <asp:ListItem>14</asp:ListItem>
                                                                                            <asp:ListItem>15</asp:ListItem>
                                                                                            <asp:ListItem>16</asp:ListItem>
                                                                                            <asp:ListItem>17</asp:ListItem>   
                                                                                            <asp:ListItem>18</asp:ListItem>
                                                                                            <asp:ListItem>19</asp:ListItem>
                                                                                            <asp:ListItem>20</asp:ListItem>                                                                                                                                        
                                                                                        </asp:DropDownList>
                                                            </ItemTemplate>
                                                        <FooterTemplate>
                                                                <asp:Imagebutton ID="imgSaveCanvas" runat="server" CommandName="Save" 
                                                                    Height="22px" ImageUrl="~/Images/save.png" ToolTip="Save" Width="22px" 
                                                                    onclick="imgSaveCanvas_Click" />
                                                            </FooterTemplate>
                                                        </asp:TemplateField>
                                                        <asp:BoundField DataField="iMinStock" HeaderText="Min in Stock" ReadOnly="True" SortExpression="iMinStock" />                     
                                                    </Columns>               
                                                    <HeaderStyle CssClass="table-primary" />
                                                    <FooterStyle CssClass="table-primary" />
                                                    <RowStyle CssClass="" />    
                                                    <SelectedRowStyle CssClass="table-active" />
                                                    <PagerStyle CssClass="" />
                                                    <AlternatingRowStyle CssClass="" />
                                                </asp:GridView>
                                                <asp:SqlDataSource ID="SqlDataSourceSurfaces" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_GetInventoryByDateStudio_Surfaces" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="txtDate" Name="dDate" PropertyName="Text" Type="String" />
                                                        <asp:ControlParameter ControlID="txtStudio" Name="cStudio" PropertyName="Text" Type="String" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                            </div>
                                            <div class="col-lg-2">
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="tab-pane fade border border-secondary"  id="nav-paints" role="tabpanel" aria-labelledby="nav-profile-tab">
                                    <div class="mx-2">
                                        <br />
                                        <div class="row">
                                            <div class="col-lg-2">
                                            </div>
                                            <div class="col-lg-1">
                                                <strong><asp:Label CssClass="text-primary" ID="lbl3" runat="server" Text="Studio:"></asp:Label></strong>
                                            </div>
                                            <div class="col-lg-1.5">
                                                <asp:Label CssClass="" ID="lblStudioPaint" runat="server" Text=""></asp:Label>
                                            </div>
                                            <div class="col-lg-1">
                                                <strong><asp:Label CssClass="text-primary" ID="lbl4" runat="server" Text="Date:"></asp:Label></strong>
                                            </div>
                                            <div class="col-lg-1.5">
                                                <asp:Label CssClass="" ID="lblDatePaint" runat="server" Text=""></asp:Label>
                                            </div>
                                            <div class="col-lg-5">
                                            </div>
                                        </div>
                                        <br />
                                        <div class="row">
                                            <div class="col-lg-2">
                                            </div>
                                            <div class="col-lg-8">
                                                <asp:GridView ID="GridView1Paint" runat="server" CssClass="table.sm table-hover table-bordered table-condensed" AutoGenerateColumns="False" DataSourceID="SqlDataSourcePaint" >
                                                    <Columns>                    
                                                        <asp:BoundField DataField="Studio" HeaderText="Studio" 
                                                            SortExpression="Studio" />
                                                        <asp:BoundField DataField="Product" HeaderText="Product" 
                                                            SortExpression="Product" >                    
                                                        <ItemStyle HorizontalAlign="Left" />
                                                        </asp:BoundField>
                                                        <asp:TemplateField>
                                                            <ItemTemplate>
                                                                <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("cUrlImage") %>' Height="30" Width="30" />
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:BoundField DataField="InStock" HeaderText="InStock" SortExpression="InStock" />
                                                        <asp:BoundField DataField="Need2" HeaderText="Need" SortExpression="Need2" />
                                                        <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="True" SortExpression="Date" />                     
                                                    </Columns>
                                                    <HeaderStyle CssClass="table-primary" />
                                                    <FooterStyle CssClass="table-primary" />
                                                    <RowStyle CssClass="" />    
                                                    <SelectedRowStyle CssClass="table-active" />
                                                    <PagerStyle CssClass="" />
                                                    <AlternatingRowStyle CssClass="" />
                                                </asp:GridView>
                                                <asp:SqlDataSource ID="SqlDataSourcePaint" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_GetInventoryByDateStudio_Paint" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="txtDate" Name="dDate" PropertyName="Text" 
                                                            Type="String" />
                                                        <asp:ControlParameter ControlID="txtStudio" Name="cStudio" PropertyName="Text" 
                                                            Type="String" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                            </div>
                                            <div class="col-lg-2">
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="tab-pane fade border border-secondary"  id="nav-general" role="tabpanel" aria-labelledby="nav-profile-tab">
                                    <div class="mx-2">
                                        <br />
                                        <div class="row">
                                            <div class="col-lg-2">
                                            </div>
                                            <div class="col-lg-1">
                                                <strong><asp:Label CssClass="text-primary" ID="lbl5" runat="server" Text="Studio:"></asp:Label></strong>
                                            </div>
                                            <div class="col-lg-1.5">
                                                <asp:Label CssClass="text-primary" ID="lblStudioSupplies" runat="server" Text=""></asp:Label>
                                            </div>
                                            <div class="col-lg-1">
                                                <strong><asp:Label CssClass="text-primary" ID="lbl6" runat="server" Text="Date:"></asp:Label></strong>
                                            </div>
                                            <div class="col-lg-1.5">
                                                <asp:Label CssClass="text-primary" ID="lblDateSupplies" runat="server" Text=""></asp:Label>
                                            </div>
                                            <div class="col-lg-5">
                                            </div>
                                        </div>
                                        <br />
                                        <div class="row">
                                            <div class = "col-lg-2">
                                            </div>
                                            <div class="col-lg-8">
                                                <asp:GridView ID="GridViewPaper" runat="server" CssClass="table.sm table-hover table-bordered table-condensed" AutoGenerateColumns="False"  DataSourceID="SqlDataSourcePaper" >
                                                    <Columns>                    
                                                        <asp:BoundField DataField="Studio" HeaderText="Studio" SortExpression="Studio" />
                                                        <asp:BoundField DataField="Product" HeaderText="Product" SortExpression="Product" >                    
                                                            <ItemStyle HorizontalAlign="Left" />
                                                        </asp:BoundField>
                                                        <asp:TemplateField>
                                                            <ItemTemplate>
                                                                <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("cUrlImage") %>' Height="30" Width="30" />
                                                            </ItemTemplate>
                                                        </asp:TemplateField>                  
                                                        <asp:BoundField DataField="InStock" HeaderText="InStock" SortExpression="InStock" />                    
                                                        <asp:BoundField DataField="Need2" HeaderText="Need" SortExpression="Need2" />
                                                        <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="True" SortExpression="Date" />
                                                    </Columns>
                                                    <HeaderStyle CssClass="table-primary" />
                                                    <FooterStyle CssClass="table-primary" />
                                                    <RowStyle CssClass="" />    
                                                    <SelectedRowStyle CssClass="table-active" />
                                                    <PagerStyle CssClass="" />
                                                    <AlternatingRowStyle CssClass="" />
                                                </asp:GridView>
                                                <br />
                                                <asp:GridView ID="GridViewSupplies" runat="server" CssClass="table.sm table-hover table-bordered table-condensed" AutoGenerateColumns="False"  DataSourceID="SqlDataSourceSupplies" >
                                                    <Columns>
                                                        <asp:BoundField DataField="Studio" HeaderText="Studio" SortExpression="Studio" />
                                                        <asp:BoundField DataField="Product" HeaderText="Product" SortExpression="Product" >
                                                            <ItemStyle HorizontalAlign="Left" />
                                                        </asp:BoundField>
                                                        <asp:BoundField DataField="Category" HeaderText="Category" SortExpression="Category" />
                                                        <asp:BoundField DataField="Supplier" HeaderText="Supplier" SortExpression="Supplier" />
                                                        <asp:TemplateField>
                                                            <ItemTemplate>
                                                                <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("cUrlImage") %>' Height="30" Width="30" />
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:BoundField DataField="Need" HeaderText="Need" ReadOnly="True" SortExpression="Need" />
                                                        <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="True" SortExpression="Date" />                    
                                                    </Columns>
                                                    <HeaderStyle CssClass="table-primary" />
                                                    <FooterStyle CssClass="table-primary" />
                                                    <RowStyle CssClass="" />    
                                                    <SelectedRowStyle CssClass="table-active" />
                                                    <PagerStyle CssClass="" />
                                                    <AlternatingRowStyle CssClass="" />
                                                </asp:GridView>
                                                <asp:SqlDataSource ID="SqlDataSourceSupplies" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_GetInventoryByDateStudio_Supplies" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="txtDate" Name="dDate" PropertyName="Text" 
                                                            Type="String" />
                                                        <asp:ControlParameter ControlID="txtStudio" Name="cStudio" PropertyName="Text" 
                                                            Type="String" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                                <asp:SqlDataSource ID="SqlDataSourcePaper" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_GetInventoryByDateStudio_SuppliesPaper" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="txtDate" Name="dDate" PropertyName="Text" 
                                                            Type="String" />
                                                        <asp:ControlParameter ControlID="txtStudio" Name="cStudio" PropertyName="Text" 
                                                            Type="String" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                            </div>
                                            <div class="col-lg-2">
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="tab-pane fade border border-secondary"  id="nav-promotionals" role="tabpanel" aria-labelledby="nav-profile-tab">
                                    <div class="mx-2">
                                        <br />
                                        <div class="row">
                                            <div class="col-lg-2">
                                            </div>
                                            <div class="col-lg-1">
                                                <strong><asp:Label CssClass="text-primary" ID="lbl7" runat="server" Text="Studio:"></asp:Label></strong>
                                            </div>
                                            <div class="col-lg-1.5">
                                                <asp:Label CssClass="text-primary" ID="lblStudioPromo" runat="server" Text=""></asp:Label>
                                            </div>
                                            <div class="col-lg-1">
                                                <strong><asp:Label CssClass="text-primary" ID="lbl8" runat="server" Text="Date:"></asp:Label></strong>
                                            </div>
                                            <div class="col-lg-1.5">
                                                <asp:Label CssClass="text-primary" ID="lblDatePromo" runat="server" Text=""></asp:Label>
                                            </div>
                                            <div class="col-lg-5">
                                            </div>
                                        </div>
                                        <br />
                                        <div class="row">
                                            <div class="col-lg-2">
                                            </div>
                                            <div class="col-lg-8">
                                                <asp:GridView ID="GridViewPromo" runat="server" CssClass="table.sm table-hover table-bordered table-condensed" AutoGenerateColumns="False"  DataSourceID="SqlDataSourcePromo" >
                                                    <Columns>
                                                        <asp:BoundField DataField="Studio" HeaderText="Studio" SortExpression="Studio" />
                                                        <asp:BoundField DataField="Product" HeaderText="Product" SortExpression="Product" >
                                                            <ItemStyle HorizontalAlign="Left" />
                                                        </asp:BoundField>
                                                        <asp:BoundField DataField="Category" HeaderText="Category" SortExpression="Category" />
                                                        <asp:BoundField DataField="Supplier" HeaderText="Supplier" SortExpression="Supplier" />
                                                        <asp:TemplateField>
                                                            <ItemTemplate>
                                                                <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("cUrlImage") %>' Height="30" Width="30" />
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:BoundField DataField="Need" HeaderText="Need" ReadOnly="True" SortExpression="Need" />                    
                                                        <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="True" SortExpression="Date" />                    
                                                    </Columns>
                                                    <HeaderStyle CssClass="table-primary" />
                                                    <FooterStyle CssClass="table-primary" />
                                                    <RowStyle CssClass="" />    
                                                    <SelectedRowStyle CssClass="table-active" />
                                                    <PagerStyle CssClass="" />
                                                    <AlternatingRowStyle CssClass="" />
                                                </asp:GridView>
                                                 <asp:GridView ID="GridViewBrushes" runat="server" CssClass="table.sm table-hover table-bordered table-condensed" AutoGenerateColumns="False" DataSourceID="SqlDataSourceBrushes" >
                                                    <Columns>
                                                            <asp:BoundField DataField="Studio" HeaderText="Studio" SortExpression="Studio" />
                                                            <asp:BoundField DataField="Product" HeaderText="Product" SortExpression="Product" >
                                                                <ItemStyle HorizontalAlign="Left" />
                                                            </asp:BoundField>                                               
                                                            <asp:TemplateField>
                                                                <ItemTemplate>
                                                                    <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("cUrlImage") %>' Height="30" Width="30" />
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:BoundField DataField="Need" HeaderText="Need" ReadOnly="True" SortExpression="Need" />    
                                                            <asp:BoundField DataField="Need2" HeaderText="How Many" SortExpression="Need2" />                
                                                            <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="True" SortExpression="Date" />                    
                                                     </Columns>
                                                        <HeaderStyle CssClass="table-primary" />
                                                        <FooterStyle CssClass="table-primary" />
                                                        <RowStyle CssClass="" />    
                                                        <SelectedRowStyle CssClass="table-active" />
                                                        <PagerStyle CssClass="" />
                                                        <AlternatingRowStyle CssClass="" />
                                                </asp:GridView>
                                                <asp:SqlDataSource ID="SqlDataSourceBrushes" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_GetInventoryByDateStudio_Brushes" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="txtDate" Name="dDate" PropertyName="Text" 
                                                            Type="String" />
                                                        <asp:ControlParameter ControlID="txtStudio" Name="cStudio" PropertyName="Text" 
                                                            Type="String" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                                <asp:SqlDataSource ID="SqlDataSourcePromo" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_GetInventoryByDateStudio_PromoAndMore" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="txtDate" Name="dDate" PropertyName="Text" 
                                                            Type="String" />
                                                        <asp:ControlParameter ControlID="txtStudio" Name="cStudio" PropertyName="Text" 
                                                            Type="String" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                            </div>
                                            <div class="col-lg-2">
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="tab-pane fade border border-secondary"  id="nav-candleSupplies" role="tabpanel" aria-labelledby="nav-profile-tab">
                                    <div class="mx-2">
                                        <br />
                                        <div class="row">
                                            <div class="col-lg-2">
                                            </div>
                                            <div class="col-lg-1">
                                                <strong><asp:Label CssClass="text-primary" ID="lbl9" runat="server" Text="Studio:"></asp:Label></strong>
                                            </div>
                                            <div class="col-lg-1.5">
                                                <asp:Label CssClass="text-primary" ID="lblStudioCandleSupplies" runat="server" Text=""></asp:Label>
                                            </div>
                                            <div class="col-lg-1">
                                                <strong><asp:Label CssClass="text-primary" ID="lbl10" runat="server" Text="Date:"></asp:Label></strong>
                                            </div>
                                            <div class="col-lg-1.5">
                                                <asp:Label CssClass="text-primary" ID="lblDateCandleSupplies" runat="server" Text=""></asp:Label>
                                            </div>
                                            <div class="col-lg-5">
                                            </div>
                                        </div>
                                        <br />
                                        <div class="row">
                                            <div class="col-lg-2">
                                            </div>
                                            <div class="col-lg-8">
                                                <asp:GridView ID="GridViewCandleSupplies" runat="server" CssClass="table.sm table-hover table-bordered table-condensed" AutoGenerateColumns="False"  DataSourceID="SqlDataSourceCandleSupplies" >
                                                    <Columns>
                                                        <asp:BoundField DataField="Studio" HeaderText="Studio" SortExpression="Studio" />
                                                        <asp:BoundField DataField="Product" HeaderText="Product" SortExpression="Product" >
                                                            <ItemStyle HorizontalAlign="Left" />
                                                        </asp:BoundField>
                                                        <asp:BoundField DataField="Category" HeaderText="Category" SortExpression="Category" />
                                                        <asp:BoundField DataField="Supplier" HeaderText="Supplier" SortExpression="Supplier" />
                                                        <asp:TemplateField>
                                                            <ItemTemplate>
                                                                <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("cUrlImage") %>' Height="30" Width="30" />
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:BoundField DataField="Need" HeaderText="Need" ReadOnly="True" SortExpression="Need" />                    
                                                        <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="True" SortExpression="Date" />                    
                                                    </Columns>
                                                    <HeaderStyle CssClass="table-primary" />
                                                    <FooterStyle CssClass="table-primary" />
                                                    <RowStyle CssClass="" />    
                                                    <SelectedRowStyle CssClass="table-active" />
                                                    <PagerStyle CssClass="" />
                                                    <AlternatingRowStyle CssClass="" />
                                                </asp:GridView>
                                                <asp:SqlDataSource ID="SqlDataSourceCandleSupplies" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_GetInventoryByDateStudio_CandleSupplies" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="txtDate" Name="dDate" PropertyName="Text" 
                                                            Type="String" />
                                                        <asp:ControlParameter ControlID="txtStudio" Name="cStudio" PropertyName="Text" 
                                                            Type="String" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                            </div>
                                            <div class="col-lg-2">
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="tab-pane fade border border-secondary"  id="nav-candleFragance" role="tabpanel" aria-labelledby="nav-profile-tab">
                                    <div class="mx-2">
                                        <br />
                                        <div class="row">
                                            <div class="col-lg-2">
                                            </div>
                                            <div class="col-lg-1">
                                                <strong><asp:Label CssClass="text-primary" ID="lbl11" runat="server" Text="Studio:"></asp:Label></strong>
                                            </div>
                                            <div class="col-lg-1.5">
                                                <asp:Label CssClass="text-primary" ID="lblStudioCandleFragance" runat="server" Text=""></asp:Label>
                                            </div>
                                            <div class="col-lg-1">
                                                <strong><asp:Label CssClass="text-primary" ID="lbl12" runat="server" Text="Date:"></asp:Label></strong>
                                            </div>
                                            <div class="col-lg-1.5">
                                                <asp:Label CssClass="text-primary" ID="lblDateCandleFragance" runat="server" Text=""></asp:Label>
                                            </div>
                                            <div class="col-lg-5">
                                            </div>
                                        </div>
                                        <br />
                                        <div class="row">
                                            <div class="col-lg-2">
                                            </div>
                                            <div class="col-lg-8">
                                                <asp:GridView ID="GridViewCandleFragance" runat="server" CssClass="table.sm table-hover table-bordered table-condensed" AutoGenerateColumns="False"  DataSourceID="SqlDataSourceCandleFragance" >
                                                    <Columns>
                                                        <asp:BoundField DataField="Studio" HeaderText="Studio" SortExpression="Studio" />
                                                        <asp:BoundField DataField="Product" HeaderText="Product" SortExpression="Product" >
                                                            <ItemStyle HorizontalAlign="Left" />
                                                        </asp:BoundField>
                                                        <asp:BoundField DataField="Category" HeaderText="Category" SortExpression="Category" />
                                                        <asp:BoundField DataField="Supplier" HeaderText="Supplier" SortExpression="Supplier" />
                                                        <asp:TemplateField>
                                                            <ItemTemplate>
                                                                <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("cUrlImage") %>' Height="30" Width="30" />
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:BoundField DataField="Need" HeaderText="Need" ReadOnly="True" SortExpression="Need" />                    
                                                        <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="True" SortExpression="Date" />                    
                                                    </Columns>
                                                    <HeaderStyle CssClass="table-primary" />
                                                    <FooterStyle CssClass="table-primary" />
                                                    <RowStyle CssClass="" />    
                                                    <SelectedRowStyle CssClass="table-active" />
                                                    <PagerStyle CssClass="" />
                                                    <AlternatingRowStyle CssClass="" />
                                                </asp:GridView>
                                                <asp:SqlDataSource ID="SqlDataSourceCandleFragance" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_GetInventoryByDateStudio_CandleFragance" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="txtDate" Name="dDate" PropertyName="Text" 
                                                            Type="String" />
                                                        <asp:ControlParameter ControlID="txtStudio" Name="cStudio" PropertyName="Text" 
                                                            Type="String" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                            </div>
                                            <div class="col-lg-2">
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
    <asp:HiddenField runat="server" ID="hdnRow" />
</asp:Content>

