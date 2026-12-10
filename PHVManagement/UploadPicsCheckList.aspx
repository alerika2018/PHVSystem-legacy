<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UploadPicsCheckList.aspx.cs" Inherits="PHVManagement.UploadPicsCheckList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
       <script type="text/javascript">
           function uploadComplete(sender, args) {
               var done = true;
               for (var index = 0; index < sender._filesInQueue.length; ++index) {
                   if (!sender._filesInQueue[index]._isUploaded) {
                       return;
                   }
               }
               __doPostBack("<%= btnupload.UniqueID %>", "");
           }
           function OnUploadError(sender, args) {
               alert(args.get_errorMessage())
           }
        </script> 

    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">     
            <div class="row">
                <div class="col-lg-12">
                    <div class="card " >
                        <div class="card-header border-secondary"  >
                            <h4>Upload Pics</h4>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-lg-2">
                                    <asp:Label runat="server" Text="Report" CssClass="text-primary"></asp:Label>
                                </div>                        
                                <div class="col-lg-10">
                                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                        <ContentTemplate> 
                                    <asp:DropDownList ID="ddlReports" runat="server" CssClass="form-control" AppendDataBoundItems="true" DataSourceID="SqlDataSourceReports" DataTextField="Report" DataValueField="id_CheckList" AutoPostBack="true" OnSelectedIndexChanged="ddlReports_SelectedIndexChanged">
                                        <asp:ListItem Value="0">Select</asp:ListItem>
                                    </asp:DropDownList>  
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>
                            </div>
                            <br />
                                <asp:Label CssClass="text-danger" runat="server" Text="Select a report before selecting pictures"></asp:Label>
                                <hr />
                            <div class="row">                                          
                                <div class="col-lg-12">
                                    <ajaxToolkit:AjaxFileUpload ID="AjaxFileUpload1" runat="server" AllowedFileTypes="jpg,png,jpeg"  ViewStateMode="Enabled" 
                                    OnClientUploadCompleteAll="uploadComplete" OnClientUploadError="OnUploadError" onuploadcomplete="AjaxFileUpload1_UploadComplete"  />    
                                    <asp:Button ID="btnupload" runat="server" OnClick="btnupload_Click" Text="Save File" style="visibility :hidden " />
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
               <%-- <div class="col-lg-3">
                    
                </div>--%>
            </div> 
            <br />
            <div class="row" > 
                <div class="col-lg-6" runat="server"  id="divGridReports" visible="false">
                    <div class="card " >
                        <div class="card-header border-secondary"  >
                            <h4>Files by Report</h4>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">                        
                                    <asp:GridView ID="GridViewCheckList" runat="server" AutoGenerateColumns="False" CssClass="table.m table-hover table-bordered "  DataSourceID="SqlDataSource_StudioCheckList"  AllowPaging="True" PageSize="10" >
                                        <Columns>                           
                                            <asp:TemplateField HeaderText="Painting">
                                                <ItemTemplate>
                                                    <asp:HiddenField runat="server" ID="hdnID" Value='<%# Eval("id_CheckList") %>' />
                                                    <asp:Label runat="server" ID="lblStudio" Text='<%# Eval("Studio") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>                                            
                                            <asp:BoundField DataField="Date" HeaderText="Date" SortExpression="Date" />
                                            <asp:BoundField DataField="Files" HeaderText="Files" SortExpression="Files" />
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:ImageButton ID="btnDetail" runat="server" OnClick="btnDetail_Click"  ImageUrl="~/Images/Lupa.png" with="22px" Height="22px" />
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
                                    <asp:SqlDataSource ID="SqlDataSource_StudioCheckList" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetNumberOfFiles" SelectCommandType="StoredProcedure">
                                        <SelectParameters>
                                            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                                        </SelectParameters>
                                    </asp:SqlDataSource>
                            </div>
                        </div>
                    </div>                    
                </div>
                <div class="col-lg-6" runat="server" id="divEditPics" visible="false">
                    <div class="card " >
                        <div class="card-header border-secondary"  >
                            <h4><asp:Label runat="server" ID="lblTitle"></asp:Label></h4>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">                        
                                    <asp:GridView ID="GridViewPics" runat="server" AutoGenerateColumns="False" CssClass="table.m table-hover table-bordered "  DataSourceID="SqlDataSourceFiles"  AllowPaging="True" PageSize="10" >
                                        <Columns>             
                                            <asp:TemplateField HeaderText="Number">
                                                <ItemTemplate>
                                                    <asp:HiddenField runat="server" ID="hdnID" Value='<%# Eval("id_CheckList_File") %>' />
                                                    <asp:Label runat="server" ID="lblNumber" Text='<%# Eval("Number") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>                                            
                                             <asp:TemplateField HeaderText="">
                                                <ItemTemplate>                                                     
                                                    <button type="button" id="cmdImgRV" style="background-color:transparent; border-color:transparent;"  onserverclick="cmdImgRV_ServerClick"  runat="server"  UseSubmitBehavior="false">                                                     
                                                        <asp:Image ID="imgPic" runat="server" ImageUrl='<%# Bind("File") %>' Width="100px" Height="100px"  />
                                                    </button>  
                                                </ItemTemplate>
                                            </asp:TemplateField> 
                                            <asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:Button ID="btnDelete" runat="server" OnClick="btnDelete_Click" Text="Delete" CssClass="btn btn-danger"/>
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
                                    <asp:SqlDataSource ID="SqlDataSourceFiles" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetFileListCheckList" SelectCommandType="StoredProcedure">
                                        <SelectParameters>
                                            <asp:SessionParameter Name="id_CheckList" SessionField="id_CheckList" Type="Int32" /> 
                                        </SelectParameters>
                                    </asp:SqlDataSource>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <asp:HiddenField ID="hdnRow" runat="server" />

     <div id="modal_pic" class="modal fade">
        <div class="modal-dialog modal-md">            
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
        <div class="modal-dialog modal-md">            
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
                    <asp:Button ID="cmdConfirmContinue" runat="server" Text="Continue" CssClass="btn btn-primary form-control" OnClick="cmdConfirmContinue_Click"  UseSubmitBehavior="false" />                    
                    <button type="button" class="btn btn-secondary form-control" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>

     <asp:SqlDataSource ID="SqlDataSourceReports" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GetStudioGradedCheckListReports" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
