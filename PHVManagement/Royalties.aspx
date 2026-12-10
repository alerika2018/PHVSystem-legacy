<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Royalties.aspx.cs" Inherits="PHVManagement.Royalties" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">        
            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>      
                        
                                         <div class="form-group row ">                                                                                                              
                                            <div class="col-lg-1">
                                                <asp:Label ID="Label2" runat="server" Text="Studio" class="text-primary"></asp:Label>
                                            </div>
                                            <div class="col-lg-2">
                                                <asp:DropDownList ID="ddlStudio" runat="server" CssClass="form-control" AppendDataBoundItems="True" DataSourceID="SqlDataSourceStores" DataTextField="cname" DataValueField="id_store"  required="required">
                                                    <asp:ListItem Value="">Select</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                            <div class="col-lg-1">
                                                <asp:Label ID="Label3" runat="server" Text="Initial Date" class="text-primary"></asp:Label>
                                            </div>
                                            <div class="col-lg-1" runat="server" id="divInitDate" >
                                                <asp:TextBox ID="txtInitDate" runat="server"  MaxLength="10" CssClass="form-control" type="date"></asp:TextBox>
                                                <asp:TextBox ID="hdnInitDateExtender" runat="server" Visible="false"></asp:TextBox>
                                            </div>
                                            <div class="col-lg-1" runat="server" id="divInitButtonDate" >
                                                <asp:ImageButton ID="imgInitDate" runat="server" Height="20px" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="20px" />
                                            </div>
                                            <div class="col-lg-1">
                                                <asp:Label ID="Label1" runat="server" Text="End Date" class="text-primary"></asp:Label>
                                            </div>
                                            <div class="col-lg-1" runat="server" id="divEndDate" >
                                                <asp:TextBox ID="txtEndDate" runat="server"  MaxLength="10" CssClass="form-control" type="date"></asp:TextBox>
                                                <asp:TextBox ID="hdnEndDateExtender" runat="server" Visible="false"></asp:TextBox>
                                            </div>
                                            <div class="col-lg-1" runat="server" id="divEndButtonDate" >
                                                <asp:ImageButton ID="imgEndDate" runat="server" Height="20px" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="20px" />
                                            </div>
                                            <div class="col-lg-3">
                                                <asp:Button ID="cmdInitialize" runat="server" Text="Generate" CssClass="btn btn-success btn-sm form-control" OnClick="cmdInitialize_Click"/>                                        
                                            </div>                                        
                                        </div>     
                                        <ajaxtoolkit:CalendarExtender ID="CalendarExtender1" runat="server" Enabled="True" PopupButtonID="imgInitDate" TargetControlID="txtInitDate" Format="MM/dd/yyyy"></ajaxtoolkit:CalendarExtender>
                                        <ajaxtoolkit:CalendarExtender ID="CalendarExtender2" runat="server" Enabled="True" PopupButtonID="imgEndDate" TargetControlID="txtEndDate" Format="MM/dd/yyyy"> </ajaxtoolkit:CalendarExtender>
                                   
                        <div class="form-group row ">  
                            <div class="col-lg-2"></div>
                            <div class="col-lg-2">
                                <asp:Label ID="lblStudio" runat="server" Text="" class="text-primary"></asp:Label>
                                <asp:HiddenField runat="server" ID="hdn_id_store" />
                            </div>  
                            <div class="col-lg-4">
                                <asp:Label ID="lblRoyalties" runat="server" Text="" class="text-primary"></asp:Label>
                                <asp:HiddenField runat="server" ID="hdn_date1" />
                                <asp:HiddenField runat="server" ID="hdn_date2" />
                            </div>
                            <div class="col-lg-4">

                            </div>

                        </div>
						<div class="table-responsive">
                            <div class="container">
                                <asp:GridView ID="GridViewRoyalties" runat="server" AutoGenerateColumns="False" CssClass="table.sm table-hover table-bordered table-condensed" DataSourceID="SqlDataSource_Royalties" ShowFooter="true">
                                    <Columns>
                                        <asp:TemplateField HeaderText="Surface"> 
                                            <ItemTemplate>
                                                <asp:HiddenField runat="server" ID="hdnID" Value='<%# Bind("id_surface") %>' />   
                                                <asp:label ID="lblSurface" runat="server" Text='<%# Bind("Surface") %>' ></asp:label> 
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Seats"> 
                                            <ItemTemplate>
                                                <asp:TextBox runat="server" ID="txtSeats" Text='<%# Bind("Seats") %>' type="number" min="0" ></asp:TextBox>
                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <strong><asp:Label runat="server" ID="lbliTotalSeats" CssClass="text-danger" ></asp:Label></strong>
                                            </FooterTemplate>
                                        </asp:TemplateField>
                                                                                
                                        <asp:TemplateField HeaderText="Used/PrePaint"> 
                                            <ItemTemplate>
                                                <asp:label ID="lbliUsedByArtistPrePaint" runat="server" Text='<%# Bind("iUsedByArtistPrePaint") %>' ></asp:label>                                                 
                                            </ItemTemplate>
                                        </asp:TemplateField> 
                                        
                                        <asp:TemplateField HeaderText="Used By Artist"> 
                                            <ItemTemplate>
                                                <asp:label ID="lbliUsedByArtist" runat="server" Text='<%# Bind("iUsedByArtist") %>' ></asp:label>                                                 
                                            </ItemTemplate>
                                        </asp:TemplateField>  

                                        <asp:TemplateField HeaderText="Total Used"> 
                                            <ItemTemplate>
                                                <asp:label ID="lbliTotalUsed" runat="server" Text='<%# Bind("TotalUsed") %>' ></asp:label>                                                 
                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <strong><asp:Label runat="server" ID="lbliTotalTotalUsed" CssClass="text-danger" ></asp:Label></strong>
                                            </FooterTemplate>
                                        </asp:TemplateField>  
                                                                                
                                        <asp:TemplateField HeaderText="Stock Last Week"> 
                                            <ItemTemplate>
                                                <asp:label ID="lbliStock_LastWeek" runat="server" Text='<%# Bind("iStock_LastWeek") %>' ></asp:label>                                                 
                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <strong><asp:Label runat="server" ID="lblTotaliStock_LastWeek" CssClass="text-danger" ></asp:Label></strong>
                                            </FooterTemplate>
                                        </asp:TemplateField>  

                                        <asp:TemplateField HeaderText="Adjustment Last Week"> 
                                            <ItemTemplate>
                                                <asp:label ID="lbladjustment_lastweek" runat="server" Text='<%# Bind("adjustment_lastweek") %>' ></asp:label>                                                 
                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <strong><asp:Label runat="server" ID="lblTotaladjustment_lastweek" CssClass="text-danger" ></asp:Label></strong>
                                            </FooterTemplate>
                                        </asp:TemplateField>  

                                        <asp:TemplateField HeaderText="Stock Last Week + adjustment last week"> 
                                            <ItemTemplate>
                                                <asp:label ID="lbliStock_LastWeek_plus_adjustment_lastweek" runat="server" Text='<%# Bind("iStock_LastWeek_plus_adjustment_lastweek") %>' ></asp:label>                                                 
                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <strong><asp:Label runat="server" ID="lblTotaliStock_LastWeek_plus_adjustment_lastweek" CssClass="text-danger" ></asp:Label></strong>
                                            </FooterTemplate>
                                        </asp:TemplateField>  
                                        
                                        <asp:TemplateField HeaderText="Ordered Last Week"> 
                                            <ItemTemplate>
                                                <asp:label ID="lbliOrdered_LastWeek" runat="server" Text='<%# Bind("iOrdered_LastWeek") %>' ></asp:label>                                                 
                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <strong><asp:Label runat="server" ID="lblTotaliOrdered_LastWeek" CssClass="text-danger" ></asp:Label></strong>
                                            </FooterTemplate>
                                        </asp:TemplateField>  
                                        <asp:TemplateField HeaderText="Current Stock"> 
                                            <ItemTemplate>
                                                <asp:label ID="lbliStock" runat="server" Text='<%# Bind("iStock") %>' ></asp:label>                                                 
                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <strong><asp:Label runat="server" ID="lblTotaliStock" CssClass="text-danger" ></asp:Label></strong>
                                            </FooterTemplate>
                                        </asp:TemplateField>  
                                        <asp:TemplateField HeaderText="Adjustment"> 
                                            <ItemTemplate>
                                                <asp:TextBox runat="server" ID="txtAdjustment" Text='<%# Bind("Adjustment") %>' type="number" min="0" Text="0" ></asp:TextBox>
                                            </ItemTemplate>     
                                            <FooterTemplate>
                                                <strong><asp:Label runat="server" ID="lblMessageSaved" CssClass="text-danger" ></asp:Label></strong>
                                            </FooterTemplate>
                                        </asp:TemplateField>                                                                                                                 
                                        <asp:TemplateField HeaderText="Merma"> 
                                            <ItemTemplate>
                                                <asp:label ID="lblMerma" runat="server" Text='<%# Bind("Merma") %>' ></asp:label> 
                                            </ItemTemplate>     
                                            <FooterTemplate>
                                                <asp:Button ID="cmdCalculate" runat="server" Text="Calculate/Save" OnClick="cmdCalculate_Click" CssClass="btn btn-primary" />
                                            </FooterTemplate>
                                        </asp:TemplateField>                                                                                                                 
                                    </Columns>
                                    <HeaderStyle CssClass="table-primary" />
                                    <FooterStyle CssClass="table-secondary" />
                                    <RowStyle CssClass="" />    
                                    <SelectedRowStyle CssClass="table-active" />
                                    <PagerStyle CssClass="" />
                                    <AlternatingRowStyle CssClass="" />
                                </asp:GridView>
                            </div>                          
                        </div>
                    </ContentTemplate>
            </asp:UpdatePanel>
         </div>
    </div>
    <asp:SqlDataSource ID="SqlDataSourceStores" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogStores" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
        </SelectParameters>
    </asp:SqlDataSource>
     <asp:SqlDataSource ID="SqlDataSource_Royalties" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_Royalties" SelectCommandType="StoredProcedure">
        <SelectParameters>            
            <asp:ControlParameter Name="id_store" ControlID="ddlStudio" Type="Int32" />
            <asp:ControlParameter Name="ddate1" ControlID="txtInitDate" Type="String" />
            <asp:ControlParameter Name="ddate2" ControlID="txtEndDate" Type="String" />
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
