<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SavedClasses.aspx.cs" Inherits="PHVManagement.SavedClasses" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">                                 
            <div class="table-responsive">
                <div class="container">
                    <div class="row">
                        <div class="col-lg-12">
                                <asp:Label ID="lblTitle" runat="server" Text="" CssClass="text-primary"></asp:Label>
                                
                                 <asp:GridView ID="GridViewSavedClasses" runat="server" CssClass="table.m table-hover table-bordered " AutoGenerateColumns="False" DataSourceID="SqlDataSourceSavedClasses" DataKeyNames="id_paintingbyartist"><PagerSettings Position="TopAndBottom" />                
                                    <Columns>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Button ID="btnEdit" runat="server" Text="Edit" CssClass="btn btn-info" OnClick="btnEdit_Click" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Painting">
                                            <ItemTemplate>
                                                <asp:HiddenField runat="server" ID="hdnid_paintingbyartist" Value='<%# Eval("id_paintingbyartist") %>' />
                                                <asp:Label runat="server" ID="lblPainting" Text='<%# Eval("Painting") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>                                        
                                        <asp:BoundField DataField="Studio" HeaderText="Studio" SortExpression="Studio" />
                                        <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="True" SortExpression="Date" />
                                        <asp:BoundField DataField="Time" HeaderText="Time" ReadOnly="True" SortExpression="Time" />
                                        <asp:BoundField DataField="Type" HeaderText="Type" SortExpression="Type" />
                                        <asp:BoundField DataField="iguests" HeaderText="Guests" SortExpression="iguests" />
                                        <asp:BoundField DataField="PreSketch" HeaderText="PreSketch" ReadOnly="True" SortExpression="PreSketch" />
                                        <asp:BoundField DataField="PrePaint" HeaderText="PrePaint" ReadOnly="True" SortExpression="PrePaint" />
                                        <asp:BoundField DataField="OffSite" HeaderText="OffSite" ReadOnly="True" SortExpression="OffSite" />
                                        <asp:BoundField DataField="Number" HeaderText="Number" SortExpression="Number" />                                        
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <button type="button" id="cmdImgRV" style="background-color:transparent; border-color:transparent;"  onserverclick="cmdImgRV_ServerClick"  runat="server"  UseSubmitBehavior="false">                                                     
                                                        <asp:Image ID="imgPic" runat="server" ImageUrl='<%# Bind("PhotoPath") %>' Width="42px" Height="46px"  />
                                                </button>  
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField>
                                            <ItemTemplate>
                                                <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="btn btn-danger" OnClick="btnDelete_Click" />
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
                                <asp:SqlDataSource ID="SqlDataSourceSavedClasses" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_ClassesNotReviewedByArtist" SelectCommandType="StoredProcedure">
                                    <SelectParameters>
                                        <asp:SessionParameter Name="id_artist" SessionField="id_ArtistClassesNotReviewed" Type="Int32" />
                                    </SelectParameters>
                                </asp:SqlDataSource>
                                <asp:HiddenField ID="hdnRow" runat="server" />
                                    
                                

                                <div id="modal_Painting" class="modal fade">
                                        <div class="modal-dialog modal-sm">            
                                            <div class="modal-content">
                                                <div class="modal-header">                                        
                                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                </div>
                                                <div class="modal-body text-center">                      
                                                    <asp:Image ID="Image1" runat="server"  CssClass="img-fluid max-width: 100% height: auto " />
                                                </div>   
                                        </div>
                                    </div>
                                 </div> 
                                <asp:UpdatePanel runat="server" ID="updatePanelTop" UpdateMode="Conditional" ChildrenAsTriggers="True">
                                <ContentTemplate>
                                    <div id="modal_Edit" class="modal fade">
                                            <div class="modal-dialog modal-lg">            
                                                <div class="modal-content">
                                                    <div class="modal-header">                                        
                                                        <h4 class="text-primary">Edit class</h4>
                                                        <button type="button" class="close" data-dismiss="modal">&times;</button>
                                                    </div>
                                                    <asp:UpdatePanel ID="updatePanelInside" runat="server">
                                                        <ContentTemplate>
                                                            <div class="modal-body text-center">   
                                                                <asp:HiddenField runat="server" ID="hdnid_paintingbyartist_Edit" />
                                                                <div class="row">
                                                                    <div class="col-md-2">
                                                                        <asp:Label runat="server" Text="Artist" CssClass="text-primary" ></asp:Label>
                                                                        <asp:HiddenField runat="server" ID="hdn_id_artist" />
                                                                    </div>
                                                                    <div class="col-md-4">
                                                                        <asp:Label runat="server" ID="lblArtist" CssClass="form-control text-secondary"></asp:Label>
                                                                    </div>
                                                                    <div class="col-md-2">
                                                                        <asp:Label runat="server" Text="Painting" CssClass="text-primary" ></asp:Label>
                                                                    </div>
                                                                    <div class="col-md-4">
                                                                        <asp:Label runat="server" ID="lblPaintingEdit" CssClass="form-control text-secondary"></asp:Label>
                                                                    </div>
                                                                </div>
                                                                <div class="row">
                                                                    <div class="col-md-2">
                                                                        <asp:Label runat="server" Text="Studio" CssClass="text-primary" ></asp:Label>
                                                                    </div>
                                                                    <div class="col-md-4">
                                                                        <asp:Label runat="server" ID="lblStudio" CssClass="form-control text-secondary"></asp:Label>
                                                                    </div>
                                                                    <div class="col-md-2">
                                                                        <asp:Label runat="server" Text="Type" CssClass="text-primary"></asp:Label>
                                                                    </div>
                                                                    <div class="col-md-4">
                                                                        <asp:Label runat="server" ID="lblType" CssClass="form-control text-secondary"></asp:Label>
                                                                    </div>
                                                                </div>
                                                                <div class="row">
                                                                    <div class="col-md-2">
                                                                        <asp:Label runat="server" Text="PrePaint" CssClass="text-primary"></asp:Label>
                                                                    </div>
                                                                    <div class="col-md-4">
                                                                        <asp:Label runat="server" ID="lblPrepaint" CssClass="form-control text-secondary"></asp:Label>
                                                                    </div>
                                                                    <div class="col-md-2">
                                                                        <asp:Label runat="server" Text="PreSketch" CssClass="text-primary"></asp:Label>
                                                                    </div>
                                                                    <div class="col-md-4">
                                                                        <asp:checkbox runat="server" ID="chkPreSketch" CssClass="form-control"></asp:checkbox>
                                                                    </div>
                                                                </div>
                                                    
                                                                <div class="row">
                                                                    <div class="col-md-2">
                                                                        <label class="text-primary">Assistants</label>
                                                                    </div>
                                                                    <div class="col-md-10">
                                                                        <div class="row">                                                    
                                                                                    <div class="col-md-3">
                                                                                        <asp:DropDownList ID="ddlAssistant1" AppendDataBoundItems="true" runat="server" CssClass="form-control" DataSourceID="SqlDataSourceArtist" DataTextField="cnameartist" DataValueField="id_artist">
                                                                                            <asp:ListItem Value="0">Select</asp:ListItem>
                                                                                        </asp:DropDownList>
                                                                                    </div>
                                                                                    <div class="col-md-3">
                                                                                            <asp:DropDownList ID="ddlAssistant2" AppendDataBoundItems="true" runat="server" CssClass="form-control" DataSourceID="SqlDataSourceArtist" DataTextField="cnameartist" DataValueField="id_artist">
                                                                                                <asp:ListItem Value="0">Select</asp:ListItem>
                                                                                            </asp:DropDownList>
                                                                                    </div>
                                                                                    <div class="col-md-3">
                                                                                            <asp:DropDownList ID="ddlAssistant3" AppendDataBoundItems="true" runat="server" CssClass="form-control" DataSourceID="SqlDataSourceArtist" DataTextField="cnameartist" DataValueField="id_artist">
                                                                                                <asp:ListItem Value="0">Select</asp:ListItem>
                                                                                            </asp:DropDownList>
                                                                                    </div>
                                                                                    <div class="col-md-3">
                                                                                            <asp:DropDownList ID="ddlAssistant4" AppendDataBoundItems="true" runat="server" CssClass="form-control" DataSourceID="SqlDataSourceArtist" DataTextField="cnameartist" DataValueField="id_artist">
                                                                                                <asp:ListItem Value="0">Select</asp:ListItem>
                                                                                            </asp:DropDownList>
                                                                                    </div>                                                    
                                                                        </div> 
                                                                    </div>
                                                                    <asp:SqlDataSource ID="SqlDataSourceArtist" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogArtist" SelectCommandType="StoredProcedure">                
                                                                        <SelectParameters>
                                                                            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                                                                        </SelectParameters>
                                                                    </asp:SqlDataSource>
                                                                </div>
                                                                <div class="row">
                                                                    <div class="col-md-2">
                                                                        <label  class="text-primary">Date and Time</label>
                                                                    </div>
                                                                    <div class="col-md-10">
                                                                        <div class="row">                                                           
                                                                            <div class="col-md-5" runat="server" id="divDateText">
                                                                                <%--<asp:TextBox  runat="server" type="date"  CssClass="form-control" id="txtdate" placeholder="__/__/____" pattern="(0[1-9]|1[012])[- /.](0[1-9]|[12][0-9]|3[01])[- /.](19|20)\d\d" title="use format mm/dd/yyyy" required="required"></asp:TextBox>--%>
                                                                                <asp:TextBox  runat="server" tupe="date"  CssClass="form-control" id="txtdate" placeholder="__/__/____" pattern="(0[1-9]|1[012])[- /.](0[1-9]|[12][0-9]|3[01])[- /.](19|20)\d\d" title="use format mm/dd/yyyy" ></asp:TextBox>
                                                                                <asp:TextBox runat="server" ID="hdnDateExtender" Visible="false"></asp:TextBox>
                                                                            </div>
                                                                            <div class="col-md-1" runat="server" id="divDateButton">
                                                                                <asp:ImageButton ID="imgDate"  runat="server" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="20px" Height="20px" /> 
                                                                            </div>
                                                                            <div class="col-md-6">
                                                                                <asp:DropDownList ID="ddlHour" runat="server" CssClass="form-control" >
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
                                                                        <ajaxToolkit:CalendarExtender ID="CalendarExtender1" runat="server" TargetControlID="txtdate" PopupButtonID="imgDate" PopupPosition="BottomRight" Format="MM/dd/yyyy" />          
                                                                
                                                                    </div>
                                                        
                                                                </div>
                                                                <br />
                                                                <div class="row">
                                                                    <div class="col-md-2">
                                                                        <asp:Label runat="server" Text="Guests" CssClass="text-primary" ></asp:Label>
                                                                    </div>
                                                                    <div class="col-md-4">
                                                                        <asp:TextBox ID="txtGuests" runat="server" Class="form-control" Type="number"  value="0"  min="0" step="1" pattern="[0-9]" title="Numbers only" ></asp:TextBox>
                                                                    </div>
                                                                    <div class="col-md-6">
                                                                        <asp:GridView ID="GridViewSurfaces" runat="server" CssClass="table.m table-hover table-bordered " AutoGenerateColumns="False" DataSourceID="SqlDataSourceSurfaces" >
                                                                            <Columns>                                                                   
                                                                                <asp:TemplateField HeaderText="Surface">
                                                                                    <ItemTemplate>
                                                                                        <asp:HiddenField runat="server" ID="hdnid_surface" Value='<%# Eval("id_surface") %>' />
                                                                                        <asp:Label runat="server" ID="lblSurface" Text='<%# Eval("cSurface") %>'></asp:Label>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>    
                                                                                <asp:TemplateField HeaderText="Number">
                                                                                    <ItemTemplate>
                                                                                        <asp:TextBox runat="server" ID="txtNumber" Text='<%# Eval("nUsed") %>' type="number" value="0"  min="0" step="1" pattern="[0-9]" title="Numbers only"></asp:TextBox>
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
                                                                        <asp:SqlDataSource ID="SqlDataSourceSurfaces" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetSurfacesByClass" SelectCommandType="StoredProcedure">
                                                                            <SelectParameters>
                                                                                <asp:ControlParameter ControlID="hdnid_paintingbyartist_Edit" Name="id_PaintingByArtist" DefaultValue="0" PropertyName="value" />
                                                                            </SelectParameters>
                                                                        </asp:SqlDataSource>
                                                                    </div>
                                                                </div>
                                                                <br />
                                                                <div class="row">
                                                                    <div class="col-lg-12">
                                                                        <asp:Panel runat="server" ID="PanelOffsite" Visible="true">
                                                                                <div class="card">
                                                                                    <div class="card-header card-secondary" style="height:32px;" >
                                                                                        <h5 class="text-primary">Off-Site Information</h5>
                                                                                    </div>
                                                                                    <div class="card-body">
                                                                                        <div class="row">
                                                                                           <div class="col-md-6">
                                                                                               <label class="text-primary" for="ddlArrivalTime">Arrival to the studio before offsite</label>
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
                                                                                           <div class="col-md-6">
                                                                                               <label class="text-primary" for="ddlReturningTime">Back in the studio after offsite</label>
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
                                                                                </div>
                                                                         </asp:Panel>
                                                                    </div>
                                                                </div>
                                                                <br />
                                                                <h4><strong><asp:Label runat="server" ID="lblMsgClient" CssClass="text-danger"></asp:Label></strong></h4>
                                                                <div class="row">
                                                                    <div class="col-md-6">
                                                                        <asp:Button ID="cmdUpdate" runat="server" Text="Update" CssClass="btn btn-primary form-control" OnClick="cmdUpdate_Click"  />
                                                                    </div>
                                                                    <div class="col-md-6">
                                                                        <asp:Button ID="cmdCerrar" runat="server" Text="Cerrar" CssClass="btn btn-secondary form-control"  OnClick="cmdCerrar_Click" UseSubmitBehavior="false"/>
                                                                    </div>
                                                                </div>
                                                            </div>                                                         
                                                            <div class="modal-footer">

                                                            </div>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                        </div> 
                                </ContentTemplate>
                                    <Triggers>      
                                        <asp:PostBackTrigger ControlID ="cmdCerrar" />                                                                                
                                    </Triggers>
                                </asp:UpdatePanel> 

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
                                            <asp:Label ID="lblContinueMsg" runat="server" Text=""></asp:Label>
                                        </div>
                                        <div class="modal-footer">   
                                            <asp:Button ID="cmdConfirmContinue" runat="server" Text="Continue" CssClass="btn btn-primary" OnClick="cmdConfirmContinue_Click"  UseSubmitBehavior="false" />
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
