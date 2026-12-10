<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Payments.aspx.cs" Inherits="PHVManagement.Payments" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
     <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">   
            <div class="table-responsive"> 
            <div class="container">
                <div class="row">
                    <div class="col-lg-12">
                                                   
                            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                <ContentTemplate>  
                                    <div class="row">
                                        <div class="col-lg-1"></div>
                                        <div class="col-lg-10 ">
                                            <asp:Label runat="server" Text="General Payments Parameters" CssClass="alert-secondary"></asp:Label>
                                            <asp:GridView ID="GridGeneralPayments" runat="server" CssClass="table.m table-hover table-bordered" AutoGenerateColumns="False" DataSourceID="SqlDataSourceGeneralPayments" >
                                                <Columns>
                                                    <asp:TemplateField HeaderText="Type Class">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblTypeClass" runat="server" Text='<%# Bind("[Type Class]", "{0:N}") %>' ></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Artist Payment">
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txtArtistPayment" runat="server" Text='<%# Bind("[Artist Payment]", "{0:N}") %>' Width="80px"  MaxLength="6"></asp:TextBox>
                                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" ControlToValidate="txtArtistPayment" runat="server" ErrorMessage="Error!" ValidationExpression="^[0-9]\d*(\.\d+)?$" ForeColor="Red"></asp:RegularExpressionValidator>        
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Assistant Payment">
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txtAssistantPayment" runat="server"  Text='<%# Bind("[Assistant Payment]", "{0:N}") %>' Width="80px"  MaxLength="6"></asp:TextBox>
                                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" ControlToValidate="txtAssistantPayment" runat="server" ErrorMessage="Error!" ValidationExpression="^[0-9]\d*(\.\d+)?$" ForeColor="Red"></asp:RegularExpressionValidator>        
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="PreSketch">                        
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txtPreSketchPayment" runat="server" Text='<%# Bind("PreSketch", "{0:N}") %>' Width="80px"  MaxLength="6"></asp:TextBox>
                                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator3" ControlToValidate="txtPreSketchPayment" runat="server" ErrorMessage="Error!" ValidationExpression="^[0-9]\d*(\.\d+)?$" ForeColor="Red"></asp:RegularExpressionValidator>        
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="PrePaint">                        
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txtPrePaintPayment" runat="server" Text='<%# Bind("PrePaint", "{0:N}") %>' Width="80px"  MaxLength="6"></asp:TextBox>          
                                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator4" ControlToValidate="txtPrePaintPayment" runat="server" ErrorMessage="Error!" ValidationExpression="^[0-9]\d*(\.\d+)?$" ForeColor="Red"></asp:RegularExpressionValidator>        
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Artist Offsite Hour">                        
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txtArtistOffsiteHour" runat="server" Text='<%# Bind("mPaymentArtistOffsiteHour", "{0:N}") %>' Width="80px"  MaxLength="6"></asp:TextBox>          
                                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator5" ControlToValidate="txtArtistOffsiteHour" runat="server" ErrorMessage="Error!" ValidationExpression="^[0-9]\d*(\.\d+)?$" ForeColor="Red"></asp:RegularExpressionValidator>        
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Assistant Offsite Hour">                        
                                                        <ItemTemplate>
                                                            <asp:TextBox ID="txtAsistantOffsiteHour" runat="server" Text='<%# Bind("mPaymentAsistantOffsiteHour", "{0:N}") %>' Width="80px"  MaxLength="6"></asp:TextBox>          
                                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator6" ControlToValidate="txtAsistantOffsiteHour" runat="server" ErrorMessage="Error!" ValidationExpression="^[0-9]\d*(\.\d+)?$" ForeColor="Red"></asp:RegularExpressionValidator>        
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
                                        <div class="col-lg-1"></div>
                                    </div>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                            <br />
                            <div class="row">
                                <div class="col-lg-12 text-center">
                                    <asp:Button ID="cmdUpdate" runat="server" Text="Update Parameters" class="btn btn-primary form-control" OnClick="cmdUpdate_Click" UseSubmitBehavior="false" />
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-lg-1"></div>
                                <div class="col-lg-10 ">
                                       <asp:Label runat="server" id="lblSecondGrid" Text="Payments Parameters By Artist" CssClass="alert-secondary"></asp:Label>
                                        <asp:GridView ID="GridViewByArtist" runat="server" CssClass="table.m table-hover table-bordered"  AutoGenerateColumns="False" DataSourceID="SqlDataSourcePaymentsByArtist" >
                                            <Columns>
                                                <asp:TemplateField HeaderText="Artist">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblArtist" runat="server" Text='<%# Eval("[Artist]") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Type Class">
                                                    <ItemTemplate>                                
                                                        <asp:Label ID="lblTypeClass" runat="server" Text='<%# Eval("[Type Class]") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:BoundField DataField="Artist Payment" HeaderText="Artist Payment" SortExpression="Artist Payment" DataFormatString="{0:0.00}" />
                                                <asp:BoundField DataField="Assistant Payment" HeaderText="Assistant Payment" SortExpression="Assistant Payment" DataFormatString="{0:0.00}" />
                                                <asp:BoundField DataField="PreSketch" HeaderText="PreSketch" SortExpression="PreSketch" DataFormatString="{0:0.00}" />
                                                <asp:BoundField DataField="PrePaint" HeaderText="PrePaint" SortExpression="PrePaint" DataFormatString="{0:0.00}" />
                                                <asp:BoundField DataField="Artist Offsite Hour" HeaderText="Artist Offsite Hour" SortExpression="Artist Offsite Hour" DataFormatString="{0:0.00}" />
                                                <asp:BoundField DataField="Assistant Offsite Hour" HeaderText="Assistant Offsite Hour" SortExpression="Assistant Offsite Hour" DataFormatString="{0:0.00}" />
                                                <asp:TemplateField>
                                                    <ItemTemplate>
                                                        <asp:Button ID="cmdDelete" runat="server" onclick="cmdDelete_Click" UseSubmitBehavior="false" Text="Delete" CssClass="btn btn-danger"  />                                            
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
                                <div class="col-lg-1"></div>
                            </div>
                            <br />
                        
                            <div class="card border-info mb-3 " >
                                <div class="card-header bg-primary text-white" style="height:32px;"  >Add Payment Parameters By Artist</div>
                                    <div class="card-body"> 
                                        <div class="form-row">
                                            <div class="col-lg-2"></div>
                                            <div class="col-lg-2">
                                                <asp:Label ID="Label2" runat="server" Text="Artist" CssClass="text-primary" for="ddlArtists"></asp:Label>
                                            </div>
                                            <div class="col-lg-2">
                                                <asp:DropDownList ID="ddlArtists" runat="server" AppendDataBoundItems="True" DataSourceID="SqlDataSourceArtists" DataTextField="cnameartist" DataValueField="id_artist" required="required" CssClass="form-control">
                                                    <asp:ListItem Value="">Select</asp:ListItem>
                                                </asp:DropDownList> 
                                            </div>
                                            <div class="col-lg-2">
                                                <asp:Label ID="Label3" runat="server" Text="Type Class" CssClass="text-primary" for="ddlTypeClass"></asp:Label>
                                            </div>
                                            <div class="col-lg-2">
                                                <asp:DropDownList ID="ddlTypeClass" runat="server" AppendDataBoundItems="True" DataSourceID="SqlDataSourceTypeClass" DataTextField="cTypeClass" DataValueField="id_TypeClass" required="required" CssClass="form-control">
                                                    <asp:ListItem Value="">Select</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                            <div class="col-lg-2"></div>
                                        </div>
                                        <div class="form-row">
                                            <div class="col-lg-2"></div>
                                            <div class="col-lg-2">
                                                <asp:Label ID="Label4" runat="server" Text="Artist Payment" CssClass="text-primary" for="txtArtistPayment"></asp:Label>
                                            </div>
                                            <div class="col-lg-2">
                                                <asp:TextBox ID="txtArtistPayment" runat="server" CssClass="form-control" type="number" min="1" step=".01" placeholder="###.##" title="use format ##.## or ###.##" pattern="^[0-9]\d*(\.\d+)?$" required="required"></asp:TextBox>
                                               <%-- <asp:RegularExpressionValidator ID="RegularExpressionValidator11" ControlToValidate="txtArtistPayment" runat="server" ErrorMessage="Error!" ValidationExpression="^[0-9]\d*(\.\d+)?$" ForeColor="Red"></asp:RegularExpressionValidator>--%>        
                                            </div>
                                            <div class="col-lg-2">
                                                <asp:Label ID="Label5" runat="server" Text="Assistant Payment" CssClass="text-primary" For="txtAssistantPayment"></asp:Label>
                                            </div>
                                            <div class="col-lg-2">
                                                <asp:TextBox ID="txtAssistantPayment" runat="server" CssClass="form-control" type="number" min="1" step=".01" placeholder="###.##" title="use format ##.## or ###.##" pattern="^[0-9]\d*(\.\d+)?$" required="required"></asp:TextBox>
                                                <%--<asp:RegularExpressionValidator ID="RegularExpressionValidator7" ControlToValidate="txtAssistantPayment" runat="server" ErrorMessage="Error!" ValidationExpression="^[0-9]\d*(\.\d+)?$" ForeColor="Red"></asp:RegularExpressionValidator>--%>        
                                            </div>
                                            <div class="col-lg-2"></div>
                                        </div>
                                        <div class="form-row">
                                            <div class="col-lg-2"></div>
                                            <div class="col-lg-2">
                                                <asp:Label ID="Label6" runat="server" Text="PreSketch Payment" CssClass="text-primary" For="txtPreSketchPayment"></asp:Label>
                                            </div>
                                            <div class="col-lg-2">
                                                <asp:TextBox ID="txtPreSketchPayment" runat="server" CssClass="form-control" type="number" min="1" step=".01" placeholder="###.##" title="use format ##.## or ###.##" pattern="^[0-9]\d*(\.\d+)?$" required="required"></asp:TextBox>
                                                <%--<asp:RegularExpressionValidator ID="RegularExpressionValidator8" ControlToValidate="txtPreSketchPayment" runat="server" ErrorMessage="Error!" ValidationExpression="^[0-9]\d*(\.\d+)?$" ForeColor="Red"></asp:RegularExpressionValidator>--%>        
                                            </div>
                                            <div class="col-lg-2">
                                                <asp:Label ID="Label7" runat="server" Text="PrePaint Payment" CssClass="text-primary" for="txtPrePaintPayment"></asp:Label>
                                            </div>
                                            <div class="col-lg-2">
                                                <asp:TextBox ID="txtPrePaintPayment" runat="server" CssClass="form-control" type="number" min="1" step=".01" placeholder="###.##" title="use format ##.## or ###.##" pattern="^[0-9]\d*(\.\d+)?$" required="required"></asp:TextBox>
                                                <%--<asp:RegularExpressionValidator ID="RegularExpressionValidator9" ControlToValidate="txtPrePaintPayment" runat="server" ErrorMessage="Error!" ValidationExpression="^[0-9]\d*(\.\d+)?$" ForeColor="Red"></asp:RegularExpressionValidator>--%>        
                                            </div>
                                            <div class="col-lg-2"></div>
                                        </div>
                                        <div class="form-row">
                                            <div class="col-lg-2"></div>
                                            <div class="col-lg-2">
                                                <asp:Label ID="Label8" runat="server" CssClass="text-primary" Text="Artist Offsite Hour" for="txtArtistOffsiteHour"></asp:Label>
                                            </div>
                                            <div class="col-lg-2">
                                                <asp:TextBox ID="txtArtistOffsiteHour" runat="server" CssClass="form-control" type="number" min="1" step=".01" placeholder="###.##" title="use format ##.## or ###.##" pattern="^[0-9]\d*(\.\d+)?$" required="required"></asp:TextBox>
                                                <%--<asp:RegularExpressionValidator ID="RegularExpressionValidator10" ControlToValidate="txtArtistOffsiteHour" runat="server" ErrorMessage="Error!" ValidationExpression="^[0-9]\d*(\.\d+)?$" ForeColor="Red"></asp:RegularExpressionValidator>--%>        
                                            </div>
                                            <div class="col-lg-2">
                                                <asp:Label ID="Label9" runat="server" CssClass="text-primary" Text="Assistant Offsite Hour" for="txtAssistantOffsiteHour"></asp:Label>
                                            </div>
                                            <div class="col-lg-2">
                                                <asp:TextBox ID="txtAssistantOffsiteHour" runat="server" CssClass="form-control" type="number" min="1" step=".01" placeholder="###.##" title="use format ##.## or ###.##" pattern="^[0-9]\d*(\.\d+)?$" required="required"></asp:TextBox>
                                                <%--<asp:RegularExpressionValidator ID="RegularExpressionValidator12" ControlToValidate="txtAssistantOffsiteHour" runat="server" ErrorMessage="Error!" ValidationExpression="^[0-9]\d*(\.\d+)?$" ForeColor="Red"></asp:RegularExpressionValidator>--%>        
                                            </div>
                                            <div class="col-lg-2"></div>
                                        </div>
                                        <br />
                                        <div class="form-row">
                                            <div class="col-lg-12 text-center">
                                                <asp:Button ID="cmdAddParameterByArtist" runat="server" Text="Save/Update" OnClick="cmdAddParameterByArtist_Click" CssClass="btn btn-primary form-control" />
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
                                           <asp:Button ID="cmdDeleteAllPaymentsSameArtist" runat="server" Text="Delete all payment parameters for this artist" CssClass="btn btn-danger form-control" OnClick="cmdDeleteAllPaymentsSameArtist_Click"  UseSubmitBehavior="false" Visible="false"/>
                                           <button type="button" class="btn btn-secondary form-control" data-dismiss="modal">Close</button>
                                            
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

                        <asp:SqlDataSource ID="SqlDataSourceTypeClass" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_CatalogTypeClasses" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                        <asp:SqlDataSource ID="SqlDataSourceArtists" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_CatalogArtist" SelectCommandType="StoredProcedure">
                            <SelectParameters>
                                <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                            </SelectParameters>
                        </asp:SqlDataSource>
                        <asp:SqlDataSource ID="SqlDataSourceGeneralPayments" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_GeneralPayments" SelectCommandType="StoredProcedure">
                                <SelectParameters>
                                    <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                                </SelectParameters>
                            </asp:SqlDataSource>
                        <asp:SqlDataSource ID="SqlDataSourcePaymentsByArtist" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_BS_PaymentsByArtist" SelectCommandType="StoredProcedure">
                            <SelectParameters>
                                    <asp:SessionParameter Name="id_system" SessionField="id_system" Type="Int32" /> 
                            </SelectParameters>
                        </asp:SqlDataSource>
                            <asp:HiddenField ID="hdnRow" runat="server" />
                        </div>
                    </div>
                </div>                          
            </div>            
         </div>
    </div>
</asp:Content>

