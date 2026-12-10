<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="PHVManagement.Home" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
   <div class="table-responsive">
    <div class="container">
    <div class="row">
        <div class="col-md-12">
           
                <div runat="server" id="div_alertAllUsers" class="alert alert-dismissible alert-secondary">
                    <h4><strong><asp:Label ID="lblMsgAll" runat="server" CssClass="text-danger"></asp:Label></strong></h4>
                </div>
                <div runat="server" id="div_alertUser" class="alert alert-dismissible alert-secondary">
                    <h4><strong><asp:Label ID="lblMsgByUser" runat="server" Text="" CssClass="text-danger"></asp:Label></strong></h4>
                </div>
<br />
                <nav>
                    <div class="nav nav-tabs" id="nav-tab" role="tablist">
                        <a class="nav-item nav-link active form-inline" id="nav-home-tab" data-toggle="tab" href="#nav-filesystem" role="tab" aria-controls="nav-home" aria-selected="true">File System</a>
                        <a class="nav-item nav-link form-inline" id="nav-birthdays-tab" data-toggle="tab" href="#nav-birthdays" role="tab" aria-controls="nav-birthday" aria-selected="false">Upcoming birthdays!</a>
                        <a class="nav-item nav-link form-inline" id="nav-classes-tab" data-toggle="tab" href="#nav-classes" role="tab" aria-controls="nav-profile" aria-selected="false">Unreviewed Classes</a>                                        
                        <a class="nav-item nav-link form-inline" id="nav-bonus-tab" data-toggle="tab" href="#nav-bonus" role="tab" aria-controls="nav-profile" aria-selected="false">Unreviewed Bonus</a>                                        
                    </div>
                </nav>
                <div class="tab-content" id="nav-tabContent">
                   
                    <div  class="tab-pane fade show active border border-secondary" id="nav-filesystem" role="tabpanel" aria-labelledby="nav-home-tab" >
                        <br />
                        <div class="mx-2"> 
                            <div class="row">
                                <div class="col-lg-1">  
                                    <asp:Label ID="Label1" runat="server" Text="Studio" CssClass="text-primary"></asp:Label>
                                </div>
                                <div class="col-lg-9">                    
                                    <asp:DropDownList ID="ddlStudios" runat="server" AppendDataBoundItems="True" DataSourceID="SqlDataSourceStudios" DataTextField="cname" DataValueField="id_store" CssClass="form-control" >
                                        <asp:ListItem Value="0">Select</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                <div class="col-lg-2">
                                    <asp:Button ID="cmdSearch" runat="server" Text="Search" CssClass="btn btn-primary form-control" OnClick="cmdSearch_Click" />
                                </div>
                                <asp:SqlDataSource ID="SqlDataSourceStudios" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogStores" SelectCommandType="StoredProcedure">
                                    <SelectParameters>
                                    <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> </SelectParameters>
                                </asp:SqlDataSource>
                            </div>
                            <asp:Label ID="lblMessageFileSystem" runat="server" Text="" CssClass="text-danger"></asp:Label>
                            <br />
                            <asp:Label ID="lblRowsPaintingns" runat="server" Text="" CssClass="text-muted"></asp:Label>

                            <asp:GridView ID="GridViewFileSystem" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSourceFileSystem" CssClass="table table-hover table-bordered table-responsive">            
                                <Columns>
                                    <asp:TemplateField HeaderText="Studio">
                                        <ItemTemplate>
                                            <asp:HiddenField ID="lblId" runat="server" Value='<%# Bind("id_Locations") %>'></asp:HiddenField>
                                            <asp:Label ID="lblStudio" runat="server" Text='<%# Bind("Store") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>                                                          
                                    <asp:BoundField DataField="Number" HeaderText="Number" SortExpression="Number" />
                                    <asp:BoundField DataField="Artist" HeaderText="Artist" SortExpression="Artist" />                                          
                                    <asp:BoundField DataField="cPaintingNOG" HeaderText="Painting" SortExpression="cPaintingNOG" />                             
                                    <asp:BoundField DataField="Date Add" HeaderText="Date Add" SortExpression="Date Add" />                                                                         
                                    <asp:TemplateField HeaderText="Image">
                                        <ItemTemplate>
                                            <button type="button" id="cmdImgRV" style="background-color:transparent; border-color:transparent;"  onserverclick="cmdImgRV_ServerClick"  runat="server"  UseSubmitBehavior="false">                                                     
                                                <asp:Image ID="imgPic" runat="server" ImageUrl='<%# Eval("cPhotoPathWaterMark") %>' Width="60px" Height="60px"  />
                                            </button>                                                                                                                            
                                        </ItemTemplate>
                                    </asp:TemplateField> 
                                     <asp:TemplateField HeaderText="Already Done!">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDone" runat="server" Text='<%# Bind("[Already Done!]") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField> 
                                    <asp:BoundField DataField="Marked as Done" HeaderText="Marked as Done" SortExpression="Marked as Done" />     
                                     <asp:TemplateField >
                                        <ItemTemplate>
                                            <asp:Button ID="cmdMarkASDone" runat="server" Text="Mark as done" CssClass="btn btn-primary" OnClick="cmdMarkASDone_Click" />
                                            <asp:Button ID="cmdMarkASUnDone" runat="server" Text="Mark as not done" CssClass="btn btn-danger" OnClick="cmdMarkASUnDone_Click" />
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
                   
                    <div class="tab-pane fade   border border-secondary" id="nav-birthdays" role="tabpanel" aria-labelledby="nav-birthdays-tab">
                        <br />
                        <div class="mx-2">                       

                         <asp:GridView ID="GridViewBirthdays" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSourceBirthdays" CssClass="table table-hover table-bordered table-condensed">            
                                <Columns>
                                    <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" ReadOnly="True" />
                                    <asp:BoundField DataField="Birthday" HeaderText="Birthday" SortExpression="Birthday" ReadOnly="True" />                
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
                    <div class="tab-pane fade border border-secondary"  id="nav-classes" role="tabpanel" aria-labelledby="nav-profile-tab">
                        <div class="mx-2 ">    
                            <br />
                            <asp:Label ID="lblRowsReviews" runat="server" Text="" CssClass="text-muted"></asp:Label>
                            
                              <asp:GridView ID="GridViewReviews" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSourceCheck" CssClass="table table-hover table-bordered table-responsive" >
                                <Columns>
                                    <asp:BoundField DataField="Store" HeaderText="Store" SortExpression="Store" />
                                    <asp:BoundField DataField="Artist" HeaderText="Artist" SortExpression="Artist" />
                                    <asp:BoundField DataField="Painting" HeaderText="Painting" SortExpression="Painting" />
                                    <asp:BoundField DataField="Date" HeaderText="Date" SortExpression="Date" ReadOnly="True" />
                                    <asp:BoundField DataField="Time" HeaderText="Time" ReadOnly="True" SortExpression="Time" />                                                                         
                                    <asp:TemplateField>
                                        <ItemTemplate>
                                            <asp:image ID="img" runat="server" ImageUrl='<%# Bind("cPhotoPathWaterMark") %>' Width="40px" Height="50px"/>
                                        </ItemTemplate>
                                    </asp:TemplateField>                     
                                    <asp:BoundField DataField="Pre-Paint" HeaderText="Pre-Paint" SortExpression="Pre-Paint" />
                                    <asp:BoundField DataField="Number" HeaderText="Number" SortExpression="Number" />
                                    <asp:BoundField DataField="TimeStamp" HeaderText="TimeStamp" ReadOnly="True" SortExpression="TimeStamp" />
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
                    <div class="tab-pane fade border border-secondary"  id="nav-bonus" role="tabpanel" aria-labelledby="nav-profile-tab">
                        <div class="mx-2">
                            <br />
                            <asp:Label ID="lblRowsBonus" runat="server" Text="" CssClass="text-muted"></asp:Label>
                            <asp:GridView ID="GridViewBonus" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSourceBonus" CssClass="table table-hover table-bordered table-responsive">        
                                <Columns>
                                    <asp:BoundField DataField="Artist" HeaderText="Artist" SortExpression="Artist" />
                                    <asp:BoundField DataField="Date" HeaderText="Date" ReadOnly="True" SortExpression="Date" />
                                    <asp:BoundField DataField="Amount" HeaderText="Amount" SortExpression="Amount" />
                                    <asp:BoundField DataField="Store" HeaderText="Studio" SortExpression="Store" />
                                    <asp:BoundField DataField="Descripction" HeaderText="Description" SortExpression="Descripction" />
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
    </div>
