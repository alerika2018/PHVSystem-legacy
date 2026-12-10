<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="historypaintingsreview.aspx.cs" Inherits="PHVManagement.historypaintingsreview" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">            
            <div class="form-group row ">                                       
                <div class="col-lg-1">
                    <asp:Label ID="Label1" runat="server" Text="Artist" CssClass="text-primary" for="ddlArtist"></asp:Label>
                </div>
                <div class="col-lg-3">
                    <asp:DropDownList ID="ddlArtist" runat="server" AppendDataBoundItems="true" DataSourceID="SqlDataSourceArtist" DataTextField="cnameartist" DataValueField="id_artist" CssClass="form-control">
                        <asp:ListItem Value="0">Select</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="col-lg-1">
                    <asp:Label ID="Label2" runat="server" Text="Studio" CssClass="text-primary"></asp:Label>
                </div>
                <div class="col-lg-2">
                    <asp:DropDownList ID="ddlStudio" runat="server" AppendDataBoundItems="True" DataSourceID="SqlDataSourceStores" DataTextField="cname" DataValueField="id_store" CssClass="form-control" >
                        <asp:ListItem Value="0">Select</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="col-lg-2">
                    <asp:CheckBox ID="chkChecked" runat="server" Text="Show Classes Already Reviewed" CssClass="text-primary"/>
                </div>
                <div class="col-lg-3">
                    <asp:Button ID="cmdSearch" runat="server" Text="Search" CssClass="btn btn-primary form-control" OnClick="cmdSearch_Click" UseSubmitBehavior="false" />
                </div>
            </div>
            <div class="table-responsive" style="min-height: 250px">                        
                <asp:Label ID="lblCount" runat="server" Text=""></asp:Label>
                                    <asp:GridView ID="GridViewRv" runat="server" CssClass="table.m table-hover table-bordered" ShowFooter="true"  AutoGenerateColumns="False" DataKeyNames="ID" OnRowCommand="GridViewRv_RowCommand">
                                        <Columns>
                                            <%--<asp:BoundField DataField="ID" HeaderText="ID" InsertVisible="False" ReadOnly="True" SortExpression="ID" />--%>
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:HiddenField ID="hdnID" runat="server" Value='<%# Bind("ID") %>' ></asp:HiddenField>
                                                    <asp:Label ID="lblStore" runat="server" Text='<%# Bind("Store") %>' ></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>                                            
                                            <asp:BoundField DataField="Artist" HeaderText="Artist" SortExpression="Artist" />
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:LinkButton runat="server" ID="lnkPainting" Text='<%# Bind("Painting") %>' OnClick="lnkPainting_Click"></asp:LinkButton>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <%--<asp:BoundField DataField="Painting" HeaderText="Painting" SortExpression="Painting" />--%>
                                            <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="True" SortExpression="Date" />
                                            <asp:BoundField DataField="Time" HeaderText="Time" ReadOnly="True" SortExpression="Time" />
                                            <asp:BoundField DataField="Type class" HeaderText="Type class" SortExpression="Type class" />
                                             <asp:TemplateField HeaderText="PS">
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="chkPreSketch" runat="server" Checked='<%# Bind("bpresketch") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>                                            
                                            <asp:TemplateField HeaderText="PP">
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="chkPrePaint" runat="server" Checked='<%# Bind("bprepaint") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Assistant">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlAsistant" runat="server" Width="90px" AppendDataBoundItems="True" DataSourceID="SqlDataSourceAsistants" DataTextField="cnameartist" DataValueField="id_artist" SelectedValue='<%# Bind("id_artistAsistant") %>' Font-Size="Small">
                                                        <asp:ListItem Value="0">...</asp:ListItem>
                                                    </asp:DropDownList><br />
                                                    <asp:DropDownList ID="ddlAsistant2" runat="server" Width="90px" AppendDataBoundItems="True" DataSourceID="SqlDataSourceAsistants" DataTextField="cnameartist" DataValueField="id_artist" SelectedValue='<%# Bind("id_artistAsistant2") %>' Font-Size="Small">
                                                        <asp:ListItem Value="0">...</asp:ListItem>
                                                    </asp:DropDownList><br />
                                                    <asp:DropDownList ID="ddlAsistant3" runat="server" Width="90px" AppendDataBoundItems="True" DataSourceID="SqlDataSourceAsistants" DataTextField="cnameartist" DataValueField="id_artist" SelectedValue='<%# Bind("id_artistAsistant3") %>' Font-Size="Small">
                                                        <asp:ListItem Value="0">...</asp:ListItem>
                                                    </asp:DropDownList><br />
                                                    <asp:DropDownList ID="ddlAsistant4" runat="server" Width="90px" AppendDataBoundItems="True" DataSourceID="SqlDataSourceAsistants" DataTextField="cnameartist" DataValueField="id_artist" SelectedValue='<%# Bind("id_artistAsistant4") %>' Font-Size="Small">
                                                        <asp:ListItem Value="0">...</asp:ListItem>
                                                    </asp:DropDownList>
                                                    <asp:SqlDataSource ID="SqlDataSourceAsistants" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogArtistsExcludeOneID" SelectCommandType="StoredProcedure">
                                                        <SelectParameters>
                                                            <asp:Parameter DefaultValue="0"  Name="Id_Artist" Type="Int32" />
                                                             <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                                        </SelectParameters>
                                                    </asp:SqlDataSource>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="Guests" HeaderText="Guests" SortExpression="Guests" />
                                            <asp:BoundField DataField="Event" HeaderText="Event" SortExpression="Event" />
                                            <asp:TemplateField HeaderText="Image">
                                                <ItemTemplate>
                                                    <button type="button" id="cmdImgRV" style="background-color:transparent; border-color:transparent;"  onserverclick="image_Click"  runat="server"  UseSubmitBehavior="false">                                                     
                                                        <asp:Image ID="imgPic" runat="server" ImageUrl='<%# Eval("cPhotoPathWaterMark") %>' Width="60px" Height="60px"  />
                                                    </button>                                                                                                                            
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="Painted?" HeaderText="Painted?" ReadOnly="True" SortExpression="Painted?" />
                                            <asp:BoundField DataField="Location" HeaderText="Location" ReadOnly="True" SortExpression="Location" />
                                            <asp:TemplateField HeaderText="Notes">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtNotes" runat="server" Height="54px" Text='<%# Bind("Notes") %>' TextMode="MultiLine" Width="95px"></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>                                                     
                                            <asp:TemplateField HeaderText="">
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="chkMarked" runat="server" />
                                                </ItemTemplate>
                                                <FooterTemplate>
                                                    <asp:Button ID="cmdReviewedMarked" runat="server" onclick="cmdReviewedMarked_Click" Text="OK" UseSubmitBehavior="false"  CssClass="btn btn-secondary btn-sm"/>                                    
                                                </FooterTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="">
                                                <ItemTemplate>                                                    
                                                    <asp:Button ID="cmdDelete" runat="server" Text="Delete" CssClass="btn btn-danger btn-sm" OnClick="cmdDelete_Click" UseSubmitBehavior="false"   />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="">
                                                <ItemTemplate>                                                    
                                                    <asp:Button ID="btnEdit" runat="server" Text="Edit" CssClass="btn btn-primary btn-sm" OnClick="btnEdit_Click" UseSubmitBehavior="false" />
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
                                   
                                    <asp:GridView ID="GVAlreadyReviewed" runat="server" CssClass="table.m table-hover table-bordered"  AutoGenerateColumns="False" DataKeyNames="ID" OnRowCommand="GVAlreadyReviewed_RowCommand">
                                        <Columns>
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:HiddenField ID="hdnID" runat="server" Value='<%# Bind("ID") %>' ></asp:HiddenField>
                                                    <asp:Label ID="lblStore" runat="server" Text='<%# Bind("Store") %>' ></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="Artist" HeaderText="Artist" SortExpression="Artist" />
                                            <asp:BoundField DataField="Painting" HeaderText="Painting" SortExpression="Painting" />
                                            <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="True" SortExpression="Date" />
                                            <asp:BoundField DataField="Time" HeaderText="Time" ReadOnly="True" SortExpression="Time" />
                                            <asp:BoundField DataField="Type class" HeaderText="Type class" SortExpression="Type class" />
                                            <asp:TemplateField HeaderText="PS">
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="chkPreSketch" runat="server" Checked='<%# Bind("bpresketch") %>' Enabled="false" />
                                                </ItemTemplate>
                                            </asp:TemplateField>                                            
                                            <asp:TemplateField HeaderText="PP">
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="chkPrePaint" runat="server" Checked='<%# Bind("bprepaint") %>' Enabled="false"  />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Assistant">
                                                <ItemTemplate>
                                                    <asp:Label ID="Label2" runat="server" Text='<%# Bind("Assistant1") %>'></asp:Label><br />
                                                   <asp:Label ID="Label3" runat="server" Text='<%# Bind("Assistant2") %>'></asp:Label><br />
                                                   <asp:Label ID="Label4" runat="server" Text='<%# Bind("Assistant3") %>'></asp:Label><br />
                                                   <asp:Label ID="Label5" runat="server" Text='<%# Bind("Assistant4") %>'></asp:Label>                                   
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="Guests" HeaderText="Guests" SortExpression="Guests" />
                                            <asp:BoundField DataField="Event" HeaderText="Event" SortExpression="Event" />
                                            <asp:TemplateField HeaderText="">
                                                <ItemTemplate>                                                    
                                                    <button type="button" id="cmdImgRV" style="background-color:transparent; border-color:transparent;"  onserverclick="img_Click"  runat="server"  UseSubmitBehavior="false">                                                     
                                                        <asp:Image ID="imgPic" runat="server" ImageUrl='<%# Eval("cPhotoPathWaterMark") %>' Width="42px" Height="46px"  />
                                                    </button>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="Painted?" HeaderText="Painted?" ReadOnly="True" SortExpression="Painted?" />
                                            <asp:BoundField DataField="Location" HeaderText="Location" ReadOnly="True" SortExpression="Location" />
                                            <asp:TemplateField HeaderText="Notes">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtNotes" runat="server" Height="54px" Text='<%# Bind("Notes") %>' TextMode="MultiLine" Width="95px"></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>                         
                                            <asp:TemplateField HeaderText="">
                                                <ItemTemplate>                                                    
                                                    <asp:Button ID="cmdDeleteReviewed" runat="server" Text="Delete" CssClass="btn btn-danger btn-sm" OnClick="cmdDeleteReviewed_Click" UseSubmitBehavior="false" />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="">
                                                <ItemTemplate>
                                                    <asp:Button ID="cmdUndo" runat="server" Text="Undo" CssClass="btn btn-warning btn-sm" ToolTip="unReview" OnClick="cmdUndo_Click" UseSubmitBehavior="false" />                                                    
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
    </div>
                          <div id="modal_painting" class="modal fade">
                            <div class="modal-dialog modal-sm">            
                                <div class="modal-content">
                                    <div class="modal-header">                                        
                                        <button type="button" class="close" data-dismiss="modal">&times;</button>
                                    </div>
                                    <div class="modal-body">                      
                                        <asp:Image ID="Image1" runat="server"  CssClass="img-fluid max-width: 100% height: auto " />
                                    </div>   
                                 </div>
                            </div>
                          </div> 
                          <div id="modal_continue" class="modal fade" data-backdrop="static" data-keyboard="false" >
                            <div class="modal-dialog modal-sm">            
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
                                        <asp:Button ID="cmdConfirmContinue" runat="server" Text="Continue" CssClass="btn btn-primary" OnClick="cmdConfirmContinue_Click"  UseSubmitBehavior="false" />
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
                        <div id="modal_Surfaces" class="modal fade">
                            <div class="modal-dialog modal-sm">            
                                <div class="modal-content">
                                    <div class="modal-header">                                        
                                        <small><asp:Label Text="Surfaces" runat="server" CssClass="text-primary"></asp:Label></small>
                                        <button type="button" class="close" data-dismiss="modal">&times;</button>
                                    </div>
                                    <div class="modal-body">   
                                        <div class="container">
                                        <asp:GridView ID="GridViewSurfaces" runat="server" CssClass="table.m table-hover table-bordered"  AutoGenerateColumns="False" ShowHeader="false" DataSourceID="SqlDataSourceSurfacesByClass" ShowFooter="true" >
                                            <Columns>                                           
                                                <asp:BoundField DataField="Surface" HeaderText="Surface" ReadOnly="True" SortExpression="Surface" />                                                
                                                <asp:TemplateField>
                                                    <ItemTemplate>
                                                        <asp:TextBox runat="server" ID="txtUsed" Text='<%# Bind("Used") %>' Type="number" min="0" step="1" pattern="[0-9]" title="Numbers only" required="required" ></asp:TextBox>                                                        
                                                    </ItemTemplate>
                                                    <FooterTemplate>
                                                        
                                                        <asp:Label ID="lblMsgSurface" runat="server" Text=""></asp:Label>
                                                        <asp:Button ID="cmdUpdateSurfaces" runat="server" Text="Update" OnClick="cmdUpdateSurfaces_Click" UseSubmitBehavior="false" CssClass="btn btn-danger btn-sm" ToolTip="Update"/>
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
            <asp:UpdatePanel runat="server" ID="updatePanelTop" UpdateMode="Conditional" ChildrenAsTriggers="True">
                <ContentTemplate>
                          <div id="modal_Edit" class="modal fade" data-backdrop="static" data-keyboard="false" >
                            <div class="modal-dialog modal-lg">            
                                <div class="modal-content">
                                        <div class="modal-header">
                                            <h4 class="modal-title text-primary">Edit Class</h4>
                                            <button type="button" class="close" data-dismiss="modal">&times;</button>
                                        </div>
                                        <div class="modal-body">
                                            <div class="row">
                                                <div class="col-lg-7">
                                                    <div class="form-group row">
                                                        <div class="col-lg-3">
                                                            <asp:HiddenField ID="hdn_id" runat="server" />   
                                                            <asp:HiddenField ID="hdn_id_artist" runat="server" />     
                                                            <asp:Label ID="Label7" runat="server" CssClass="text-primary" Text="Artist"></asp:Label>
                                                        </div>
                                                        <div class="col-lg-9">
                                                            <asp:TextBox ID="txtArtist" runat="server" CssClass="form-control" ReadOnly="true" ></asp:TextBox>
                                                            <%--<asp:Label ID="lblArtistEdit" runat="server" CssClass="form-control" Text=""></asp:Label>--%>
                                                        </div>
                                                    </div>
                                                    <div class="form-group row">  
                                                        <div class="col-lg-3">
                                                            <asp:Label ID="Label6" runat="server" CssClass="text-primary" Text="Studio"></asp:Label>
                                                        </div>
                                                        <div class="col-lg-9">    
                                                            <asp:UpdatePanel runat="server">
	                                                            <ContentTemplate>
                                                                    <asp:DropDownList ID="ddlStudioEdit" runat="server" CssClass="form-control"   AppendDataBoundItems="True" DataSourceID="SqlDataSourceStores" DataTextField="cname" DataValueField="id_store" AutoPostBack="True" OnSelectedIndexChanged="ddlStudioEdit_SelectedIndexChanged" required="required">
                                                                        <asp:ListItem Value="">Select</asp:ListItem>
                                                                    </asp:DropDownList>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                    </div>                                            
                                                    <div class="form-group row">
                                                        <div class="col-lg-3">
                                                            <asp:Label ID="Label15" runat="server" CssClass="text-primary" Text="Type Class"></asp:Label>
                                                        </div>
                                                        <div class="col-lg-9"> 
                                                            <asp:UpdatePanel runat="server">
	                                                            <ContentTemplate>
                                                                    <asp:DropDownList ID="ddlClassType" runat="server" CssClass="form-control"   AutoPostBack="true" OnSelectedIndexChanged="ddlClassType_SelectedIndexChanged" required="required">
                                                                        <asp:ListItem Value="" Text="select"></asp:ListItem>
                                                                        <asp:ListItem Value="1" Text="1.5 hours"></asp:ListItem>
                                                                        <asp:ListItem Value="2" Text="2 hours"></asp:ListItem>
                                                                        <asp:ListItem Value="3" Text="3 hours"></asp:ListItem>
                                                                    </asp:DropDownList>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                    </div>
                                                    <div class="form-group row">
                                                        <div class="col-lg-3">
                                                            <asp:Label ID="Label8" runat="server" CssClass="text-primary" Text="Painting"></asp:Label>
                                                        </div>
                                                        <div class="col-lg-9">
                                                            <asp:UpdatePanel runat="server">
	                                                            <ContentTemplate>
                                                                    <asp:DropDownList ID="ddlPaintings" runat="server"  CssClass="form-control"  AppendDataBoundItems="true" DataSourceID="SqlDataSourcePaintings" DataTextField="cpainting" DataValueField="id_painting" AutoPostBack="true" OnSelectedIndexChanged="ddlPaintings_SelectedIndexChanged" required="required"> </asp:DropDownList>
                                                                    <asp:SqlDataSource ID="SqlDataSourcePaintings" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogPaintings" SelectCommandType="StoredProcedure">
                                                                        <SelectParameters>
                                                                            <asp:ControlParameter ControlID="ddlClassType" DefaultValue="0" Name="id_typeClass" PropertyName="SelectedValue" Type="Int32" />
                                                                        </SelectParameters>
                                                                    </asp:SqlDataSource>
                                                                </ContentTemplate>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                    </div>
                                                    <div class="form-group row">
                                                        <div class="col-lg-3">
                                                            <asp:Label ID="Label9" runat="server" CssClass="text-primary" Text="Date"></asp:Label>
                                                        </div>
                                                        <div class="col-lg-9">
                                                            <div class="row">
                                                                <div class="col-lg-9" runat="server" id="divDate" >
                                                                    <asp:textbox runat="server"  id="txtDate" type="date"  CssClass="form-control" required="required" placeholder="__/__/____" pattern="(0[1-9]|1[012])[- /.](0[1-9]|[12][0-9]|3[01])[- /.](19|20)\d\d" title="use format mm/dd/yyyy"></asp:textbox> 
                                                                    <%--<asp:textbox runat="server"  id="txtDate" TextMode="Date"  CssClass="form-control" placeholder="__/__/____" pattern="(0[1-9]|1[012])[- /.](0[1-9]|[12][0-9]|3[01])[- /.](19|20)\d\d" title="use format mm/dd/yyyy" required="required"></asp:textbox> --%>
                                                                    <asp:TextBox ID="hdnDateExtender" runat="server" Visible="false"></asp:TextBox>
                                                                </div>
                                                                <div class="col-lg-2" runat="server" id="divDateButton">
                                                                    <asp:ImageButton ID="imgDate"  runat="server" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="20px" Height="20px" />
                                                                    <ajaxToolkit:CalendarExtender ID="CalendarExtender1" runat="server" TargetControlID="txtdate" PopupButtonID="imgDate" PopupPosition="BottomRight" Format="MM/dd/yyyy" />
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="form-group row">
                                                        <div class="col-lg-3">
                                                            <asp:Label ID="Label10" runat="server" CssClass="text-primary" Text="Time"></asp:Label>
                                                        </div>
                                                        <div class="col-lg-9">
                                                            <asp:DropDownList ID="ddlHour" runat="server" CssClass="form-control"  required="required" >
                                                                    <asp:ListItem Selected="True" Value="">Select</asp:ListItem>
                                                                    <asp:ListItem Value="9:00AM">9:00 AM</asp:ListItem>                                    
                                                                    <asp:ListItem Value="9:30AM">9:30 AM</asp:ListItem>
                                                                    <asp:ListItem Value="10:00AM">10:00 AM</asp:ListItem>
                                                                    <asp:ListItem Value="10:30AM">10:30 AM</asp:ListItem>
                                                                    <asp:ListItem Value="11:00AM">11:00 AM</asp:ListItem>
                                                                    <asp:ListItem Value="11:30AM">11:30 AM</asp:ListItem>
                                                                    <asp:ListItem Value="12:00PM">12:00 PM</asp:ListItem>
                                                                    <asp:ListItem Value="12:30PM">12:30 PM</asp:ListItem>
                                                                    <asp:ListItem Value="1:00PM">1:00 PM</asp:ListItem>
                                                                    <asp:ListItem Value="1:30PM">1:30 PM</asp:ListItem>
                                                                    <asp:ListItem Value="2:00PM">2:00 PM</asp:ListItem>
                                                                    <asp:ListItem Value="2:30PM">2:30 PM</asp:ListItem>
                                                                    <asp:ListItem Value="3:00PM">3:00 PM</asp:ListItem>
                                                                    <asp:ListItem Value="3:30PM">3:30 PM</asp:ListItem>
                                                                    <asp:ListItem Value="4:00PM">4:00 PM</asp:ListItem>
                                                                    <asp:ListItem Value="4:30PM">4:30 PM</asp:ListItem>
                                                                    <asp:ListItem Value="5:00PM">5:00 PM</asp:ListItem>
                                                                    <asp:ListItem Value="5:30PM">5:30 PM</asp:ListItem>
                                                                    <asp:ListItem Value="6:00PM">6:00 PM</asp:ListItem>
                                                                    <asp:ListItem Value="6:30PM">6:30 PM</asp:ListItem>
                                                                    <asp:ListItem Value="7:00PM">7:00 PM</asp:ListItem>
                                                                    <asp:ListItem Value="7:30PM">7:30 PM</asp:ListItem>
                                                                    <asp:ListItem Value="8:00PM">8:00 PM</asp:ListItem>
                                                                    <asp:ListItem Value="8:30PM">8:30 PM</asp:ListItem>
                                                                    <asp:ListItem Value="9:00PM">9:00 PM</asp:ListItem>
                                                                    <asp:ListItem Value="9:30PM">9:30 PM</asp:ListItem>
                                                                    <asp:ListItem Value="10:00PM">10:00 PM</asp:ListItem>
                                                                    <asp:ListItem Value="10:30PM">10:30 PM</asp:ListItem>
                                                                    <asp:ListItem Value="11:00PM">11:00 PM</asp:ListItem>
                                                                    <asp:ListItem Value="11:30PM">11:30 PM</asp:ListItem>
                                                                    <asp:ListItem Value="12:00AM">12:00 AM</asp:ListItem>
                                                                </asp:DropDownList> 
                                                        </div>
                                                    </div>
                                                    <div class="form-group row">
                                                        <div class="col-lg-3">
                                                            <asp:Label ID="Label11" runat="server" CssClass="text-primary" Text="Type Event"></asp:Label>
                                                        </div>
                                                        <div class="col-lg-9">
                                                            <asp:DropDownList ID="ddlTypeEvent" runat="server" CssClass="form-control"  AppendDataBoundItems="True" required="required">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="1">Regular Party</asp:ListItem>
                                                                <asp:ListItem Value="2">Private Party</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </div>
                                                    </div>
                                                    <div class="form-group row">
                                                        <div class="col-lg-3">
                                                            <asp:Label ID="Label12" runat="server" CssClass="text-primary" Text="Guests"></asp:Label>
                                                        </div>
                                                        <div class="col-lg-9">
                                                            <asp:TextBox id="txtGuests" runat="server" class="form-control"  type="number"  min="0" step="1" pattern="[0-9]" title="Numbers only" required="required" ></asp:TextBox>
                                                        </div>
                                                    </div>
                                                    <div class="form-group row">
                                                        <div class="col-lg-3">
                                                            <asp:Label ID="Label13" runat="server" CssClass="text-primary" Text="Offsite Arrival Time"></asp:Label>
                                                        </div>
                                                        <div class="col-lg-9">
                                                            <asp:DropDownList ID="ddlArrivalTime" runat="server" CssClass="form-control">
                                                                        <asp:ListItem Selected="True" Value="0">Select</asp:ListItem>
                                                                        <asp:ListItem Value="6:00AM">6:00 AM</asp:ListItem>
                                                                        <asp:ListItem Value="6:30AM">6:30 AM</asp:ListItem>
                                                                        <asp:ListItem Value="7:00AM">7:00 AM</asp:ListItem>
                                                                        <asp:ListItem Value="7:30AM">7:30 AM</asp:ListItem>
                                                                        <asp:ListItem Value="8:00AM">8:00 AM</asp:ListItem>
                                                                        <asp:ListItem Value="8:30AM">8:30 AM</asp:ListItem>
                                                                        <asp:ListItem Value="9:00AM">9:00 AM</asp:ListItem>
                                                                        <asp:ListItem Value="9:30AM">9:30 AM</asp:ListItem>
                                                                        <asp:ListItem Value="10:00AM">10:00 AM</asp:ListItem>
                                                                        <asp:ListItem Value="10:30AM">10:30 AM</asp:ListItem>
                                                                        <asp:ListItem Value="11:00AM">11:00 AM</asp:ListItem>
                                                                        <asp:ListItem Value="11:30AM">11:30 AM</asp:ListItem>
                                                                        <asp:ListItem Value="12:00PM">12:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="12:30PM">12:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="1:00PM">1:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="1:30PM">1:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="2:00PM">2:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="2:30PM">2:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="3:00PM">3:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="3:30PM">3:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="4:00PM">4:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="4:30PM">4:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="5:00PM">5:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="5:30PM">5:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="6:00PM">6:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="6:30PM">6:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="7:00PM">7:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="7:30PM">7:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="8:00PM">8:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="8:30PM">8:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="9:00PM">9:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="9:30PM">9:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="10:00PM">10:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="10:30PM">10:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="11:00PM">11:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="11:30PM">11:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="12:00AM">12:00 AM</asp:ListItem>
                                                                    </asp:DropDownList>
                                                        </div>
                                                    </div>
                                                    <div class="form-group row">
                                                        <div class="col-lg-3">
                                                            <asp:Label ID="Label14" runat="server" CssClass="text-primary" Text="Offsite Returning Time"></asp:Label>
                                                        </div>
                                                        <div class="col-lg-9">
                                                            <asp:DropDownList ID="ddlReturningTime" runat="server" CssClass="form-control">
                                                                        <asp:ListItem Selected="True" Value="0">Select</asp:ListItem>                                    
                                                                        <asp:ListItem Value="6:30AM">6:30 AM</asp:ListItem>
                                                                        <asp:ListItem Value="7:00AM">7:00 AM</asp:ListItem>
                                                                        <asp:ListItem Value="7:30AM">7:30 AM</asp:ListItem>
                                                                        <asp:ListItem Value="8:00AM">8:00 AM</asp:ListItem>
                                                                        <asp:ListItem Value="8:30AM">8:30 AM</asp:ListItem>
                                                                        <asp:ListItem Value="9:00AM">9:00 AM</asp:ListItem>                                    
                                                                        <asp:ListItem Value="9:30AM">9:30 AM</asp:ListItem>
                                                                        <asp:ListItem Value="10:00AM">10:00 AM</asp:ListItem>
                                                                        <asp:ListItem Value="10:30AM">10:30 AM</asp:ListItem>
                                                                        <asp:ListItem Value="11:00AM">11:00 AM</asp:ListItem>
                                                                        <asp:ListItem Value="11:30AM">11:30 AM</asp:ListItem>
                                                                        <asp:ListItem Value="12:00PM">12:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="12:30PM">12:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="1:00PM">1:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="1:30PM">1:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="2:00PM">2:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="2:30PM">2:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="3:00PM">3:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="3:30PM">3:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="4:00PM">4:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="4:30PM">4:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="5:00PM">5:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="5:30PM">5:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="6:00PM">6:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="6:30PM">6:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="7:00PM">7:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="7:30PM">7:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="8:00PM">8:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="8:30PM">8:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="9:00PM">9:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="9:30PM">9:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="10:00PM">10:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="10:30PM">10:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="11:00PM">11:00 PM</asp:ListItem>
                                                                        <asp:ListItem Value="11:30PM">11:30 PM</asp:ListItem>
                                                                        <asp:ListItem Value="12:00AM">12:00 AM</asp:ListItem>
                                                                        <asp:ListItem Value="1:00AM">1:00 AM</asp:ListItem>
                                                                        <asp:ListItem Value="2:00AM">2:00 AM</asp:ListItem>
                                                                        <asp:ListItem Value="3:00AM">3:00 AM</asp:ListItem>
                                                                    </asp:DropDownList>
                                                        </div>
                                                    </div>
                                                    
                                                </div>
                                                <div class="col-lg-5 text-center">
                                                <asp:UpdatePanel runat="server">
	                                                    <ContentTemplate>   
                                                                <div class="form-group row">
                                                                    <div class="row text-center">
                                                                     <asp:Panel ID="PanelSurfaces" runat="server" Visible="true">
                                                                        <div class="card"  >
                                                                            <div class="card-header card-secondary" style="height:32px;">
                                                                                <h5 class="text-primary">Distribution of surfaces </h5>
                                                                            </div>
                                                                            <div class="card-body">
                                                                                
                                                                                    <asp:GridView ID="GridView1" runat="server" CssClass="table.m table-hover table-bordered  " DataSourceID="SqlDataSourceSurfaces" AutoGenerateColumns="False">
                                                                                        <Columns>
                                                                                            <asp:TemplateField HeaderText="Surfaces">
                                                                                                <ItemTemplate >
                                                                                                    <asp:HiddenField runat="server" ID="hdnID" Value='<%# Eval("id_surface") %>' />
                                                                                                    <asp:Label runat="server" ID="lblSurface" Text='<%# Eval("cSurface") %>'></asp:Label>
                                                                                                </ItemTemplate>
                                                                                            </asp:TemplateField> 
                                                                                            <asp:TemplateField HeaderText="# of Guests">
                                                                                                <ItemTemplate>                                                                                                
                                                                                                    <asp:TextBox id="txtSurface" runat="server" type="number" Width="80px" Class="form-control" value="0"  min="0" step="1"  title="Numbers only" required="required" />                                                                            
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
                                                                                    <asp:SqlDataSource ID="SqlDataSourceSurfaces" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogSurfacesByCategory" SelectCommandType="StoredProcedure">
                                                                                        <SelectParameters>
                                                                                            <asp:ControlParameter ControlID="ddlPaintings" DefaultValue="0" Name="id_painting" PropertyName="SelectedValue" Type="Int32" />
                                                                                        </SelectParameters>
                                                                                    </asp:SqlDataSource>
                                                                               
                                                                            </div>
                                                                        </div>
                                                                    </asp:Panel>
                                                                    </div>
                                                                 </div><br />
                                                                 <div class="row text-center">
                                                                    <asp:Image ID="img" runat="server" class="img-fluid" />
                                                                 </div>
                                                                 
                                                                 <div class="row text-center">
                                                                    <asp:Label ID="lblMsgStatic" runat="server" CssClass="texte-danger"></asp:Label><br />
                                                                    <asp:Label ID="lblMsg2" runat="server"></asp:Label><br />
                                                                    <asp:Label ID="lblMsg3" runat="server"></asp:Label>                                                                                                                
                                                                 </div>       
                                                                <br />
                                                                <div class="row text-center">
                                                                    <div class="col">                                                                  
                                                                        <asp:Button ID="cmdUpdate" runat="server" Text="Update" UseSubmitBehavior="true" OnClick="cmdUpdate_Click" CssClass="btn btn-primary btn-sm"  />                                                            
                                                                    </div>
                                                                    <div class="col">
                                                                        <asp:Button ID="btnClose" runat="server" Text="Close" OnClick="btnClose_Click" CssClass="btn btn-secondary btn-sm" />                                                      
                                                                    </div>
                                                                </div>
                                                            
                                                    </ContentTemplate>  
                                                     <Triggers>    
                                                         <asp:PostBackTrigger ControlID="btnClose" />
                                                         <asp:PostBackTrigger ControlID="cmdUpdate" />
                                                     </Triggers>
                                                </asp:UpdatePanel>
                                                </div>
                                            </div>
                                        </div>
                                    
                                </div>
                            </div>        
                         </div>
                </ContentTemplate>
            </asp:UpdatePanel>
                        <asp:HiddenField ID="hdnRow" runat="server" />
                        <asp:HiddenField ID="hdn_id_PaintingByArtist" runat="server" />
                         <asp:SqlDataSource ID="SqlDataSourceRv" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetListOfClassesToBeReviewed" SelectCommandType="StoredProcedure">
                            <SelectParameters>
                                <asp:ControlParameter ControlID="ddlArtist" Name="id_artist" PropertyName="SelectedValue" Type="Int32" />
                                <asp:ControlParameter ControlID="ddlStudio" Name="id_store" PropertyName="SelectedValue" Type="Int32" />
                                <asp:ControlParameter ControlID="chkChecked" Name="bAccepted" PropertyName="Checked" Type="Int32" />
                                <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                            </SelectParameters>
                        </asp:SqlDataSource>
                        <asp:SqlDataSource ID="SqlDataSourceSurfacesByClass" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetTotalSurfacesByClass" SelectCommandType="StoredProcedure">
                            <SelectParameters>
                                <asp:ControlParameter ControlID="hdn_id_PaintingByArtist" Name="id_PaintingByArtist" PropertyName="Value" Type="Int32" />                                
                            </SelectParameters>
                        </asp:SqlDataSource>
                        <asp:SqlDataSource ID="SqlDataSourceStores" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogStores" SelectCommandType="StoredProcedure">
                            <SelectParameters>
                                <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                            </SelectParameters>
                        </asp:SqlDataSource>
                        <asp:SqlDataSource ID="SqlDataSourceArtist" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogArtist" SelectCommandType="StoredProcedure">                
                            <SelectParameters>
                                <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                            </SelectParameters>
                        </asp:SqlDataSource>
                  
         
</asp:Content>

