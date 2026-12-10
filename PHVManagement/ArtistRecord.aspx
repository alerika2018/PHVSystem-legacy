<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ArtistRecord.aspx.cs" Inherits="PHVManagement.ArtistRecord" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <%-- Esta funcion es para darle el foco al tab seleccionado despues de haber hecho un postback, se requiere codigo C# en el evento que dispara el postback --%>
    <script type="text/javascript">
        $(document).ready(function () {
            var selectedTab = $("#<%=hfTab.ClientID%>");
            var tabId = selectedTab.val() != "" ? selectedTab.val() : "home";
            $('#dvTab a[href="#' + tabId + '"]').tab('show');
            $("#dvTab a").click(function () {
                selectedTab.val($(this).attr("href").substring(1));
            });
        });
    </script>

    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">    
            <div class="table-responsive" style="min-height: 250px">
                    <div class="container">
                        <div class="row">
                            <div class="col-md-12">
                                
                                    <div class="form-row">                                        
                                        <div class="col-lg-2">
                                            <asp:Label ID="lblArtistName" runat="server" Text="Artist Name" CssClass="text-primary " for="ddlArtists"></asp:Label>
                                        </div>
                                        <div class="col-lg-10">                                           
                                            <asp:DropDownList ID="ddlArtists" CssClass="form-control" runat="server" DataSourceID="SqlDataSourceArtists" DataTextField="cnameartist" DataValueField="id_artist" AppendDataBoundItems="True" AutoPostBack="True" OnSelectedIndexChanged="ddlArtists_SelectedIndexChanged">
                                                <asp:ListItem Value="0">Select Artist</asp:ListItem>
                                            </asp:DropDownList>                                            
                                        </div>
                                    </div>        
                                    <hr />
                                    <br /><br />
                                    <div id="dvTab" role="tabpanel">
                                    <ul class="nav nav-tabs">
                                        <li class="nav-item">
                                            <a href="#home" class="nav-link active" data-toggle="tab">Class Counting</a>
                                        </li>
                                        <li class="nav-item" runat="server" >
                                            <a href="#classes" class="nav-link" data-toggle="tab">Classes</a>
                                        </li>
                                        <li class="nav-item">
                                            <a href="#assisting" class="nav-link" data-toggle="tab">Assisting</a>
                                        </li>
                                        <li class="nav-item">
                                            <a href="#bonus" class="nav-link" data-toggle="tab">Bonus</a>
                                        </li>
                                        <li class="nav-item">
                                            <a href="#archive" class="nav-link" data-toggle="tab">Archive</a>
                                        </li>
                                    </ul>
                                    <div class="tab-content">
                                        <div class="tab-pane fade show active border border-secondary" id="home">                                            
                                            <div class="mx-2">
                                                <asp:Label ID="lblRows" runat="server" Text="" CssClass="text-muted"></asp:Label>
                                                 <asp:GridView ID="GridViewCount" runat="server" AutoGenerateColumns="False" CssClass="table.m table-hover table-bordered" PageSize="30" DataSourceID="SqlDataSourceCount"  >                       
                                                           <Columns>
                                                               <asp:BoundField DataField="Times Painted" HeaderText="Times Painted" SortExpression="Times Painted" ReadOnly="True" />
                                                               <asp:BoundField DataField="Painting" HeaderText="Painting" SortExpression="Painting" />
                                                           </Columns>
                                                            <PagerSettings Position="TopAndBottom" />
                                                           <HeaderStyle CssClass="table-primary" />
                                                            <FooterStyle CssClass="table-primary" />
                                                            <RowStyle CssClass="" />    
                                                            <SelectedRowStyle CssClass="table-active" />
                                                            <PagerStyle CssClass="" />
                                                            <AlternatingRowStyle CssClass="" />
                                                 </asp:GridView>
                                                 <asp:SqlDataSource ID="SqlDataSourceCount" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_ArtistPaintingCount" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="hdnArtist" Name="id_Artist" PropertyName="Value" Type="Int32" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                            </div>
                                            <br />
                                        </div>
                                        <div class="tab-pane fade border border-secondary" id="classes" >                                            
                                            <div class="mx-2">
                                                  <asp:Label ID="lblRowsClasses" runat="server" Text="" CssClass="text-muted"></asp:Label>
                                                  <asp:GridView ID="GridViewReviews" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSourceReviews" CssClass="table.m table-hover table-bordered" PageSize="30" OnPageIndexChanged="GridViewReviews_PageIndexChanged">                       
                                                       <Columns>
                                                           <asp:BoundField DataField="Store" HeaderText="Store" SortExpression="Store" />
                                                           <asp:BoundField DataField="Painting" HeaderText="Painting" SortExpression="Painting" />
                                                           <asp:BoundField DataField="Number in file system" HeaderText="File system number" SortExpression="Number in file system" />
                                                           <asp:BoundField DataField="Date" HeaderText="Date" SortExpression="Date" />
                                                           <asp:BoundField DataField="Type Class" HeaderText="Type Class" SortExpression="Type Class" />
                                                           <asp:BoundField DataField="Type Event" HeaderText="Type Event" SortExpression="Type Event" />
                                                           <asp:BoundField DataField="Pre-Sketch" HeaderText="Pre-Sketch" ReadOnly="True" SortExpression="Pre-Sketch" />
                                                           <asp:BoundField DataField="Pre-Paint" HeaderText="Pre-Paint" ReadOnly="True" SortExpression="Pre-Paint" />
                                                           <asp:BoundField DataField="Need Asistant" HeaderText="Need Assistant" ReadOnly="True" SortExpression="Need Asistant" />
                                                           <asp:BoundField DataField="Asistant" HeaderText="Assistant" SortExpression="Asistant" />
                                                           <asp:BoundField DataField="Guests" HeaderText="Guests" SortExpression="Guests" />
                                                       </Columns>
                                                       <PagerSettings Position="TopAndBottom" />
                                                       <HeaderStyle CssClass="table-primary" />
                                                       <FooterStyle CssClass="table-primary" />
                                                       <RowStyle CssClass="" />    
                                                       <SelectedRowStyle CssClass="table-active" />
                                                       <PagerStyle CssClass="" />
                                                       <AlternatingRowStyle CssClass="" />
                                                   </asp:GridView>
                                                <asp:SqlDataSource ID="SqlDataSourceReviews" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_HistoryPaintingSearchFillByArtistCheckedByAdmin_CallByidArtist" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="hdnArtist" Name="id_artist" PropertyName="Value" Type="Int32" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                            </div>
                                            <br />
                                        </div>
                                        <div class="tab-pane fade border border-secondary" id="assisting">                                            
                                            <div class="mx-2">
                                                <asp:Label ID="lblRowsAssistings" runat="server" Text="" CssClass="text-muted"></asp:Label>
                                                <asp:GridView ID="GridViewAsissting" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSourceAsissting" CssClass="table.m table-hover table-bordered" PageSize="30" AllowPaging="True" OnPageIndexChanged="GridViewAsissting_PageIndexChanged">
                                                    <Columns>
                                                        <asp:BoundField DataField="Store" HeaderText="Store" SortExpression="Store" />
                                                        <asp:BoundField DataField="Painting" HeaderText="Painting" SortExpression="Painting" />
                                                        <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="True" SortExpression="Date" />
                                                        <asp:BoundField DataField="Instructor" HeaderText="Instructor" SortExpression="Instructor" />
                                                    </Columns>
                                                    <PagerSettings Position="TopAndBottom" />
                                                    <HeaderStyle CssClass="table-primary" />
                                                    <FooterStyle CssClass="table-primary" />
                                                    <RowStyle CssClass="" />    
                                                    <SelectedRowStyle CssClass="table-active" />
                                                    <PagerStyle CssClass="" />
                                                    <AlternatingRowStyle CssClass="" />                     
                                                </asp:GridView>
                                                <asp:SqlDataSource ID="SqlDataSourceAsissting" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_HistoryasisstingbyArtist" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="hdnArtist" Name="id_artist" PropertyName="Value" Type="Int32" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                            </div>
                                            <br />
                                        </div>
                                        <div class="tab-pane fade border border-secondary" id="bonus">                                            
                                            <div class="mx-2">
                                                    <asp:Label ID="lblRowsBonus" runat="server" Text="" CssClass="text-muted"></asp:Label>
                                                    <asp:GridView ID="GridViewBonusReviewed" runat="server" DataSourceID="SqlDataSourceBonus" AutoGenerateColumns="False" CssClass="table.m table-hover table-bordered" PageSize="30" AllowPaging="True" OnPageIndexChanged="GridViewBonusReviewed_PageIndexChanged">                        
                                                        <Columns>                                                        
                                                            <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="True" SortExpression="Date" />
                                                            <asp:BoundField DataField="Amount" HeaderText="Amount" SortExpression="Amount" />
                                                            <asp:BoundField DataField="Store" HeaderText="Store" SortExpression="Store" />
                                                            <asp:BoundField DataField="Descripction" HeaderText="Description" SortExpression="Descripction" />                            
                                                        </Columns>
                                                        <PagerSettings Position="TopAndBottom" />
                                                        <HeaderStyle CssClass="table-primary" />
                                                        <FooterStyle CssClass="table-primary" />
                                                        <RowStyle CssClass="" />    
                                                        <SelectedRowStyle CssClass="table-active" />
                                                        <PagerStyle CssClass="" />
                                                        <AlternatingRowStyle CssClass="" />  
                                                    </asp:GridView>
                                                    <asp:SqlDataSource ID="SqlDataSourceBonus" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_ListBonusReviewed" SelectCommandType="StoredProcedure">
                                                        <SelectParameters>
                                                             <asp:ControlParameter ControlID="hdnArtist" Name="id_Artist" 
                                                            PropertyName="Value" Type="Int32" />
                                                        </SelectParameters>
                                                    </asp:SqlDataSource>
                                            </div>
                                            <br />
                                        </div>
                                        <div class="tab-pane fade border border-secondary" id="archive"> 
                                            <div class="mx-2">
                                                <asp:GridView ID="GridViewArchive" runat="server" DataSourceID="SqlDataSourceArchive" AutoGenerateColumns="False" CssClass="table.m table-hover table-bordered" PageSize="30" AllowPaging="True" OnPageIndexChanged="GridViewBonusReviewed_PageIndexChanged">                        
                                                        <Columns>                                                        
                                                            <asp:BoundField DataField="Begin Date" HeaderText="Begin Date" ReadOnly="True" SortExpression="Begin Date" />
                                                            <asp:BoundField DataField="End Date" HeaderText="End Date" SortExpression="End Date" />
                                                            <asp:BoundField DataField="File" HeaderText="File" SortExpression="File" />  
                                                            <asp:TemplateField>
                                                                <ItemTemplate>
                                                                    <button type="button" id="imgDownload" style="background-color:transparent; border-color:transparent;" onserverclick="imgDownload_ServerClick" ToolTip="Download file"   runat="server"  UseSubmitBehavior="false">                                                     
                                                                        <asp:Image ID="imgPic" runat="server" ImageUrl="~/Images/download_pdf.jpg" Width="30px" Height="30px"  />
                                                                    </button>                                              
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                        </Columns>
                                                        <PagerSettings Position="TopAndBottom" />
                                                        <HeaderStyle CssClass="table-primary" />
                                                        <FooterStyle CssClass="table-primary" />
                                                        <RowStyle CssClass="" />    
                                                        <SelectedRowStyle CssClass="table-active" />
                                                        <PagerStyle CssClass="" />
                                                        <AlternatingRowStyle CssClass="" />  
                                                    </asp:GridView>

                                                <asp:SqlDataSource ID="SqlDataSourceArchive" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetArtistPaymentFiles" SelectCommandType="StoredProcedure">
                                                        <SelectParameters>
                                                             <asp:ControlParameter ControlID="hdnArtist" Name="id_Artist" 
                                                            PropertyName="Value" Type="Int32" />
                                                        </SelectParameters>
                                                    </asp:SqlDataSource>
                                            </div>
                                            <br/>
                                        </div>
                                    </div>
                                    </div>
                                    <asp:HiddenField ID="hfTab" runat="server" />
                                    <asp:HiddenField ID="hdnArtist" runat="server" Value="0" />
                                    <asp:SqlDataSource ID="SqlDataSourceArtists" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogArtist" SelectCommandType="StoredProcedure">
                                        <SelectParameters>
                                            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                        </SelectParameters>
                                    </asp:SqlDataSource>
                                </div>
                             </div>
                        </div>          
                    </div>
                    
                
         </div>
    </div>



    <asp:HiddenField ID="hdnRowNotification" runat="server" />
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
