<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="account.aspx.cs" Inherits="PHVManagement.account" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">  
            <div class="form-group row">
                <div class="col-lg-2">
                    <asp:Label runat="server" Text="User" CssClass="text-primary" ID="lbl1"></asp:Label>
                </div>
                <div class="col-lg-10">
                    <asp:Label runat="server" CssClass="text-primary" ID="lblUser"></asp:Label>
                </div>
            </div>
            <div class="form-group row">
                <div class="col-lg-2">
                    <asp:Label runat="server" Text="Name" CssClass="text-primary" for="txtName"></asp:Label>
                </div>
                <div class="col-lg-10">
                    <asp:TextBox ID="txtName" runat="server" ReadOnly="true" class="form-control"></asp:TextBox>
                </div>
            </div>
            <div class="form-group row">
                <div class="col-lg-2">
                    <asp:Label runat="server" Text="eMail" CssClass="text-primary" For="txtMail"></asp:Label>
                </div>
                <div class="col-lg-10">
                    <asp:TextBox ID="txtMail" runat="server" class="form-control" type="email" placeholder="user@domian.xxx" required="required" pattern="[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,}$" title="please provide a valid email address"></asp:TextBox>
                </div>
            </div>
            <div class="form-group row">
                <div class="col-lg-2">
                    <asp:Label runat="server" Text="Mobile" CssClass="text-primary" For="txtMobile"></asp:Label>
                </div>
                <div class="col-lg-10">
                    <asp:TextBox ID="txtMobile" runat="server" class="form-control" onkeyup="PhoneFormat('MainContent_txtMobile')" maxlength="12" placeholder="###-###-####" pattern="\d{3}[\-]\d{3}[\-]\d{4}" title="use format ###-###-####" required="required"></asp:TextBox>
                </div>
            </div>               
            <div class="form-group row">
                <div class="col-lg-2">                                                
                    <asp:Label runat="server" Text="Birthday" CssClass="text-primary" for="ddlMonth"></asp:Label>
                </div>
                <div class="col-lg-5"> 
                    <asp:DropDownList ID="ddlMonth" runat="server" class="form-control" required="required">
                                                                <asp:ListItem Value=""></asp:ListItem>                                                                
                                                                <asp:ListItem value="1">Jan</asp:ListItem>
                                                                <asp:ListItem value="2">Feb</asp:ListItem>
                                                                <asp:ListItem value="3">Mar</asp:ListItem>
                                                                <asp:ListItem value="4">Apr</asp:ListItem>
                                                                <asp:ListItem value="5">May</asp:ListItem>
                                                                <asp:ListItem value="6">Jun</asp:ListItem>
                                                                <asp:ListItem value="7">Jul</asp:ListItem>
                                                                <asp:ListItem value="8">Agu</asp:ListItem>
                                                                <asp:ListItem value="9">Sep</asp:ListItem>
                                                                <asp:ListItem value="10">Oct</asp:ListItem>
                                                                <asp:ListItem value="11">Nov</asp:ListItem>
                                                                <asp:ListItem value="12">Dec</asp:ListItem>
                                                            </asp:DropDownList>      
                </div>
                <div class="col-lg-5"> 
                    <asp:DropDownList ID="ddlDay" runat="server" class="form-control" required="required">                                                            
                                                                <asp:ListItem Value="">Choose</asp:ListItem>
                                                                <asp:ListItem Value="1">1</asp:ListItem>
                                                                <asp:ListItem Value="2">2</asp:ListItem>
                                                                <asp:ListItem Value="3">3</asp:ListItem>
                                                                <asp:ListItem Value="4">4</asp:ListItem>
                                                                <asp:ListItem Value="5">5</asp:ListItem>
                                                                <asp:ListItem Value="6">6</asp:ListItem>
                                                                <asp:ListItem Value="7">7</asp:ListItem>
                                                                <asp:ListItem Value="8">8</asp:ListItem>
                                                                <asp:ListItem Value="9">9</asp:ListItem>
                                                                <asp:ListItem Value="10">10</asp:ListItem>
                                                                <asp:ListItem Value="11">11</asp:ListItem>
                                                                <asp:ListItem Value="12">12</asp:ListItem>
                                                                <asp:ListItem Value="13">13</asp:ListItem>
                                                                <asp:ListItem Value="14">14</asp:ListItem>
                                                                <asp:ListItem Value="15">15</asp:ListItem>
                                                                <asp:ListItem Value="16">16</asp:ListItem>
                                                                <asp:ListItem Value="17">17</asp:ListItem>
                                                                <asp:ListItem Value="18">18</asp:ListItem>
                                                                <asp:ListItem Value="19">19</asp:ListItem>
                                                                <asp:ListItem Value="20">20</asp:ListItem>
                                                                <asp:ListItem Value="21">21</asp:ListItem>
                                                                <asp:ListItem Value="22">22</asp:ListItem>
                                                                <asp:ListItem Value="23">23</asp:ListItem>
                                                                <asp:ListItem Value="24">24</asp:ListItem>
                                                                <asp:ListItem Value="25">25</asp:ListItem>
                                                                <asp:ListItem Value="26">26</asp:ListItem>
                                                                <asp:ListItem Value="27">27</asp:ListItem>
                                                                <asp:ListItem Value="28">28</asp:ListItem>
                                                                <asp:ListItem Value="29">29</asp:ListItem>
                                                                <asp:ListItem Value="30">30</asp:ListItem>
                                                                <asp:ListItem Value="31">31</asp:ListItem>
                                                            </asp:DropDownList>                                                         
                </div>
            </div>                                          
            <br />
            <asp:Panel ID="PanelAddress" runat="server">
                <div class="form-group row">
                    <div class="col-lg-2">                                                
                        <asp:label runat="server" class="text-primary" for="txtAddress" text="Address"></asp:label>
                     </div>
                     <div class="col-lg-12">
                        <asp:TextBox ID="txtAddress" runat="server" class="form-control" required="required"></asp:TextBox>                                                        
                     </div>
                </div>                                                
                <div class="form-group row">
                    <div class="col-lg-2">                                                
                        <label class="text-primary" for="txtZipcode">Zip code</label>
                    </div>
                    <div class="col-lg-6">
                        <asp:Textbox runat="server" id="txtZipcode" class="form-control" type="number" required="required" placeholder="#####" maxlength="5" pattern="[0-9]{5}" title="please enter a valid zip code"></asp:Textbox>
                    </div>
                </div>    
                <div class="form-group row">
                    <div class="col-lg-2">                                                
                        <asp:Label runat="server" class="text-primary" for="txtCity" text="City"></asp:Label>
                    </div>
                    <div class="col-lg-10">
                        <asp:TextBox id="txtCity" runat="server" type="text" class="form-control" required="required"></asp:TextBox>                                                        
                    </div>
                </div>
                <div class="form-group row">
                    <div class="col-lg-2">
                        <label class="text-primary" for="ddlState">State</label>
                    </div>
                    <div class="col-lg-10">
                        <asp:DropDownList CssClass="form-control" ID="ddlStates" runat="server" DataSourceID="SQDSStates" DataTextField="state" DataValueField="id_state" AppendDataBoundItems="True" required="required">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                        <asp:SqlDataSource ID="SQDSStates" runat="server" ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" SelectCommand="Spd_States" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                    </div>                                            
                </div>
            </asp:Panel>
            <div class="form-group row">
                <div class="col-lg-12">
                    <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-primary form-control" OnClick="btnSave_Click" />
                </div>
            </div>
        </div>
    </div>
                        <div id="modal_message" class="modal fade" data-backdrop="static" data-keyboard="false" >
                            <div class="modal-dialog modal-sm">            
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h4 class="modal-title text-primary">Message</h4>
                                        <button type="button" class="close" data-dismiss="modal">&times;</button>
                                    </div>
                                    <div class="modal-body">                      
                                        <asp:Label ID="lblMsg" runat="server" Text=""></asp:Label>
                                    </div>
                                     <div class="modal-footer">                    
                                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                                    </div>
                                </div>
                            </div>        
                         </div>
         

</asp:Content>
