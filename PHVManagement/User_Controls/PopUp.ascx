<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="PopUp.ascx.cs" Inherits="PHVManagement.User_Controls.PopUp" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>

 <link href="Content/bootstrap.css" rel="stylesheet" type="text/css" />

<%--        <asp:Panel ID="Msg" runat="server" CssClass="modalpopup" BackColor="White">
            <br />
            <table class="table_noframe">
                <tr>
                    <td>
                        <asp:Label ID="lblMsg" runat="server" Font-Bold="True" ForeColor="#993333"></asp:Label>
                    </td>
                    <td>
                        <asp:Image ID="Image1" runat="server" ImageUrl="~/Images/exc_mark.jpg" 
                            Height="28px" Width="28px" />
                    </td>
                </tr>
                <tr>
                    <td colspan="2">
                       <br />
                    </td>
                </tr>
                <tr>
                    <td colspan="2">
                        <asp:Button ID="cmdCloseMsg" runat="server" Text="Close" />
                    </td>
                </tr>
            </table>       
        </asp:Panel>--%>



<div id="Msg" runat="server" Cssclass="modal fade " style="width: 300px; height:150px; " >
    <div class="modal-dialog ">
        <div class="modal-content border-dark" style="background-color:white;">
            <div class="modal-header bg-dark">
                <h4 class="text-white">Message</h4>
            </div>
   
            <div class="modal-body">
                <div class="row">
                    <h5 class="text-seconday"><asp:Label ID="lblMsg" runat="server"> </asp:Label></h5>                    
                </div>
                <div class="row ">
                    <div class="col text-right">
                        <br />
                        <asp:Button ID="cmdCloseMsg" runat="server" Text="Close" cssclass="btn btn-primary btn-sm"/>
                    </div>
                </div>
            </div>
            <div class="modal-footer bg-dark">
                
            </div>
        </div>
     </div>
</div>

    

    <asp:Button ID="btnTarget" runat="server" Text="" Width="1" Height="1" BackColor="White" BorderStyle="Dotted" BorderWidth=".5" BorderColor="White" />
        <ajaxToolkit:ModalPopupExtender ID="Msg_ModalPopupExtender" runat="server" 
                           BehaviorID="MsgBox_ModalPopupExtender" 
                           OkControlID="cmdCloseMsg" PopupControlID="Msg" TargetControlID="btnTarget" BackgroundCssClass="modalBackground">
        </ajaxToolkit:ModalPopupExtender>
    
