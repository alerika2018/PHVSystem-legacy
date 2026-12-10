<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Password.aspx.cs" Inherits="PHVManagement.Password" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="card border-dark " >
        <div class="card-header bg-dark text-white" style="height:32px;" ></div>
        <div class="card-body">         
            <div class="table-responsive">
                <asp:Panel runat="server" DefaultButton="cmdSave">
                <div class="container">
                    <div class="form-group row">
                        <div class="col-lg-2">
                            <asp:Label CssClass="text-primary" Text="Current Password:" runat="server"></asp:Label>
                        </div>
                        <div class="col-lg-10">
                            <asp:TextBox runat="server" ID="txtPassword" CssClass="form-control" required="required"></asp:TextBox>
                        </div>
                    </div>
                    <div class="form-group row">
                        <div class="col-lg-2">
                            <asp:Label CssClass="text-primary" Text="New Password:" runat="server"></asp:Label>
                        </div>
                        <div class="col-lg-10">
                            <asp:TextBox runat="server" ID="txtNewPassword" CssClass="form-control" TextMode="Password" required="required"></asp:TextBox>                                                
                            <ajaxToolkit:PasswordStrength ID="txtNewPassword_PasswordStrength" runat="server"  Enabled="True" MinimumLowerCaseCharacters="1" MinimumNumericCharacters="1" MinimumSymbolCharacters="1" MinimumUpperCaseCharacters="1" PreferredPasswordLength="8" TargetControlID="txtNewPassword" BehaviorID="txtNewPassword_PasswordStrength" DisplayPosition="BelowRight"  HelpHandlePosition="BelowLeft" />  
                        </div>
                    </div>                                                        
                    <div class="form-group row">
                        <div class="col-lg-2">
                            <asp:Label CssClass="text-primary" Text="Confirm New Password:" runat="server"></asp:Label>
                        </div>
                        <div class="col-lg-10">
                            <asp:TextBox ID="txtConfirm" runat="server" TextMode="Password" CssClass="form-control" required="required"></asp:TextBox>                           
                        </div>
                    </div>                    
                    <div class="form-group row">        
                        <div class="col-lg-12 text-center">
                            <asp:Button ID="cmdSave" runat="server" Text="Change Password" CssClass="brn btn-primary form-control" OnClick="cmdSave_Click" />
                        </div>
                    </div>              
                </div>
                </asp:Panel>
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
  
</asp:Content>
