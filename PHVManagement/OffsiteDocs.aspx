<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="OffsiteDocs.aspx.cs" Inherits="PHVManagement.OffsiteDocs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
     <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">        
            <%--<asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>    --%>          
            <div class="table-responsive">
                         <div class="container">
                            <div class="row">
                              <div class="col-md-12">
                                
                                    <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" AllowSorting="True" CssClass="table.sm table-hover table-bordered table-condensed">
                                         <Columns>
                                            <asp:TemplateField HeaderText="Name">
                                            <ItemTemplate><asp:Label ID="lblName" runat="server" Text='<%#Eval("Name")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="File Length">
                                            <ItemTemplate><asp:Label ID="lblLen" runat="server" Text='<%#Eval("Length")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="File Extention">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblFileType" runat="server" Text='<%#Eval("Extension")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Creation Date & Time">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblDateTime" runat="server" Text='<%#Eval("CreationTime")%>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                             <asp:TemplateField>
                                                 <ItemTemplate>
                                                     <asp:ImageButton ID="cmdDownload" runat="server" Height="20px" ImageUrl="~/Images/icon.download.gif"  ToolTip="Download" Width="20px" onclick="cmdDownload_Click"/>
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
                          </div>
                    <%--</ContentTemplate>
            </asp:UpdatePanel>--%>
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
</asp:Content>