</div>

   <asp:SqlDataSource ID="SqlDataSourceFileSystem" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" 
        SelectCommand="Spd_BS_FileSystem_MarkAsDone" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:SessionParameter Name="id_user" SessionField="id_user" Type="Int32" /> 
            <asp:SessionParameter Name="id_Artist_PaintBy" SessionField="id_Artist_checkin" Type="Int32" /> 
            <asp:ControlParameter Name="id_store" ControlID="ddlStudios" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSourceBirthdays" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_Birthdays" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
        </SelectParameters>
    </asp:SqlDataSource>
     <asp:SqlDataSource ID="SqlDataSourceCheck" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" 
        SelectCommand="Spd_BS_ReviewHistoryPaintingSearchFillByArtist" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
            <asp:SessionParameter Name="id_user" SessionField="id_user" Type="Int32" /> 
            <asp:SessionParameter Name="id_artist" SessionField="id_Artist_checkin" Type="Int32" /> 
        </SelectParameters>
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSourceBonus" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_ListBonus_To_Review_Show" 
        SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
            <asp:SessionParameter Name="id_user" SessionField="id_user" Type="Int32" /> 
            <asp:SessionParameter Name="id_artist" SessionField="id_Artist_checkin" Type="Int32" /> 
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

    <asp:HiddenField runat="server" ID="hdnRow" />
</asp:Content>
