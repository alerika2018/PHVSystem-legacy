<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Mails.aspx.cs" Inherits="PHVManagement.Mails" ValidateRequest="false" %>
<%@ Register TagPrefix="ftb" Namespace="FreeTextBoxControls" Assembly="FreeTextBox" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    
    
    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">                                                      
            <div class="table-responsive">
                <div class="container">    
                            
                    <div class="row">
                        <div class="col-lg-4">
                            <div class="form-group row">
                                <div class="col-lg-3">
                                    <asp:Label ID="Label3" runat="server" Text="Subject" CssClass="text-primary" for="txtSubject"></asp:Label>
                                </div>
                                <div class="col-lg-9">   
                                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                        <ContentTemplate>
                                        <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" TextMode="MultiLine" Height="70px" ></asp:TextBox>                                                                        
                                        </ContentTemplate>  
                                    </asp:UpdatePanel>

                                </div>
                            </div>
                            <div class="form-group row">
                                <div class="col-lg-3">
                                    <asp:Label ID="Label1" runat="server" Text="Send to:" CssClass="text-primary" for="lstBoxEmployees"></asp:Label><br />
                                </div>
                                <div class="col-lg-9">
                                    <%--<asp:UpdatePanel ID="UpdatePanel4" runat="server">
                                        <ContentTemplate>--%>
                                            <asp:ListBox ID="lstBoxEmployees" runat="server" DataSourceID="SqlDataSourceEmployees" SelectionMode="Multiple" DataTextField="UserName" DataValueField="cmail" CssClass="selectpicker form-control" data-size="7" data-actions-box="true" title="Select at least 1 recipient" data-selected-text-format="count > 3"></asp:ListBox>
                                      <%--  </ContentTemplate>  
                                    </asp:UpdatePanel>--%>
                                </div>
                            </div>                    
                                <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                                        <ContentTemplate>
                            <div class="form-group row">
                                <div class="col-lg-6">                                    
                                    <asp:Button ID="btnAttachment" runat="server" Text="Add Attachment"  CssClass="btn btn-secondary form-control" OnClick="btnAttachment_Click"/> 
                                </div>
                                <div class="col-lg-6">
                                    <asp:Button ID="btnSend" runat="server" Text="Send Mail"  CssClass="btn btn-primary form-control" OnClick="btnSend_Click"/> 
                                </div>
                            </div>
                           
                            <div class="form-group row">
                                <div class="col-lg-12">
                                    <hr runat="server" id="line1" visible="false" />            
                                    <h6><asp:Label ID="lblMsgAttach" runat="server" CssClass="text-danger"></asp:Label></h6>                                    
                                      <style>                                        
                                        .ajax__fileupload_fileItemInfo{
                                                font-size:smaller;
                                        }
                                    </style>   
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
                                    <asp:Button ID="btnupload" runat="server" OnClick="btnupload_Click" Text="Save File" style="visibility :hidden " />
                                    <ajaxToolkit:AjaxFileUpload Visible="false" ID="AjaxFileUpload1" runat="server" AllowedFileTypes="pdf,doc,docx,xls,xlsx"  ClearFileListAfterUpload="true" MaximumNumberOfFiles="5" OnClientUploadComplete="uploadComplete"  OnUploadComplete="AjaxFileUpload1_UploadComplete"  />                                    
                                    <hr runat="server" id="line2" visible="false"/>
                                    <h3><asp:Label ID="lblMsgSent" runat="server" CssClass="text-danger"></asp:Label></h3>
                                </div>
                            </div>
                                </ContentTemplate>  
                                   <%-- <Triggers>
                                        <asp:PostBackTrigger ControlID="btnSend" />
                                    </Triggers>--%>
                            </asp:UpdatePanel>
    
                        </div>
                        <div class="col-lg-8">                    
                            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                            <ContentTemplate>
                            <ftb:FreeTextBox id="txtMessage" SupportFolder="~/FreeTextBoxFiles/" JavaScriptLocation="ExternalFile" ToolbarImagesLocation="ExternalFile" ButtonImagesLocation="ExternalFile" runat="server" EnableHtmlMode="True" />                                               
                            </ContentTemplate>  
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
    

    <asp:SqlDataSource ID="SqlDataSourceEmployees" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_MailToEmployees" SelectCommandType="StoredProcedure">
        <SelectParameters>
            <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource> 


</asp:Content>
