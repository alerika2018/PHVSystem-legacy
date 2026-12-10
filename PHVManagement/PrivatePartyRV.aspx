<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PrivatePartyRV.aspx.cs" Inherits="PHVManagement.PrivatePartyRV" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
       <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">        
            <%--<asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate> --%>               
						<div class="table-responsive">
                         <div class="container">
                            <div class="row">
                              <div class="col-lg-12">
                                    <div class="form-row">
                                        <div class="col-lg-1">
                                            <asp:Label ID="Label1" runat="server" Text="Studio" CssClass="text-primary" for="ddlStudios"></asp:Label>
                                        </div>
                                        <div class="col-lg-9">
                                            <asp:DropDownList ID="ddlStudios" runat="server" AppendDataBoundItems="True" DataSourceID="SqlDataSourceStudios" DataTextField="cname" DataValueField="id_store" CssClass="form-control">
                                                <asp:ListItem Value="">Select</asp:ListItem>
                                            </asp:DropDownList>
                                            <asp:SqlDataSource ID="SqlDataSourceStudios" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogStores" SelectCommandType="StoredProcedure">
                                                <SelectParameters>
                                                    <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                                </SelectParameters>
                                            </asp:SqlDataSource>
                                        </div>
                                        <div class="col-lg-1">
                                            <asp:CheckBox ID="chkAll" runat="server" Text="View All" CssClass="text-primary form-control" />
                                        </div>
                                        <div class="col-lg-1">
                                            <asp:Button ID="cmdSearch" runat="server" Text="Search" CssClass="btn btn-primary form-control" OnClick="cmdSearch_Click"  />
                                        </div>
                                    </div>
                                    <br />
                                    <asp:Label runat="server" ID="lblGridRows" CssClass="text-primary " Visible="false"></asp:Label>                                    
                                     <asp:GridView ID="GridViewPrivateParty" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSourceList" CssClass="table.m table-hover table-bordered ">                    
                                        <Columns>                                            
                                            <asp:TemplateField>                           
                                                <ItemTemplate>
                                                    <asp:Button runat="server" ID="btnSelect" CssClass="btn-secondary btn" Text="Edit" OnClick ="btnSelect_Click" />                                                      
                                                    <asp:HiddenField ID="hdnID" runat="server" Value='<%# Eval("[ID]") %>' />                                                    
                                                </ItemTemplate>                           
                                            </asp:TemplateField> 
                                            <asp:BoundField DataField="Type" HeaderText="Type" SortExpression="Type" ReadOnly="True" />
                                            <%--<asp:BoundField DataField="Clave" HeaderText="Clave" SortExpression="Clave" ReadOnly="True" />--%>
                                            <asp:BoundField DataField="Status" HeaderText="Status" SortExpression="Status" ReadOnly="True" />
                                            <asp:BoundField DataField="Time" HeaderText="Time" SortExpression="Time" ReadOnly="True" />                        
                                            <asp:BoundField DataField="Store" HeaderText="Store" SortExpression="Store" ReadOnly="True" />
                                            <asp:BoundField DataField="First Name" HeaderText="First Name" SortExpression="First Name" ReadOnly="True" />
                                            <asp:BoundField DataField="Last Name" HeaderText="Last Name" SortExpression="Last Name" ReadOnly="True" />
                                            <asp:BoundField DataField="Phone" HeaderText="Phone" SortExpression="Phone" ReadOnly="True" />
                                            <asp:BoundField DataField="Mail" HeaderText="Mail" SortExpression="Mail" ReadOnly="True" />
                                            <asp:BoundField DataField="Event Date" HeaderText="Event Date" SortExpression="Event Date" ReadOnly="True" />
                                            <asp:BoundField DataField="Guests" HeaderText="Guests" ReadOnly="True" SortExpression="Guests" />
                                            <asp:BoundField DataField="dDateSubmit" HeaderText="Date Add" ReadOnly="True" SortExpression="dDateSubmit" />                            
                                            <asp:TemplateField>                           
                                                <ItemTemplate>
                                                    <asp:Button runat="server" ID="btnDelete" CssClass="btn-danger btn" Text="Delete" OnClick="btnDelete_Click" />  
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
                                  <br />

                                  <asp:HiddenField runat="server" ID="hdnIDInSite" />
                                  <asp:HiddenField runat="server" ID="hdnIDOffSite" />
                                   <div class="row">
                                       <div class="col-lg-12">
                                    <asp:DetailsView ID="DetailsViewPPInsite" runat="server" DataSourceID="SqlDataSourcePP" CssClass="table.m table-hover table-bordered " Visible="False" AutoGenerateRows="False">
                                        <AlternatingRowStyle CssClass="" />                    
                                        <Fields>                                                   
                                            <asp:BoundField DataField="Type" HeaderText="Type" ReadOnly="True" SortExpression="Type" ItemStyle-HorizontalAlign="Left" />                                            
                                            <asp:TemplateField HeaderText="Studio" ItemStyle-HorizontalAlign="Left" >
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlStudios" runat="server" AppendDataBoundItems="True" DataSourceID="SqlDataSourceStudios" DataTextField="cname" DataValueField="id_store" SelectedValue='<%# Bind("studio") %>' CssClass="form-control" required="required">
                                                        <asp:ListItem Value="0">Select</asp:ListItem>
                                                    </asp:DropDownList>
                                                    <asp:SqlDataSource ID="SqlDataSourceStudios" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogStores" SelectCommandType="StoredProcedure">
                                                        <SelectParameters>
                                                            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                                        </SelectParameters>
                                                    </asp:SqlDataSource>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="First Name" HeaderText="First Name" SortExpression="First Name" ItemStyle-HorizontalAlign="Left" />
                                            <asp:BoundField DataField="Last Name" HeaderText="Last Name" SortExpression="Last Name" ItemStyle-HorizontalAlign="Left" />
                                            <asp:BoundField DataField="Phone" HeaderText="Phone" SortExpression="Phone" ItemStyle-HorizontalAlign="Left" />
                                            <asp:BoundField DataField="Mail" HeaderText="Mail" SortExpression="Mail" ItemStyle-HorizontalAlign="Left" />
                                            <asp:TemplateField HeaderText="Event Date" >
                                                <ItemTemplate>
                                                    <div class="row ">
                                                        <div class="col-lg-12">
                                                            <table class="table">
                                                                <tbody>
                                                                    <tr>
                                                                        <td class="form-inline">
                                                                            <asp:TextBox ID="txtDate" runat="server" MaxLength="10" Text='<%# Bind("[Event Date]") %>'  CssClass="form-control"></asp:TextBox>                                                                        
                                                                            <asp:ImageButton ID="imgCal" runat="server" ImageUrl="~/Images/Calendar_scheduleHS.png"  Width="22px" Height="22px"/>
                                                                            <ajaxToolkit:CalendarExtender ID="CalendarExtender1" runat="server" Format="MM/dd/yyyy" PopupButtonID="imgCal" TargetControlID="txtDate" ></ajaxToolkit:CalendarExtender>                                                                     
                                                                            <asp:DropDownList ID="ddlHour" runat="server" SelectedValue='<%# Bind("[Event Hour]") %>' CssClass="form-control">
                                                                                <asp:ListItem>09</asp:ListItem>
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
                                                                                <asp:ListItem>21</asp:ListItem>
                                                                                <asp:ListItem>22</asp:ListItem>
                                                                            </asp:DropDownList>
                                                                             :
                                                                             <asp:DropDownList ID="ddlMinute" runat="server" SelectedValue='<%# Bind("[Event Minute]") %>' CssClass="form-control">
                                                                                <asp:ListItem>00</asp:ListItem>
                                                                                <asp:ListItem>30</asp:ListItem>
                                                                            </asp:DropDownList>
                                                                        </td>
                                                                    </tr>
                                                                </tbody>
                                                            </table>                                                           
                                                    </div>                                                    
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Guests" ItemStyle-HorizontalAlign="Left" >
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlGuests" runat="server" CssClass="form-control" SelectedValue='<%# Bind("Guests") %>' >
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
                                                        <asp:ListItem>21</asp:ListItem>
                                                        <asp:ListItem>22</asp:ListItem>
                                                        <asp:ListItem>23</asp:ListItem>
                                                        <asp:ListItem>24</asp:ListItem>
                                                        <asp:ListItem>25</asp:ListItem>
                                                        <asp:ListItem>26</asp:ListItem>
                                                        <asp:ListItem>27</asp:ListItem>
                                                        <asp:ListItem>28</asp:ListItem>
                                                        <asp:ListItem>29</asp:ListItem>
                                                        <asp:ListItem>30</asp:ListItem>
                                                        <asp:ListItem>31</asp:ListItem>
                                                        <asp:ListItem>32</asp:ListItem>
                                                        <asp:ListItem>33</asp:ListItem>
                                                        <asp:ListItem>34</asp:ListItem>
                                                        <asp:ListItem>35</asp:ListItem>
                                                        <asp:ListItem>36</asp:ListItem>
                                                        <asp:ListItem>37</asp:ListItem>
                                                        <asp:ListItem>38</asp:ListItem>
                                                        <asp:ListItem>39</asp:ListItem>
                                                        <asp:ListItem>40</asp:ListItem>
                                                        <asp:ListItem>41</asp:ListItem>
                                                        <asp:ListItem>42</asp:ListItem>
                                                        <asp:ListItem>43</asp:ListItem>
                                                        <asp:ListItem>44</asp:ListItem>
                                                        <asp:ListItem>45</asp:ListItem>
                                                        <asp:ListItem>46</asp:ListItem>
                                                        <asp:ListItem>47</asp:ListItem>
                                                        <asp:ListItem>48</asp:ListItem>
                                                        <asp:ListItem>49</asp:ListItem>
                                                        <asp:ListItem>50</asp:ListItem>
                                                        <asp:ListItem>51</asp:ListItem>
                                                        <asp:ListItem>52</asp:ListItem>
                                                        <asp:ListItem>53</asp:ListItem>
                                                        <asp:ListItem>54</asp:ListItem>
                                                        <asp:ListItem>55</asp:ListItem>
                                                        <asp:ListItem>56</asp:ListItem>
                                                        <asp:ListItem>57</asp:ListItem>
                                                        <asp:ListItem>58</asp:ListItem>
                                                        <asp:ListItem>59</asp:ListItem>
                                                        <asp:ListItem>60</asp:ListItem>
                                                        <asp:ListItem>61</asp:ListItem>
                                                        <asp:ListItem>62</asp:ListItem>
                                                        <asp:ListItem>63</asp:ListItem>
                                                        <asp:ListItem>64</asp:ListItem>
                                                        <asp:ListItem>65</asp:ListItem>
                                                        <asp:ListItem>66</asp:ListItem>
                                                        <asp:ListItem>67</asp:ListItem>
                                                        <asp:ListItem>68</asp:ListItem>
                                                        <asp:ListItem>69</asp:ListItem>
                                                        <asp:ListItem>70</asp:ListItem>
                                                    </asp:DropDownList>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="Passcode" HeaderText="Passcode" SortExpression="Passcode" ItemStyle-HorizontalAlign="Left" />
                                            <asp:BoundField DataField="Party Occasion" HeaderText="Party Occasion" SortExpression="Party Occasion" ItemStyle-HorizontalAlign="Left" />
                                            <asp:TemplateField HeaderText="Duration" ItemStyle-HorizontalAlign="Left" >
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlTypeClass" runat="server" AppendDataBoundItems="True" 
                                                        SelectedValue='<%# Bind("Duration") %>' CssClass="form-control">
                                                        <asp:ListItem Value="0">Select</asp:ListItem>
                                                        <asp:ListItem Value="1">1.5 hours (children)</asp:ListItem>
                                                        <asp:ListItem Value="2">2 hours</asp:ListItem>
                                                        <asp:ListItem Value="3">3 hours</asp:ListItem>
                                                    </asp:DropDownList>
                                                </ItemTemplate>
                                            </asp:TemplateField>                      
                                           <%-- <asp:BoundField DataField="Cash" HeaderText="Cash" SortExpression="Cash" ItemStyle-HorizontalAlign="Left" />
                                            <asp:BoundField DataField="cnotescash" HeaderText="Notes About Cash" SortExpression="cnotescash" ItemStyle-HorizontalAlign="Left" />  --%>                      
                                            <asp:BoundField DataField="Credit Card" HeaderText="Credit Card" SortExpression="Credit Card" ItemStyle-HorizontalAlign="Left" />
                                            <asp:BoundField DataField="Expiration Month" HeaderText="Expiration Month" SortExpression="Expiration Month" ItemStyle-HorizontalAlign="Left" />
                                            <asp:BoundField DataField="Expiration Year" HeaderText="Expiration Year" SortExpression="Expiration Year" ItemStyle-HorizontalAlign="Left" />
                                            <asp:BoundField DataField="Billing Zip Code" HeaderText="Billing Zip Code" SortExpression="Billing Zip Code" ItemStyle-HorizontalAlign="Left" />
                                            <asp:BoundField DataField="Name on Card" HeaderText="Name on Card" SortExpression="Name on Card" ItemStyle-HorizontalAlign="Left" />                                            
                                            <asp:TemplateField HeaderText="Notes" ItemStyle-HorizontalAlign="Left" >
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtComents" runat="server" Height="70px" MaxLength="1000" CssClass="form-control" 
                                                        Text='<%# Bind("Coments") %>' TextMode="MultiLine" ></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="Date Add" HeaderText="Date Added" SortExpression="Date Add" ItemStyle-HorizontalAlign="Left" />
                                            <asp:TemplateField HeaderText="Status" ItemStyle-HorizontalAlign="Left" >
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlStatus" runat="server" DataSourceID="SqlDataSourceStatus" DataTextField="status" DataValueField="id_status" CssClass="form-control" Text='<%# Bind("id_status") %>'></asp:DropDownList>
                                                    <asp:SqlDataSource ID="SqlDataSourceStatus" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="select id_status,status from cat_ppstatus order by  status"></asp:SqlDataSource>
                                                    <asp:SqlDataSource ID="SqlDataSourceStatusChange" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="spd_BS_PrivatePartyStatusChanges" SelectCommandType="StoredProcedure">
                                                        <SelectParameters>
                                                            <asp:ControlParameter ControlID="hdnIDInSite" Name="id_PrivatePartyForm" PropertyName="Value" Type="String" />                                                         
                                                        </SelectParameters>
                                                    </asp:SqlDataSource>
                                                    <div style="overflow:auto; ">
                                                        <asp:GridView ID="GridViewStatus" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSourceStatusChange"  CssClass="table.m table-hover table-bordered ">
                                                            <Columns>
                                                                <asp:BoundField DataField="Store" HeaderText="Store" SortExpression="Store" />
                                                                <asp:BoundField DataField="Event Date" HeaderText="Event Date" SortExpression="Event Date" />
                                                                <asp:BoundField DataField="Guests" HeaderText="Guests" SortExpression="Guests" />
                                                                <asp:BoundField DataField="Type Class" HeaderText="Type Class" SortExpression="Type Class" />
                                                                <asp:BoundField DataField="Status" HeaderText="Status" SortExpression="Status" />
                                                                <asp:BoundField DataField="Comments" HeaderText="Comments" SortExpression="Comments" />
                                                                <asp:BoundField DataField="Store New" HeaderText="Store New" SortExpression="Store New" />
                                                                <asp:BoundField DataField="Event Date New" HeaderText="Event Date New" SortExpression="Event Date New" />
                                                                <asp:BoundField DataField="Guests New" HeaderText="Guests New" SortExpression="Guests New" />
                                                                <asp:BoundField DataField="Type Class New" HeaderText="Type Class New" SortExpression="Type Class New" />
                                                                <asp:BoundField DataField="Status New" HeaderText="Status New" SortExpression="Status New" />
                                                                <asp:BoundField DataField="Comments New" HeaderText="Comments New" SortExpression="Comments New" />
                                                                <asp:BoundField DataField="User" HeaderText="User" SortExpression="User" />
                                                                <asp:BoundField DataField="Date" HeaderText="Date" SortExpression="Date" />
                                                            </Columns>
                                                            <HeaderStyle CssClass="table-primary" />
                                                            <FooterStyle CssClass="table-primary" />
                                                            <RowStyle CssClass="" />    
                                                            <SelectedRowStyle CssClass="table-active" />
                                                            <PagerStyle CssClass="" />
                                                            <AlternatingRowStyle CssClass="" />
                                                        </asp:GridView>
                                                    </div>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Fields>
                                        <FooterStyle CssClass="table-secondary" />                                        
                                        <FieldHeaderStyle CssClass="table-primary" />
                                        <HeaderStyle CssClass="table-primary" /> 
                                        <FooterTemplate>
                                            <asp:Button runat="server" ID="btnSave" CssClass="btn btn-secondary form-control" Text=" Save" OnClick="btnSave_Click"  />                                            
                                        </FooterTemplate>                                                           
                                    </asp:DetailsView>
                                        </div>
                                   </div> 

                                    <asp:DetailsView ID="DetailsViewPPOffSite" runat="server" DataSourceID="SqlDataSourcePPOfSite" Visible="False"  AutoGenerateRows="False" CssClass="table.m table-hover table-bordered ">
                                        <AlternatingRowStyle CssClass="" />                    
                                        <Fields>
                                            <asp:BoundField DataField="Type" HeaderText="Type" ReadOnly="True" SortExpression="Type" ItemStyle-HorizontalAlign="Left"/>                                            
                                            <asp:TemplateField HeaderText="Studio" ItemStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlStores" runat="server" AppendDataBoundItems="True" DataSourceID="SqlDataSourceStore" DataTextField="cname" DataValueField="id_store" SelectedValue='<%# Bind("studio") %>' CssClass="form-control"  required="required">
                                                        <asp:ListItem Value="">Select</asp:ListItem>
                                                    </asp:DropDownList>
                                                    <asp:SqlDataSource ID="SqlDataSourceStore" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogStores" SelectCommandType="StoredProcedure">
                                                        <SelectParameters>
                                                            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                                        </SelectParameters>
                                                    </asp:SqlDataSource>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="First Name" HeaderText="First Name" SortExpression="First Name" ItemStyle-HorizontalAlign="Left"/>
                                            <asp:BoundField DataField="Last Name" HeaderText="Last Name" SortExpression="Last Name" ItemStyle-HorizontalAlign="Left"/>
                                            <asp:BoundField DataField="Phone" HeaderText="Phone" SortExpression="Phone" ItemStyle-HorizontalAlign="Left" />
                                            <asp:BoundField DataField="Mail" HeaderText="Mail" SortExpression="Mail" ItemStyle-HorizontalAlign="Left" />
                                            <asp:TemplateField HeaderText="Event Date" ItemStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <div class="row ">
                                                        <div class="col-lg-12">
                                                            <table class="table">
                                                                <tbody>
                                                                    <tr>
                                                                        <td class="form-inline">
                                                                            <asp:TextBox ID="txtDate" runat="server" MaxLength="10" Text='<%# Bind("[Event Date]") %>'  CssClass="form-control"></asp:TextBox>                                                                        
                                                                            <asp:ImageButton ID="imgCal" runat="server" ImageUrl="~/Images/Calendar_scheduleHS.png"  Width="22px" Height="22px"/>
                                                                            <ajaxToolkit:CalendarExtender ID="CalendarExtender1" runat="server" Format="MM/dd/yyyy" PopupButtonID="imgCal" TargetControlID="txtDate" ></ajaxToolkit:CalendarExtender>                                                                     
                                                                            <asp:DropDownList ID="ddlHour" runat="server" SelectedValue='<%# Bind("[Event Hour]") %>' CssClass="form-control">
                                                                                <asp:ListItem>09</asp:ListItem>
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
                                                                                <asp:ListItem>21</asp:ListItem>
                                                                                <asp:ListItem>22</asp:ListItem>
                                                                            </asp:DropDownList>
                                                                             :
                                                                             <asp:DropDownList ID="ddlMinute" runat="server" SelectedValue='<%# Bind("[Event Minute]") %>' CssClass="form-control">
                                                                                <asp:ListItem>00</asp:ListItem>
                                                                                <asp:ListItem>30</asp:ListItem>
                                                                            </asp:DropDownList>
                                                                        </td>
                                                                    </tr>
                                                                </tbody>
                                                            </table>                                                           
                                                    </div>          
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Guests" ItemStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlGuests" runat="server" SelectedValue='<%# Bind("Guests") %>' CssClass="form-control">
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
                                                        <asp:ListItem>21</asp:ListItem>
                                                        <asp:ListItem>22</asp:ListItem>
                                                        <asp:ListItem>23</asp:ListItem>
                                                        <asp:ListItem>24</asp:ListItem>
                                                        <asp:ListItem>25</asp:ListItem>
                                                        <asp:ListItem>26</asp:ListItem>
                                                        <asp:ListItem>27</asp:ListItem>
                                                        <asp:ListItem>28</asp:ListItem>
                                                        <asp:ListItem>29</asp:ListItem>
                                                        <asp:ListItem>30</asp:ListItem>
                                                        <asp:ListItem>31</asp:ListItem>
                                                        <asp:ListItem>32</asp:ListItem>
                                                        <asp:ListItem>33</asp:ListItem>
                                                        <asp:ListItem>34</asp:ListItem>
                                                        <asp:ListItem>35</asp:ListItem>
                                                        <asp:ListItem>36</asp:ListItem>
                                                        <asp:ListItem>37</asp:ListItem>
                                                        <asp:ListItem>38</asp:ListItem>
                                                        <asp:ListItem>39</asp:ListItem>
                                                        <asp:ListItem>40</asp:ListItem>
                                                        <asp:ListItem>41</asp:ListItem>
                                                        <asp:ListItem>42</asp:ListItem>
                                                        <asp:ListItem>43</asp:ListItem>
                                                        <asp:ListItem>44</asp:ListItem>
                                                        <asp:ListItem>45</asp:ListItem>
                                                        <asp:ListItem>46</asp:ListItem>
                                                        <asp:ListItem>47</asp:ListItem>
                                                        <asp:ListItem>48</asp:ListItem>
                                                        <asp:ListItem>49</asp:ListItem>
                                                        <asp:ListItem>50</asp:ListItem>
                                                        <asp:ListItem>51</asp:ListItem>
                                                        <asp:ListItem>52</asp:ListItem>
                                                        <asp:ListItem>53</asp:ListItem>
                                                        <asp:ListItem>54</asp:ListItem>
                                                        <asp:ListItem>55</asp:ListItem>
                                                        <asp:ListItem>56</asp:ListItem>
                                                        <asp:ListItem>57</asp:ListItem>
                                                        <asp:ListItem>58</asp:ListItem>
                                                        <asp:ListItem>59</asp:ListItem>
                                                        <asp:ListItem>60</asp:ListItem>
                                                        <asp:ListItem>61</asp:ListItem>
                                                        <asp:ListItem>62</asp:ListItem>
                                                        <asp:ListItem>63</asp:ListItem>
                                                        <asp:ListItem>64</asp:ListItem>
                                                        <asp:ListItem>65</asp:ListItem>
                                                        <asp:ListItem>66</asp:ListItem>
                                                        <asp:ListItem>67</asp:ListItem>
                                                        <asp:ListItem>68</asp:ListItem>
                                                        <asp:ListItem>69</asp:ListItem>
                                                        <asp:ListItem>70</asp:ListItem>
                                                        <asp:ListItem>71</asp:ListItem>
                                                        <asp:ListItem>72</asp:ListItem>
                                                        <asp:ListItem>73</asp:ListItem>
                                                        <asp:ListItem>74</asp:ListItem>
                                                        <asp:ListItem>75</asp:ListItem>
                                                        <asp:ListItem>76</asp:ListItem>
                                                        <asp:ListItem>77</asp:ListItem>
                                                        <asp:ListItem>78</asp:ListItem>
                                                        <asp:ListItem>79</asp:ListItem>
                                                        <asp:ListItem>80</asp:ListItem>
                                                        <asp:ListItem>81</asp:ListItem>
                                                        <asp:ListItem>82</asp:ListItem>
                                                        <asp:ListItem>83</asp:ListItem>
                                                        <asp:ListItem>84</asp:ListItem>
                                                        <asp:ListItem>85</asp:ListItem>
                                                        <asp:ListItem>86</asp:ListItem>
                                                        <asp:ListItem>87</asp:ListItem>
                                                        <asp:ListItem>88</asp:ListItem>
                                                        <asp:ListItem>89</asp:ListItem>
                                                        <asp:ListItem>90</asp:ListItem>
                                                        <asp:ListItem>91</asp:ListItem>
                                                        <asp:ListItem>92</asp:ListItem>
                                                        <asp:ListItem>93</asp:ListItem>
                                                        <asp:ListItem>94</asp:ListItem>
                                                        <asp:ListItem>95</asp:ListItem>
                                                        <asp:ListItem>96</asp:ListItem>
                                                        <asp:ListItem>97</asp:ListItem>
                                                        <asp:ListItem>98</asp:ListItem>
                                                        <asp:ListItem>99</asp:ListItem>
                                                        <asp:ListItem>100</asp:ListItem>
                                                        <asp:ListItem>101</asp:ListItem>
                                                        <asp:ListItem>102</asp:ListItem>
                                                        <asp:ListItem>103</asp:ListItem>
                                                        <asp:ListItem>104</asp:ListItem>
                                                        <asp:ListItem>105</asp:ListItem>
                                                        <asp:ListItem>106</asp:ListItem>
                                                        <asp:ListItem>107</asp:ListItem>
                                                        <asp:ListItem>108</asp:ListItem>
                                                        <asp:ListItem>109</asp:ListItem>
                                                        <asp:ListItem>110</asp:ListItem>
                                                        <asp:ListItem>111</asp:ListItem>
                                                        <asp:ListItem>112</asp:ListItem>
                                                        <asp:ListItem>113</asp:ListItem>
                                                        <asp:ListItem>114</asp:ListItem>
                                                        <asp:ListItem>115</asp:ListItem>
                                                        <asp:ListItem>116</asp:ListItem>
                                                        <asp:ListItem>117</asp:ListItem>
                                                        <asp:ListItem>118</asp:ListItem>
                                                        <asp:ListItem>119</asp:ListItem>
                                                        <asp:ListItem>120</asp:ListItem>
                                                    </asp:DropDownList>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Type of class" ItemStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlTypeClass" runat="server" AppendDataBoundItems="True" SelectedValue='<%# Bind("Duration") %>' CssClass="form-control">
                                                        <asp:ListItem Value="0">Select</asp:ListItem>
                                                        <asp:ListItem Value="1">1.5 hours (children)</asp:ListItem>
                                                        <asp:ListItem Value="2">2 hours</asp:ListItem>
                                                        <asp:ListItem Value="3">3 hours</asp:ListItem>
                                                    </asp:DropDownList>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="Custom Art" HeaderText="Custom Art" SortExpression="Custom Art" ItemStyle-HorizontalAlign="Left" />
                                            <asp:BoundField DataField="Party Occasion" HeaderText="Party Occasion" SortExpression="Party Occasion" ItemStyle-HorizontalAlign="Left"/>
                                            <asp:BoundField DataField="Passcode" HeaderText="Passcode" SortExpression="Passcode" ItemStyle-HorizontalAlign="Left"/>                       
                                            <asp:BoundField DataField="Credit Card" HeaderText="Credit Card" SortExpression="Credit Card" ItemStyle-HorizontalAlign="Left"/>
                                            <asp:BoundField DataField="Expiration Month" HeaderText="Expiration Month" SortExpression="Expiration Month" ItemStyle-HorizontalAlign="Left"/>
                                            <asp:BoundField DataField="Expiration Year" HeaderText="Expiration Year" SortExpression="Expiration Year" ItemStyle-HorizontalAlign="Left"/>
                                            <asp:BoundField DataField="Security Code" HeaderText="Security Code" SortExpression="Security Code" ItemStyle-HorizontalAlign="Left"/>
                                            <asp:BoundField DataField="Billing Street" HeaderText="Billing Street" SortExpression="Billing Street" ItemStyle-HorizontalAlign="Left"/>
                                            <asp:BoundField DataField="Billing Street 2" HeaderText="Billing Street 2" SortExpression="Billing Street 2" ItemStyle-HorizontalAlign="Left"/>
                                            <asp:BoundField DataField="Billing City" HeaderText="Billing City" SortExpression="Billing City" ItemStyle-HorizontalAlign="Left"/>
                                            <asp:BoundField DataField="Billing State" HeaderText="Billing State" SortExpression="Billing State" ItemStyle-HorizontalAlign="Left"/>
                                            <asp:BoundField DataField="Billing Zip Code" HeaderText="Billing Zip Code" SortExpression="Billing Zip Code" ItemStyle-HorizontalAlign="Left"/>
                                            <asp:BoundField DataField="Name on Card" HeaderText="Name on Card" SortExpression="Name on Card" ItemStyle-HorizontalAlign="Left"/>
                                            <asp:TemplateField HeaderText="Party Street" ItemStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtPartyStreet" runat="server" Height="22px" MaxLength="1000" Text='<%# Bind("[Party Street]") %>' CssClass="form-control"></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Party Street 2" ItemStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtPartyStreet2" runat="server" Height="22px" MaxLength="1000" Text='<%# Bind("[Party Street 2]") %>' CssClass="form-control"></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Party City" ItemStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtPartyCity" runat="server" Height="22px" MaxLength="1000" Text='<%# Bind("[Party City]") %>' CssClass="form-control"></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Party State" ItemStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlPartyStates" runat="server" AppendDataBoundItems="True" DataSourceID="SqlDataSourceStates" DataTextField="state" DataValueField="id_state" SelectedValue='<%# Bind("[Party State]") %>' CssClass="form-control">
                                                        <asp:ListItem Value="0">Select</asp:ListItem>
                                                    </asp:DropDownList>
                                                    <asp:SqlDataSource ID="SqlDataSourceStates" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_States" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Party Zip Code" ItemStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtPartyZipCode" runat="server" Height="22px" MaxLength="5" Text='<%# Bind("[Party Zip Code]") %>' CssClass="form-control"></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Notes" ItemStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtComents" runat="server" Height="100px" MaxLength="1000" Text='<%# Bind("Coments") %>' TextMode="MultiLine" CssClass="form-control"></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="Date Add" HeaderText="Date Added" SortExpression="Date Add" ItemStyle-HorizontalAlign="Left"/>
                                            <asp:TemplateField HeaderText="Status" ItemStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlStatus" runat="server" DataSourceID="SqlDataSourceStatus" DataTextField="status" DataValueField="id_status" Text='<%# Bind("id_status") %>' CssClass="form-control"></asp:DropDownList>
                                                    <asp:SqlDataSource ID="SqlDataSourceStatus" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="select id_status,status from cat_ppstatus order by  status"></asp:SqlDataSource>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Fields>
                                        <FooterStyle CssClass="table-secondary" />                                        
                                        <FieldHeaderStyle CssClass="table-primary" />
                                        <HeaderStyle CssClass="table-primary" /> 
                                        <FooterTemplate>
                                            <asp:Button runat="server" ID="btnSavePffSite" CssClass="btn btn-secondary form-control" Text=" Save" OnClick="btnSavePffSite_Click"  />   
                                        </FooterTemplate>
                                    </asp:DetailsView>

                                    
                                    <asp:SqlDataSource ID="SqlDataSourcePP" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_SearchPrivatePartyInSite" SelectCommandType="StoredProcedure">
                                        <SelectParameters>
                                            <asp:ControlParameter ControlID="hdnIDInSite" Name="id_PrivatePartyForm" PropertyName="Value" Type="String" />                                            
                                        </SelectParameters>
                                    </asp:SqlDataSource>
                                    <asp:SqlDataSource ID="SqlDataSourcePPOfSite" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_SearchPrivatePartyOffSite" SelectCommandType="StoredProcedure">
                                        <SelectParameters>
                                            <asp:ControlParameter ControlID="hdnIDOffSite" Name="id_PrivatePartyOffsiteForm" PropertyName="Value" Type="String" />  
                                        </SelectParameters>
                                    </asp:SqlDataSource>

                                    <asp:SqlDataSource ID="SqlDataSourceList" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_SearchListPrivatePartyByid_Store" SelectCommandType="StoredProcedure">
                                        <SelectParameters>
                                            <asp:ControlParameter ControlID="ddlStudios" Name="id_store" PropertyName="SelectedValue" Type="Int32" />                           
                                            <asp:ControlParameter ControlID="chkAll" Name="all" PropertyName="Checked" Type="Int32" />
                                        </SelectParameters>
                                    </asp:SqlDataSource>
                                    <asp:HiddenField ID="hdnRow" runat="server" />
                                    
                                    <div id="modal_change" class="modal fade" data-backdrop="static" data-keyboard="false" >
                                        <div class="modal-dialog modal-sm">            
                                            <div class="modal-content">
                                                <div class="modal-header">
                                                    <h4 class="modal-title text-primary">Message</h4>
                                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                </div>
                                                <div class="modal-body">                      
                                                    <asp:Label ID="lblDeleteMsg" runat="server" Text=""></asp:Label>
                                                </div>
                                                 <div class="modal-footer">   
                                                    <asp:Button ID="cmdConfirmDelete" runat="server" Text="Delete" CssClass="btn btn-primary" OnClick="cmdConfirmDelete_Click"  UseSubmitBehavior="false" />
                                                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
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
                    <%--</ContentTemplate>
            </asp:UpdatePanel>--%>
         </div>
    </div>
</asp:Content>
