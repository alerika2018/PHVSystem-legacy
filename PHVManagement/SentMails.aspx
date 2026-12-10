<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SentMails.aspx.cs" Inherits="PHVManagement.SentMails" ValidateRequest="false"  %>
<%@ Register TagPrefix="ftb" Namespace="FreeTextBoxControls" Assembly="FreeTextBox" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">
            <div class="table-responsive">
                <div class="container">
                    <div class="row">
                        <div class="col-lg-12">
                            
                            <asp:GridView ID="GridViewMails" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSourceList" CssClass="table.m table-hover table-bordered" AllowPaging="True" PagerSettings-PageButtonCount="40" PagerSettings-Position="TopAndBottom" PageSize="40">
                                <Columns>                                   
                                    <asp:TemplateField HeaderText="From">
                                        <ItemTemplate>
                                            <asp:HiddenField ID="hdnID" runat="server" Value='<%# Bind("id_mail") %>' ></asp:HiddenField>
                                            <asp:Label ID="From" runat="server" Text='<%# Bind("From") %>' ></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="From" HeaderText="From" SortExpression="From" />
                                    <asp:BoundField DataField="To" HeaderText="To" SortExpression="To" />
                                    <asp:BoundField DataField="Subject" HeaderText="Subject" SortExpression="Subject" />                                    
                                    <asp:BoundField DataField="Date" HeaderText="Date" SortExpression="Date" />
                                    <asp:BoundField DataField="Success" HeaderText="Success" ReadOnly="True" SortExpression="Success" />
                                    <asp:BoundField DataField="Sent by" HeaderText="Sent by" SortExpression="Sent by" />
                                    <asp:TemplateField>
                                        <ItemTemplate>
                                            <asp:ImageButton ID="cmdImg" runat="server" Height="40px" ImageUrl='~/Images/Lupa.png' Width="40px" CommandName="img" OnClick="cmdImg_Click" UseSubmitBehavior="false" ToolTip="View Content" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField>
                                        <ItemTemplate>
                                            <asp:ImageButton ID="cmdImgForward" runat="server" Height="40px" ImageUrl='~/Images/fordwardEmail.jpg' Width="50px" CommandName="img" OnClick="cmdImgForward_Click" UseSubmitBehavior="false" ToolTip="Forward Message" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <HeaderStyle CssClass="table-primary" />
                                <FooterStyle CssClass="table-primary" />
                                <RowStyle CssClass="" />    
                                <SelectedRowStyle CssClass="table-active" />
                                <PagerStyle CssClass="" />
                                <AlternatingRowStyle CssClass="" />    
                                <PagerSettings PageButtonCount="40" Position="TopAndBottom"></PagerSettings>
                            </asp:GridView>
                            <asp:SqlDataSource ID="SqlDataSourceList" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_SentMailsToArtist" SelectCommandType="StoredProcedure">
                                <SelectParameters>
                                    <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" />
                                </SelectParameters>
                            </asp:SqlDataSource>
                             <asp:HiddenField ID="hdnRow" runat="server" />

                            <div id="modal_Mail" class="modal fade" data-backdrop="static" data-keyboard="false" >
                                <div class="modal-dialog modal-lg">            
                                    <div class="modal-content">
                                        <div class="modal-header">           
                                            <h4><asp:label text="Email Content" runat="server" CssClass="text-primary"></asp:label></h4>
                                            <button type="button" class="close" data-dismiss="modal">&times;</button>
                                        </div>
                                        <div class="modal-body">                      
                                            <div class="row">
                                                <div class="col-lg-3"></div>
                                                <div class="col-lg-6">
                                                    <ftb:FreeTextBox id="txtMessage" SupportFolder="~/FreeTextBoxFiles/"  JavaScriptLocation="ExternalFile" ToolbarImagesLocation="ExternalFile" ButtonImagesLocation="ExternalFile" runat="server" ConvertHtmlSymbolsToHtmlCodes="True" Width="400" Height="300" />
                                                </div>
                                                <div class="col-lg-3"></div>
                                            </div>
                                            
                                        </div>
                                         <div class="modal-footer">                                           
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
         </div>
    </div>
</asp:Content>
