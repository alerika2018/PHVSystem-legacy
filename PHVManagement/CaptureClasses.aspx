<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CaptureClasses.aspx.cs" Inherits="PHVManagement.CaptureClasses" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">
        <script type="text/javascript">
            // esta funcion impide que el selectpicker del control de las pinturasdesaparezca despues del databind()
                function pageLoad() {
                    $('.selectpicker').selectpicker(); 
            }
            //var prm = Sys.WebForms.PageRequestManager.getInstance();
            //if (prm != null) {
            //    prm.add_endRequest(function (sender, e) {
            //        if (sender._postBackSettings.panelsToUpdate != null) {
            //            $('.selectpicker').selectpicker();
            //        }
            //    });
            //};
        </script>
    
       <%-- <script type="text/javascript">
            //On Page Load
            $(function () {
                $('#liPaintings').selectpicker();                 
            });

            //On UpdatePanel Refresh
            var prm = Sys.WebForms.PageRequestManager.getInstance();
            if (prm != null) {
                prm.add_endRequest(function (sender, e) {
                    if (sender._postBackSettings.panelsToUpdate != null) {
                        $('#liPaintings').selectpicker();  
                    }
                });
            };
        </script>--%>
            <div class="container">
            
               
                       
                            <div class="row">
                                
                                  <div class="col-lg-2 border border-active">
                                          
                                            <br /><asp:Button runat="server" ID="btnSavedClasses" Text="Saved Classes" CssClass="form-control btn btn-secondary btn-block" UseSubmitBehavior="false" OnClick="btnSavedClasses_Click"  /><br /><br />
                                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                        <ContentTemplate> 
                                            <strong><asp:Label runat="server" ID="lblMsgStatic" CssClass="text-warning"></asp:Label></strong><br /><br />
                                        </ContentTemplate>
                                        </asp:UpdatePanel>
                                  </div>  
                                  

                                  <div class="col-lg-8 border border-dark">

                                        <div class="mx-2">
                                            <br />
                                            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                            <ContentTemplate>  
                                            <div class="row">
                                                <div class="col-lg-6 ">
                                                    <div class="row">   
                                                        <div class="col-lg-12">
                                                            <label for="ddlArtist" class="text-primary">Artist</label>
                                                        </div>
                                                        <div class="col-lg-12">
                                                            <asp:DropDownList ID="ddlArtist" runat="server" CssClass="form-control" AppendDataBoundItems="true" DataSourceID="SqlDataSourceArtist" DataTextField="cnameartist" DataValueField="id_artist" OnSelectedIndexChanged="ddlArtist_SelectedIndexChanged" AutoPostBack="true" required="required">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                             </asp:DropDownList>                                        
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="col-lg-6">
                                                    <div class="row">
                                                        <div class="col-lg-12">
                                                            <label for="ddlStudio" class="text-primary">Studio</label>
                                                        </div>
                                                        <div class="col-lg-12">
                                                            <asp:DropDownList ID="ddlStudio" runat="server" CssClass="form-control" AppendDataBoundItems="True" DataSourceID="SqlDataSourceStores" DataTextField="cname" DataValueField="id_store" AutoPostBack="True" OnSelectedIndexChanged="ddlStudio_SelectedIndexChanged" required="required">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="row">
                                                <div class="col-lg-12">
                                                    <div class="row">
                                                        <div class="col-lg-12">
                                                            <label  class="text-primary">Date and Time</label>
                                                        </div>
                                                    </div>
                                                    <div class="row">                                                           
                                                        <div class="col-lg-5" runat="server" id="divDateText">
                                                            <asp:TextBox  runat="server" type="date"  CssClass="form-control" id="txtdate" placeholder="__/__/____" pattern="(0[1-9]|1[012])[- /.](0[1-9]|[12][0-9]|3[01])[- /.](19|20)\d\d" title="use format mm/dd/yyyy" required="required"></asp:TextBox>
                                                            <asp:TextBox runat="server" ID="hdnDateExtender" Visible="false"></asp:TextBox>
                                                        </div>
                                                        <div class="col-lg-1" runat="server" id="divDateButton">
                                                            <asp:ImageButton ID="imgDate"  runat="server" ImageUrl="~/Images/Calendar_scheduleHS.png" Width="20px" Height="20px" /> 
                                                        </div>
                                                        <div class="col-lg-6">
                                                            <asp:DropDownList ID="ddlHour" runat="server" CssClass="form-control" required="required">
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
                                                </div>    
                                            </div>                                            
                                            <ajaxToolkit:CalendarExtender ID="CalendarExtender1" runat="server" TargetControlID="txtdate" PopupButtonID="imgDate" PopupPosition="BottomRight" Format="MM/dd/yyyy" />                                                
                                                <div class="row">
                                                    <div class="col-lg-12">
                                                        <label class="text-primary" for="">Assistants</label>
                                                    </div>
                                                </div>
                                                <div class="row">                                                    
                                                            <div class="col-lg-3">
                                                                <asp:DropDownList ID="ddlAssistant1" AppendDataBoundItems="true" runat="server" CssClass="form-control" DataSourceID="SqlDataSourceArtist" DataTextField="cnameartist" DataValueField="id_artist">
                                                                    <asp:ListItem Value="0">Select</asp:ListItem>
                                                                </asp:DropDownList>
                                                            </div>
                                                            <div class="col-lg-3">
                                                                    <asp:DropDownList ID="ddlAssistant2" AppendDataBoundItems="true" runat="server" CssClass="form-control" DataSourceID="SqlDataSourceArtist" DataTextField="cnameartist" DataValueField="id_artist">
                                                                        <asp:ListItem Value="0">Select</asp:ListItem>
                                                                    </asp:DropDownList>
                                                            </div>
                                                            <div class="col-lg-3">
                                                                    <asp:DropDownList ID="ddlAssistant3" AppendDataBoundItems="true" runat="server" CssClass="form-control" DataSourceID="SqlDataSourceArtist" DataTextField="cnameartist" DataValueField="id_artist">
                                                                        <asp:ListItem Value="0">Select</asp:ListItem>
                                                                    </asp:DropDownList>
                                                            </div>
                                                            <div class="col-lg-3">
                                                                    <asp:DropDownList ID="ddlAssistant4" AppendDataBoundItems="true" runat="server" CssClass="form-control" DataSourceID="SqlDataSourceArtist" DataTextField="cnameartist" DataValueField="id_artist">
                                                                        <asp:ListItem Value="0">Select</asp:ListItem>
                                                                    </asp:DropDownList>
                                                            </div>                                                    
                                                </div>    
                                           

                                            <div class="row">
                                                <div class="col-lg-6">
                                                    <label class="text-primary" for="ddlClassType">Class Type</label>
                                                    <asp:DropDownList ID="ddlClassType" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlClassType_SelectedIndexChanged" required="required">
                                                        <asp:ListItem Value="" Text="select"></asp:ListItem>
                                                        <asp:ListItem Value="1" Text="1.5 hours"></asp:ListItem>
                                                        <asp:ListItem Value="2" Text="2 hours"></asp:ListItem>
                                                        <asp:ListItem Value="3" Text="3 hours"></asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>
                                                <div class="col-lg-6">
                                                    <div class="row">
                                                        <div class="col-lg-2">
                                                            <label class="text-primary" for="ddlPaintings">Painting</label>                                                     
                                                        </div>
                                                        <div class="col-lg-10">
                                                            <label class="text-danger" for="ddlPaintings">(Select Class Type before Painting)</label> 
                                                        </div>                                                        
                                                    </div>
                                                    <asp:ListBox runat="server" CssClass="form-control selectpicker" ID="liPaintings" data-size="5"  data-live-search="true" data-live-search-placeholder="Search"  AppendDataBoundItems="true" DataSourceID="SqlDataSourcePaintings" DataTextField="cpainting" DataValueField="id_painting" AutoPostBack="true" OnSelectedIndexChanged="liPaintings_SelectedIndexChanged" SelectionMode="Multiple" data-max-options="1" title="Select a painting" ></asp:ListBox>

                                                    <asp:SqlDataSource ID="SqlDataSourcePaintings" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogPaintings" SelectCommandType="StoredProcedure">
                                                        <SelectParameters>
                                                            <asp:ControlParameter ControlID="ddlClassType" DefaultValue="0" Name="id_typeClass" PropertyName="SelectedValue" Type="Int32" />
                                                        </SelectParameters>
                                                    </asp:SqlDataSource>
                                                </div>
                                            </div>
                                           <%--</ContentTemplate>
                                           </asp:UpdatePanel>
                                            <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                                            <ContentTemplate> --%>
                                            <div class="row">
                                                <div class="col-lg-6">
                                                    <div class="form-group">
                                                        <label for="ddlTypeEvent" class="text-primary">Party Type</label>
                                                        <asp:DropDownList ID="ddlTypeEvent" runat="server" AppendDataBoundItems="True" CssClass="form-control" required="required">
                                                            <asp:ListItem Value="">Select</asp:ListItem>
                                                            <asp:ListItem Value="1">Regular Party</asp:ListItem>
                                                            <asp:ListItem Value="2">Private Party</asp:ListItem>
                                                        </asp:DropDownList>                                                        
                                                    </div>
                                                </div>
                                                <div class="col-lg-6">
                                                    <div class="form-group">
                                                        <label class="text-primary" for="txtNotes">Notes</label>
                                                        <asp:TextBox runat="server" ID="txtNotes" CssClass="form-control"></asp:TextBox>                                                        
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="row">
                                                <div class="col-lg-12">
                                                <asp:Panel ID="PanelSurfaces" runat="server" Visible="false">
                                                    <div class="card"  >
                                                        <div class="card-header card-secondary" style="height:32px;">
                                                            <h5 class="text-primary">Distribution of surfaces between guests</h5>
                                                        </div>
                                                        <div class="card-body">
                                                            <asp:GridView ID="GridViewSurfaces" runat="server" CssClass="table.m table-hover table-bordered  " DataSourceID="SqlDataSourceSurfaces" AutoGenerateColumns="False">
                                                                <Columns>
                                                                    <asp:TemplateField HeaderText="Surfaces">
                                                                        <ItemTemplate >
                                                                            <asp:HiddenField runat="server" ID="hdnID" Value='<%# Eval("id_surface") %>' />
                                                                            <asp:Label runat="server" ID="lblSurface" Text='<%# Eval("cSurface") %>'></asp:Label>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField> 
                                                                    <asp:TemplateField HeaderText="# of Guests">
                                                                        <ItemTemplate>
                                                                            <%--<input id="txtSurface" runat="server" Class="form-control" value="0"  min="0" step="1" pattern="[0-9]" title="Numbers only" required />    --%>
                                                                            <asp:TextBox id="txtSurface" runat="server" type="number" Class="form-control" value="0"  min="0" step="1"  title="Numbers only" required="required" />                                                                            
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
                                                                    <asp:ControlParameter ControlID="liPaintings" DefaultValue="0" Name="id_painting" PropertyName="SelectedValue" Type="Int32" />
                                                                </SelectParameters>
                                                            </asp:SqlDataSource>
                                                        </div>
                                                    </div>
                                                </asp:Panel>
                                                </div>                       
                                            </div>
                                             <div class="row">
                                                <div class="col-lg-12">
                                                    <div class="row">
                                                        <div class="col-lg-12">
                                                            <label for="txtGuests" class="text-primary">Guests</label>
                                                        </div>
                                                    </div>
                                                    <div class="row">                                                       
                                                        <div class="col-lg-12">
                                                            <asp:TextBox ID="txtGuests1" runat="server" Class="form-control" Type="number"  value="0"  min="0" step="1" pattern="[0-9]" title="Numbers only" required="required"></asp:TextBox>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="row">
                                                <div class="col-lg-4">
                                                    <asp:CheckBox runat="server" ID="chkPrePaint" Text="Pre-Paint" AutoPostBack="true" OnCheckedChanged="chkPrePaint_CheckedChanged" />
                                                 
                                                </div>
                                                <div class="col-lg-4">
                                                    <asp:CheckBox runat="server" ID="chkPreSketch" Text="Pre-Sketch" />
                                                </div>
                                                <div class="col-lg-4">
                                                    <asp:CheckBox runat="server" ID="chkOffsite" Text="Off-site Party" AutoPostBack="true" OnCheckedChanged="chkOffsite_CheckedChanged" />                                                    
                                                </div>
                                            </div>
                                            <div class="row">
                                                <div class="col-lg-12">
                                                   <asp:Panel runat="server" ID="PanelPrePaint" Visible="false">
                                                            <div class="card">
                                                                <div class="card-header card-secondary" style="height:32px;" >
                                                                    <h5 class="text-primary">Pre-Paint Surface Information</h5>
                                                                </div>
                                                                <div class="card-body">
                                                                    <div class="form-group">
                                                                        <div class="row">
                                                                            <div class="col-lg-12">
                                                                                <label class="text-primary " for="chkRecycledSurface">Please check the box if you used a recycled surface?</label>
                                                                                <asp:CheckBox runat="server" ID="chkRecycledSurface" />
                                                                            </div>
                                                                        </div>
                                                                        <div class="row">
                                                                            <div class="col-lg-12">
                                                                                <label class="text-primary " for="ddlSurfacePrePaint">Select the surface used for the prepaint</label>
                                                                            </div>
                                                                        </div>
                                                                        <div class="row">
                                                                            <div class="col-lg-12">
                                                                                <asp:DropDownList ID="ddlSurfacePrePaint" CssClass="form-control" runat="server" DataSourceID="SqlDataSourceSurfacesPrePaint" DataTextField="csurface" DataValueField="id_surface" AppendDataBoundItems="true">
                                                                                    <asp:ListItem Value="0">Select</asp:ListItem>
                                                                                </asp:DropDownList>
                                                                                <asp:SqlDataSource ID="SqlDataSourceSurfacesPrePaint" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogSurfaces" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                     </asp:Panel>
                                                </div>
                                            </div>
                                            <div class="row">
                                                <div class="col-lg-12">
                                                    <asp:Panel runat="server" ID="PanelOffsite" Visible="false">
                                                            <div class="card">
                                                                <div class="card-header card-secondary" style="height:32px;" >
                                                                    <h5 class="text-primary">Off-Site Information</h5>
                                                                </div>
                                                                <div class="card-body">
                                                                    <div class="row">
                                                                       <div class="col-lg-6">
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
                                                                       <div class="col-lg-6">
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
                                            </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>
                                  </div>
                              
                                  <div class="col-lg-2 border border-active">
                                      <div class="mx-2 text-center">
                                          <asp:UpdatePanel ID="UpdatePanel4" runat="server">
                                            <ContentTemplate> 
                                          <br /><asp:Button runat="server" ID="btnSave" Text="Save Class" CssClass="btn btn-primary btn-block" OnClick="btnSave_Click" /><br />
                                          <asp:Label runat="server" ID="lblMsg1" CssClass=""></asp:Label><br /><br />
                                          <asp:Label runat="server" ID="lblMsg2" CssClass=""></asp:Label><br /><br />
                                          <asp:Label runat="server" ID="lblMsg3" CssClass=""></asp:Label><br /><br />
                                          <asp:Image runat="server" ID="img" Visible="false" class="img-fluid" /><br /><br />
                                             </ContentTemplate>
                                                <Triggers >
                                                    <asp:PostBackTrigger ControlID="btnSave" />                          
                                                </Triggers>
                                            </asp:UpdatePanel>    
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
