<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Inventory.aspx.cs" Inherits="PHVManagement.Inventory" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
       <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">        
            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>                
						<div class="row">
                            <div class="col-lg-2">
                                <asp:Label ID="Label1" runat="server" Text="Studio" CssClass="text-primary"></asp:Label>
                            </div>
                            <div class="col-lg-8">  
                                <asp:DropDownList ID="ddlStudio" runat="server" CssClass="form-control" AppendDataBoundItems="True" DataSourceID="SqlDataSourceStores" DataTextField="cname" DataValueField="id_store"  required="required">
                                    <asp:ListItem Value="0">Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-lg-2">
                                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary form-control" OnClick="btnSearch_Click" />
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-lg-2">
                                <asp:Label ID="Label2" runat="server" Text="Inventory Date" CssClass="text-primary"></asp:Label>
                            </div>
                            <div class="col-lg-9" runat="server" id="divDateText">
                                <asp:TextBox  runat="server" type="date"  CssClass="form-control" id="txtDate" placeholder="__/__/____" pattern="(0[1-9]|1[012])[- /.](0[1-9]|[12][0-9]|3[01])[- /.](19|20)\d\d" title="use format mm/dd/yyyy" required="required"></asp:TextBox>
                                <asp:TextBox runat="server" ID="hdnDateExtender" Visible="false"></asp:TextBox>
                            </div>
                            <div class="col-lg-1" runat="server" id="divDateButton">
                                <asp:ImageButton ID="imgDate"  runat="server" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="20px" Height="20px" /> 
                                <ajaxToolkit:CalendarExtender ID="CalendarExtender1" runat="server" TargetControlID="txtdate" PopupButtonID="imgDate" PopupPosition="BottomRight" Format="MM/dd/yyyy" />                                                
                            </div>
                        </div>                        
                        <br />
                        <div class="row">
                            <div class="col-lg-12">
                                <h2><asp:Label ID="lblMessage" runat="server" Text="" CssClass="text-danger"></asp:Label></h2>
                            </div>
                        </div>
                        <div class="row">
                           <%-- <div class="col-lg-2">
                            </div>--%>
                            <div class="col-lg-6">
                                <div class="table-responsive">
                                <asp:Label runat="server" ID="GridViewPaintingsCaption" Text="Paints & Mediums" CssClass="text-secondary"></asp:Label>
                                <asp:GridView ID="GridViewPaintings" runat="server"   AutoGenerateColumns="False" DataKeyNames="id_Product" ShowFooter="True" CssClass="table.m table-hover table-bordered ">
                                <PagerSettings Position="TopAndBottom" />
                                    <Columns>                    
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:label ID="lblid_Product" runat="server" Height="30px" Width="30px" text='<%# Eval("id_Product") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="cProductName" HeaderText="Product" SortExpression="cProductName" />                    
                                        <asp:BoundField DataField="iMinStock" HeaderText="Min in Stock" SortExpression="iMinStock" />                    
                                        <asp:TemplateField>
                                            <ItemTemplate>                            
                                                <asp:Image ID="btnImg" runat="server" Height="30px" Width="30px" ImageUrl='<%# Eval("Url") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="In Stock">
                                            <ItemTemplate>
                                                <table>
                                                    <tr>
                                                        <td>
                                                            <asp:DropDownList ID="ddlStock" runat="server" SelectedValue='<%# Eval("StockInt") %>' AutoPostBack="true" OnSelectedIndexChanged="ddlStock_SelectedIndexChanged">
                                                                <asp:ListItem Value="0">0</asp:ListItem>
                                                                <asp:ListItem>1</asp:ListItem>
                                                                <asp:ListItem>2</asp:ListItem>
                                                                <asp:ListItem>3</asp:ListItem>
                                                                <asp:ListItem>4</asp:ListItem>
                                                                <asp:ListItem>5</asp:ListItem>
                                                                <asp:ListItem>6</asp:ListItem>
                                                                <asp:ListItem>7</asp:ListItem>
                                                                <asp:ListItem>8</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </td>
                                                        <td>                                 
                                                            <asp:DropDownList ID="ddlStockFraccs" runat="server" SelectedValue='<%# Eval("Stockdecimal") %>' AutoPostBack="true" OnSelectedIndexChanged="ddlStockFraccs_SelectedIndexChanged">
                                                                <asp:ListItem value="0.000">0</asp:ListItem>
                                                                <asp:ListItem Value="0.125">1/8</asp:ListItem>
                                                                <asp:ListItem Value="0.250">1/4</asp:ListItem>
                                                                <asp:ListItem Value="0.330">1/3</asp:ListItem>
                                                                <asp:ListItem Value="0.500">1/2</asp:ListItem>
                                                                <asp:ListItem Value="0.660">2/3</asp:ListItem>
                                                                <asp:ListItem Value="0.750">3/4</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Need">
                                            <ItemTemplate>
                                                <asp:DropDownList ID="ddlNeedPaint" runat="server" SelectedValue='<%# Eval("ineed") %>' AutoPostBack="false" OnSelectedIndexChanged="ddlNeedPaint_SelectedIndexChanged">
                                                    <asp:ListItem Selected="True">0</asp:ListItem>
                                                    <asp:ListItem>1</asp:ListItem>
                                                    <asp:ListItem>2</asp:ListItem>
                                                    <asp:ListItem>3</asp:ListItem>
                                                    <asp:ListItem>4</asp:ListItem>
                                                    <asp:ListItem>5</asp:ListItem>
                                                    <asp:ListItem>6</asp:ListItem>                                
                                                </asp:DropDownList>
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
                            <div class="col-lg-6">
                                <asp:Label runat="server" ID="GridViewCanvasCaption" Text="Canvas & Surfaces" CssClass="text-secondary"></asp:Label>
                                <asp:GridView ID="GridViewCanvas" runat="server" AutoGenerateColumns="False" DataKeyNames="id_Product"  ShowFooter="True" CssClass="table.m table-hover table-bordered ">
                                    <Columns>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:label ID="lblid_Product" runat="server" Height="30px" Width="30px" text='<%# Eval("id_Product") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Label ID="lblProductCanvas" runat="server" Text='<%# Eval("cProductName") %>' Width="200"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>                    
                                        <asp:BoundField DataField="iMinStock" HeaderText="Min in Stock" 
                                            SortExpression="iMinStock" />
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("url") %>' Height="30" Width="30" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField >
                                            <HeaderTemplate>
                                                <asp:Table ID="Table1" runat="server" >
                                                    <asp:TableRow>
                                                        <asp:TableCell><asp:Label ID="lblBoxes" runat="server" Text="Boxes"></asp:Label></asp:TableCell>
                                                        <asp:TableCell><asp:Label ID="Label4" runat="server" Text="Singles"></asp:Label></asp:TableCell>
                                                    </asp:TableRow>                                          
                                                </asp:Table>
                                            </HeaderTemplate>
                                            <ItemTemplate>
                                                <table>
                                                    <tr>
                                                        <td>
                                                            <asp:DropDownList ID="ddlCanvasInStockBoxes" runat="server" SelectedValue='<%# Eval("StockInt") %>' AutoPostBack="true" OnSelectedIndexChanged="ddlCanvasInStockBoxes_SelectedIndexChanged">
                                                                <asp:ListItem Selected="True">0</asp:ListItem>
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
                                                            </asp:DropDownList>
                                                        </td>                                               
                                                        <td>
                                                            <asp:DropDownList ID="ddlCanvasInStockSingles" runat="server" SelectedValue='<%# Eval("isingles") %>' AutoPostBack="true" OnSelectedIndexChanged="ddlCanvasInStockSingles_SelectedIndexChanged">
                                                                <asp:ListItem Selected="True">0</asp:ListItem>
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
                                                                <asp:ListItem>100</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </td>                                                
                                                    </tr>
                                                </table>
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
                                <asp:Label runat="server" ID="GridViewDrawingCaption" Text="Drawing & Add-Ons Supplies" CssClass="text-secondary"></asp:Label>
                                <asp:GridView ID="GridViewDrawing" runat="server" AutoGenerateColumns="False" DataKeyNames="id_Product"  ShowFooter="True" CssClass="table.m table-hover table-bordered ">
                                    <Columns>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:label ID="lblid_Product" runat="server" Height="30px" Width="30px" text='<%# Eval("id_Product") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Label ID="lblProductDrawing" runat="server" Text='<%# Eval("cProductName") %>' Width="200"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>                                                    
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("url") %>' Height="30" Width="30" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Need">
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkNeedDrawing" runat="server" Checked='<%# Convert.ToBoolean(Eval("bNeed")) %>' AutoPostBack="true" OnCheckedChanged="chkNeedDrawing_CheckedChanged" />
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
                                <asp:Label runat="server" ID="GridViewPaperCaption" Text="Paper & Pads" CssClass="text-secondary"></asp:Label>
                                <asp:GridView ID="GridViewPaper" runat="server" AutoGenerateColumns="False" DataKeyNames="id_Product" ShowFooter="True" CssClass="table.m table-hover table-bordered ">
                                    <Columns>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:label ID="lblid_Product" runat="server" Height="30px" Width="30px" text='<%# Eval("id_Product") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Label ID="lblProductPaper" runat="server" Text='<%# Eval("cProductName") %>' Width="200"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>                    
                                        <asp:BoundField DataField="iMinStock" HeaderText="Min in Stock" 
                                            SortExpression="iMinStock" />
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("url") %>' Height="30" Width="30" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="In Stock">
                                            <ItemTemplate>
                                                <table>
                                                    <tr>
                                                        <td>
                                                            <asp:DropDownList ID="ddlInStock" runat="server" AutoPostBack="true" SelectedValue='<%# Eval("StockInt") %>' OnSelectedIndexChanged="ddlInStock_SelectedIndexChanged">
                                                                <asp:ListItem>0</asp:ListItem>
                                                                <asp:ListItem>1</asp:ListItem>
                                                                <asp:ListItem>2</asp:ListItem>
                                                                <asp:ListItem>3</asp:ListItem>
                                                                <asp:ListItem>4</asp:ListItem>
                                                                <asp:ListItem>5</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </td>
                                                         <td>
                                                            <asp:DropDownList ID="ddlStockFraccs" runat="server" SelectedValue='<%# Eval("Stockdecimal") %>'  AutoPostBack="true" OnSelectedIndexChanged="ddlStockFraccs_SelectedIndexChanged1">
                                                                <asp:ListItem value="0.000">0</asp:ListItem>
                                                                <asp:ListItem Value="0.125">1/8</asp:ListItem>
                                                                <asp:ListItem Value="0.250">1/4</asp:ListItem>
                                                                <asp:ListItem Value="0.330">1/3</asp:ListItem>
                                                                <asp:ListItem Value="0.500">1/2</asp:ListItem>
                                                                <asp:ListItem Value="0.660">2/3</asp:ListItem>
                                                                <asp:ListItem Value="0.750">3/4</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </td>

                                                       
                                                </tr>
                                                </table>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Need">
                                            <ItemTemplate>
                                                <asp:DropDownList ID="ddlNeed" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlNeed_SelectedIndexChanged">
                                                    <asp:ListItem Selected="True">0</asp:ListItem>
                                                    <asp:ListItem>1</asp:ListItem>
                                                    <asp:ListItem>2</asp:ListItem>
                                                    <asp:ListItem>3</asp:ListItem>
                                                </asp:DropDownList>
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
                                <asp:Label runat="server" ID="GridViewOfficeCaption" Text="Office Supplies" CssClass="text-secondary"></asp:Label>
                                <asp:GridView ID="GridViewOffice" runat="server" AutoGenerateColumns="False" DataKeyNames="id_Product"  ShowFooter="True" CssClass="table.m table-hover table-bordered ">
                                    <Columns>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:label ID="lblid_Product" runat="server" Height="30px" Width="30px" text='<%# Eval("id_Product") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Label ID="lblProductOffice" runat="server" Text='<%# Eval("cProductName") %>' Width="200"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>                                                        
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("url") %>' Height="30" Width="30" />
                                            </ItemTemplate>
                                        </asp:TemplateField>                                    
                                        <asp:TemplateField HeaderText="Need">
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkNeedOffice" runat="server" Checked='<%# Convert.ToBoolean(Eval("bNeed")) %>' AutoPostBack="true" OnCheckedChanged="chkNeedOffice_CheckedChanged" />  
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
                        <div class="row">                            
                            <div class="col-lg-6">
                                <asp:Label runat="server" ID="GridViewWoodCutOutCaption" Text="Wood Cut Out" CssClass="text-secondary"></asp:Label>
                                <asp:GridView ID="GridViewWoodCutOut" runat="server"  CssClass="table.m table-hover table-bordered " ShowFooter="True" AutoGenerateColumns="False" DataKeyNames="id_Product" >
                                    <Columns>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:label ID="lblid_Product" runat="server" Height="30px" Width="30px" text='<%# Eval("id_Product") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="cProductName" HeaderText="Product (36 per case)" 
                                            SortExpression="cProductName" />
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                    <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("url") %>' Height="30" Width="30" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="In Stock">

                                            <HeaderTemplate>
                                                <asp:Table ID="Table1" runat="server" >
                                                    <asp:TableRow>
                                                        <asp:TableCell><asp:Label ID="lblCases" runat="server" Text="Cases"></asp:Label></asp:TableCell>
                                                        <asp:TableCell><asp:Label ID="Label4" runat="server" Text="Singles"></asp:Label></asp:TableCell>
                                                    </asp:TableRow>                                          
                                                </asp:Table>
                                            </HeaderTemplate>

                                            <ItemTemplate>
                                                <table>                                            
                                                    <tr>
                                                        <td>
                                                          <asp:DropDownList ID="ddlWoodCutOutStockCases" runat="server" SelectedValue='<%# Eval("StockInt") %>' AutoPostBack="true" OnSelectedIndexChanged="ddlWoodCutOutStockCases_SelectedIndexChanged">
                                                                <asp:ListItem Selected="True">0</asp:ListItem>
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
                                                            </asp:DropDownList>
                                                        </td>
                                                        <td>
                                                            <asp:DropDownList ID="ddlWoodCutOutStockSingles" runat="server" selectedValue='<%# Eval("isingles") %>' AutoPostBack="true" OnSelectedIndexChanged="ddlWoodCutOutStockSingles_SelectedIndexChanged">
                                                                <asp:ListItem Selected="True">0</asp:ListItem>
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
                                                            </asp:DropDownList>
                                                        </td>
                                                    </tr>
                                                </table>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Need (cases)">
                                            <ItemTemplate>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              
                                                <asp:DropDownList ID="ddlWoodCutOutNeed" runat="server" selectedValue='<%# Eval("ineed") %>' AutoPostBack="true" OnSelectedIndexChanged="ddlWoodCutOutNeed_SelectedIndexChanged" >
                                                 <asp:ListItem Selected="True">0</asp:ListItem>
                                                    <asp:ListItem>1</asp:ListItem>
                                                    <asp:ListItem>2</asp:ListItem>
                                                    <asp:ListItem>3</asp:ListItem>
                                                    <asp:ListItem>4</asp:ListItem>
                                                </asp:DropDownList>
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
                            <div class="col-lg-6">
                                <asp:Label runat="server" ID="GridViewGeneralCaption" Text="General Supplies" CssClass="text-secondary"></asp:Label>
                                 <asp:GridView ID="GridViewGeneral" runat="server" AutoGenerateColumns="False" DataKeyNames="id_Product"  ShowFooter="True" CssClass="table.m table-hover table-bordered ">
                                    <Columns>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:label ID="lblid_Product" runat="server" Height="30px" Width="30px" text='<%# Eval("id_Product") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Label ID="lblProductGeneral" runat="server" Text='<%# Eval("cProductName") %>' Width="200"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>                                                        
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("url") %>' Height="30" Width="30" />
                                            </ItemTemplate>
                                        </asp:TemplateField>                                    
                                        <asp:TemplateField HeaderText="Need">
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkNeedGeneral" runat="server" Checked='<%# Convert.ToBoolean(Eval("bNeed")) %>' AutoPostBack="true" OnCheckedChanged="chkNeedGeneral_CheckedChanged" />                                                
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
                                <asp:Label runat="server" ID="GridViewBrushCleaningCaption" Text="Brush Cleaning Supplies" CssClass="text-secondary"></asp:Label>
                                <asp:GridView ID="GridViewBrushCleaning" runat="server" AutoGenerateColumns="False" DataKeyNames="id_Product"  ShowFooter="True" CssClass="table.m table-hover table-bordered ">
                                    <Columns>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:label ID="lblid_Product" runat="server" Height="30px" Width="30px" text='<%# Eval("id_Product") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Label ID="lblProductBrushCleaning" runat="server" Text='<%# Eval("cProductName") %>' Width="200"></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>                                                        
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("url") %>' Height="30" Width="30" />
                                            </ItemTemplate>
                                        </asp:TemplateField>                                    
                                        <asp:TemplateField HeaderText="Need">
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkNeedBrushCleaning" runat="server" Checked='<%# Convert.ToBoolean(Eval("bNeed")) %>' AutoPostBack="true" OnCheckedChanged="chkNeedBrushCleaning_CheckedChanged"/>                                                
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
                                <asp:Label runat="server" ID="GridViewEaselsCaption" Text="Easels" CssClass="text-secondary"></asp:Label>    
                                 <asp:GridView ID="GridViewEasels" runat="server" AutoGenerateColumns="False" DataKeyNames="id_Product"  ShowFooter="True" CssClass="table.m table-hover table-bordered ">
                                        <Columns>
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:label ID="lblid_Product" runat="server" Height="30px" Width="30px" text='<%# Eval("id_Product") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblProductEasels" runat="server" Text='<%# Eval("cProductName") %>' Width="200"></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>                                                        
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("url") %>' Height="30" Width="30" />
                                                </ItemTemplate>
                                            </asp:TemplateField>                                    
                                            <asp:TemplateField HeaderText="Need">
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="chkNeedEasels" runat="server" Checked='<%# Convert.ToBoolean(Eval("bNeed")) %>' AutoPostBack="true" OnCheckedChanged="chkNeedEasels_CheckedChanged"/>  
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
                                <asp:Label runat="server" ID="GridViewDrinkwareCaption" Text="Drinkware" CssClass="text-secondary"></asp:Label>
                                    <asp:GridView ID="GridViewDrinkware" runat="server" AutoGenerateColumns="False" DataKeyNames="id_Product"  ShowFooter="True" CssClass="table.m table-hover table-bordered ">
                                        <Columns>
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:label ID="lblid_Product" runat="server" Height="30px" Width="30px" text='<%# Eval("id_Product") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:Label ID="lblProductDrinkware" runat="server" Text='<%# Eval("cProductName") %>' Width="200"></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>                                                        
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("url") %>' Height="30" Width="30" />
                                                </ItemTemplate>
                                            </asp:TemplateField>                                    
                                            <asp:TemplateField HeaderText="Need">
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="chkNeedDrinkware" runat="server" Checked='<%# Convert.ToBoolean(Eval("bNeed")) %>' AutoPostBack="true" OnCheckedChanged="chkNeedDrinkware_CheckedChanged"/>                                                    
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
                            </div>
                        </div>                       
                        <div class="row">
                            <div class="col-lg-6">
                                <asp:Label runat="server" ID="GridViewApparelCaption" Text="Apparel" CssClass="text-secondary"></asp:Label>
                                <asp:GridView ID="GridViewApparel" runat="server"  CssClass="table.m table-hover table-bordered " ShowFooter="True" AutoGenerateColumns="False" DataKeyNames="id_Product" >
                                    <Columns>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:label ID="lblid_Product" runat="server" Height="30px" Width="30px" text='<%# Eval("id_Product") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="cProductName" HeaderText="Product" 
                                            SortExpression="cProductName" />
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                    <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("url") %>' Height="30" Width="30" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Need">
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkNeedApparel" runat="server" Checked='<%# Convert.ToBoolean(Eval("bNeed")) %>' AutoPostBack="true" OnCheckedChanged="chkNeedApparel_CheckedChanged" />                                                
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
                            <div class="col-lg-6">
                                <asp:Label runat="server" ID="GridViewPromotionalCaption" Text="Promotional Items" CssClass="text-secondary"></asp:Label>
                                <asp:GridView ID="GridViewPromotional" runat="server"  CssClass="table.m table-hover table-bordered " ShowFooter="True" AutoGenerateColumns="False" DataKeyNames="id_Product" >
                                    <Columns>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:label ID="lblid_Product" runat="server" Height="30px" Width="30px" text='<%# Eval("id_Product") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="cProductName" HeaderText="Product" 
                                            SortExpression="cProductName" />
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                    <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("url") %>' Height="30" Width="30" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Need">
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkNeedPromotional" runat="server" Checked='<%# Convert.ToBoolean(Eval("bNeed")) %>' AutoPostBack="true" OnCheckedChanged="chkNeedPromotional_CheckedChanged"/>   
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
                                 <asp:Label runat="server" ID="GridViewSoftBrushesCaption" Text="Brushes" CssClass="text-secondary"></asp:Label>    
                                 <asp:GridView ID="GridViewSoftBrushes" runat="server"  CssClass="table.m table-hover table-bordered "  ShowFooter="True" AutoGenerateColumns="False" DataKeyNames="id_Product">
                                    <Columns>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:label ID="lblid_Product" runat="server" Height="30px" Width="30px" text='<%# Eval("id_Product") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="cProductName" HeaderText="Product" 
                                            SortExpression="cProductName" />
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                    <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("url") %>' Height="30" Width="30" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Need">
                                            <ItemTemplate>
                                                <asp:DropDownList ID="ddlNeedSoftBrushes" runat="server" SelectedValue='<%# Eval("ineed") %>' AutoPostBack="true" OnSelectedIndexChanged="ddlNeedSoftBrushes_SelectedIndexChanged">
                                                 <asp:ListItem Selected="True">0</asp:ListItem>
                                                    <asp:ListItem>1</asp:ListItem>
                                                    <asp:ListItem>2</asp:ListItem>
                                                    <asp:ListItem>3</asp:ListItem>
                                                    <asp:ListItem>4</asp:ListItem>
                                                    <asp:ListItem>5</asp:ListItem>
                                                    <asp:ListItem>6</asp:ListItem>
                                                    <asp:ListItem>7</asp:ListItem>   
                                                    <asp:ListItem>8</asp:ListItem>                                                                          
                                                </asp:DropDownList>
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
                        <div class="row">
                            <div class="col-lg-6">
                                <asp:Label runat="server" ID="Label3" Text="Candle Supplies" CssClass="text-secondary"></asp:Label>
                                 <asp:GridView ID="GridViewCandleSupplies" runat="server"  CssClass="table.m table-hover table-bordered " ShowFooter="True" AutoGenerateColumns="False" DataKeyNames="id_Product" >
                                    <Columns>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:label ID="lblid_Product" runat="server" Height="30px" Width="30px" text='<%# Eval("id_Product") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="cProductName" HeaderText="Product" 
                                            SortExpression="cProductName" />
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                    <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("url") %>' Height="30" Width="30" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Need">
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkNeedCandleSupplies" runat="server" Checked='<%# Convert.ToBoolean(Eval("bNeed")) %>' AutoPostBack="true" OnCheckedChanged="chkNeedCandleSupplies_CheckedChanged"/>                                                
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
                            <div class="col-lg-6">
                                <asp:Label runat="server" ID="Label5" Text="Candle Fragance" CssClass="text-secondary"></asp:Label>
                                  <asp:GridView ID="GridViewCandleFragance" runat="server"  CssClass="table.m table-hover table-bordered " ShowFooter="True" AutoGenerateColumns="False" DataKeyNames="id_Product" >
                                    <Columns>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:label ID="lblid_Product" runat="server" Height="30px" Width="30px" text='<%# Eval("id_Product") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:BoundField DataField="cProductName" HeaderText="Product" 
                                            SortExpression="cProductName" />
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                    <asp:Image ID="btnImg" runat="server" ImageUrl='<%# Eval("url") %>' Height="30" Width="30" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Need">
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkNeedCandleFragance" runat="server" Checked='<%# Convert.ToBoolean(Eval("bNeed")) %>' AutoPostBack="true" OnCheckedChanged="chkNeedCandleFragance_CheckedChanged"/>                                                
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
                </ContentTemplate>
            </asp:UpdatePanel>
                        <div class="row">                            
                            <div class="col-lg-12">
                                <br />
                                <asp:Button ID="btnSendNotification" runat="server" Text="Send notification - Inventory Finished" CssClass="btn btn-primary form-control" OnClick="btnSendNotification_Click" />
                            </div>
                        </div>
                    
         </div>
    </div>

    <asp:HiddenField runat="server" ID="hdnRow" />
    <asp:HiddenField runat="server" ID="hdn_id_inventory" />

    <asp:SqlDataSource ID="SqlDataSourceStores" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogStores" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
        </SelectParameters>
    </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSourcePaintings" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="dbo.Spd_ListProductByCategory" SelectCommandType="StoredProcedure">
                    <SelectParameters>
                        <asp:Parameter DefaultValue="9" Name="id_productcategory" Type="Int32" />
                    </SelectParameters>
                </asp:SqlDataSource>
            <asp:SqlDataSource ID="SqlDataSourcePaintingsSaved" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="dbo.Spd_BS_GetInventoryItemsbyDate" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="9" Name="id_productcategory" Type="Int32" />
                    <asp:ControlParameter ControlID="ddlStudio" DefaultValue="" Name="id_studio" PropertyName="SelectedValue" Type="Int32" />                    
                    <asp:ControlParameter ControlID="txtDate" Name="date" PropertyName="Text" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSourceCanvas" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_ListProductByCategory" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="4" Name="id_productcategory" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
            <asp:SqlDataSource ID="SqlDataSourceCanvasSaved" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetInventoryItemsbyDate" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="4" Name="id_productcategory" Type="Int32" />
                    <asp:ControlParameter ControlID="ddlStudio" DefaultValue="" Name="id_studio" PropertyName="SelectedValue" Type="Int32" />                    
                    <asp:ControlParameter ControlID="txtDate" Name="date" PropertyName="Text" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSourceWoodCutOut" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_ListProductByCategory" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="14" Name="id_productcategory" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
            <asp:SqlDataSource ID="SqlDataSourceWoodCutOutSaved" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetInventoryItemsbyDate" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="14" Name="id_productcategory" Type="Int32" />
                    <asp:ControlParameter ControlID="ddlStudio" DefaultValue="" Name="id_studio" PropertyName="SelectedValue" Type="Int32" />                    
                    <asp:ControlParameter ControlID="txtDate" Name="date" PropertyName="Text" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSourcePaper" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_ListProductByCategory" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="10" Name="id_productcategory" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
            <asp:SqlDataSource ID="SqlDataSourcePaperSaved" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetInventoryItemsbyDate" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="10" Name="id_productcategory" Type="Int32" />
                     <asp:ControlParameter ControlID="ddlStudio" DefaultValue="" Name="id_studio" PropertyName="SelectedValue" Type="Int32" />                    
                    <asp:ControlParameter ControlID="txtDate" Name="date" PropertyName="Text" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>
                      
            <asp:SqlDataSource ID="SqlDataSourceDrawing" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_ListProductByCategory" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="6" Name="id_productcategory" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
            <asp:SqlDataSource ID="SqlDataSourceDrawingSaved" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetInventoryItemsbyDate" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="6" Name="id_productcategory" Type="Int32" />
                    <asp:ControlParameter ControlID="ddlStudio" DefaultValue="" Name="id_studio" PropertyName="SelectedValue" Type="Int32" />                    
                    <asp:ControlParameter ControlID="txtDate" Name="date" PropertyName="Text" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>

             <asp:SqlDataSource ID="SqlDataSourceOffice" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_ListProductByCategory" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="16" Name="id_productcategory" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
             <asp:SqlDataSource ID="SqlDataSourceOfficeSaved" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetInventoryItemsbyDate" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="16" Name="id_productcategory" Type="Int32" />
                    <asp:ControlParameter ControlID="ddlStudio" DefaultValue="" Name="id_studio" PropertyName="SelectedValue" Type="Int32" />                    
                    <asp:ControlParameter ControlID="txtDate" Name="date" PropertyName="Text" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>
            
            <asp:SqlDataSource ID="SqlDataSourceGeneral" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_ListProductByCategory" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="15" Name="id_productcategory" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
            <asp:SqlDataSource ID="SqlDataSourceGeneralSaved" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetInventoryItemsbyDate" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="15" Name="id_productcategory" Type="Int32" />
                    <asp:ControlParameter ControlID="ddlStudio" DefaultValue="" Name="id_studio" PropertyName="SelectedValue" Type="Int32" />                    
                    <asp:ControlParameter ControlID="txtDate" Name="date" PropertyName="Text" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>
                      
            <asp:SqlDataSource ID="SqlDataSourceBrushCleaning" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_ListProductByCategory" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="5" Name="id_productcategory" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
            <asp:SqlDataSource ID="SqlDataSourceBrushCleaningSaved" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetInventoryItemsbyDate" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="5" Name="id_productcategory" Type="Int32" />
                    <asp:ControlParameter ControlID="ddlStudio" DefaultValue="" Name="id_studio" PropertyName="SelectedValue" Type="Int32" />                    
                    <asp:ControlParameter ControlID="txtDate" Name="date" PropertyName="Text" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSourceApparel" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_ListProductByCategory" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="1" Name="id_productcategory" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
            <asp:SqlDataSource ID="SqlDataSourceApparelSaved" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetInventoryItemsbyDate" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="1" Name="id_productcategory" Type="Int32" />
                    <asp:ControlParameter ControlID="ddlStudio" DefaultValue="" Name="id_studio" PropertyName="SelectedValue" Type="Int32" />                    
                    <asp:ControlParameter ControlID="txtDate" Name="date" PropertyName="Text" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSourcePromotionalItems" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_ListProductByCategory" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="12" Name="id_productcategory" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
            <asp:SqlDataSource ID="SqlDataSourcePromotionalItemsSaved" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetInventoryItemsbyDate" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="12" Name="id_productcategory" Type="Int32" />
                    <asp:ControlParameter ControlID="ddlStudio" DefaultValue="" Name="id_studio" PropertyName="SelectedValue" Type="Int32" />                    
                    <asp:ControlParameter ControlID="txtDate" Name="date" PropertyName="Text" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>
            
            <asp:SqlDataSource ID="SqlDataSourceDrinkware" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_ListProductByCategory" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="7" Name="id_productcategory" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>
    
            <asp:SqlDataSource ID="SqlDataSourceDrinkwareSaved" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetInventoryItemsbyDate" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="7" Name="id_productcategory" Type="Int32" />
                    <asp:ControlParameter ControlID="ddlStudio" DefaultValue="" Name="id_studio" PropertyName="SelectedValue" Type="Int32" />                    
                    <asp:ControlParameter ControlID="txtDate" Name="date" PropertyName="Text" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSourceEasels" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_ListProductByCategory" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="8" Name="id_productcategory" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSourceEaselsSaved" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetInventoryItemsbyDate" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="8" Name="id_productcategory" Type="Int32" />
                    <asp:ControlParameter ControlID="ddlStudio" DefaultValue="" Name="id_studio" PropertyName="SelectedValue" Type="Int32" />                    
                    <asp:ControlParameter ControlID="txtDate" Name="date" PropertyName="Text" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>
           
            <asp:SqlDataSource ID="SqlDataSourceSoftBrushes" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_ListProductByCategory" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="2" Name="id_productcategory" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSourceSoftBrushesSaved" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetInventoryItemsbyDate" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="2" Name="id_productcategory" Type="Int32" />
                    <asp:ControlParameter ControlID="ddlStudio" DefaultValue="" Name="id_studio" PropertyName="SelectedValue" Type="Int32" />                    
                    <asp:ControlParameter ControlID="txtDate" Name="date" PropertyName="Text" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSourceCandleSupplies" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_ListProductByCategory" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="27" Name="id_productcategory" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSourceCandleSuppliesSaved" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetInventoryItemsbyDate" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="27" Name="id_productcategory" Type="Int32" />
                    <asp:ControlParameter ControlID="ddlStudio" DefaultValue="" Name="id_studio" PropertyName="SelectedValue" Type="Int32" />                    
                    <asp:ControlParameter ControlID="txtDate" Name="date" PropertyName="Text" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSourceCandleFragance" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_ListProductByCategory" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="28" Name="id_productcategory" Type="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSourceCandleFraganceSaved" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetInventoryItemsbyDate" SelectCommandType="StoredProcedure">
                <SelectParameters>
                    <asp:Parameter DefaultValue="28" Name="id_productcategory" Type="Int32" />
                    <asp:ControlParameter ControlID="ddlStudio" DefaultValue="" Name="id_studio" PropertyName="SelectedValue" Type="Int32" />                    
                    <asp:ControlParameter ControlID="txtDate" Name="date" PropertyName="Text" Type="String" />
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
        <div class="modal-dialog modal-sm">            
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title text-primary">Message</h4>
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                </div>
                <div class="modal-body">                      
                    <asp:Label ID="lblMsgContinue" runat="server" Text=""></asp:Label>
                </div>
                <div class="modal-footer">   
                    <asp:Button ID="cmdConfirmContinue" runat="server" Text="Continue" CssClass="btn btn-primary" OnClick="cmdConfirmContinue_Click"  UseSubmitBehavior="false" />
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div> 
</asp:Content>
