<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="PHVSystem.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>PHV Management</title>
    
    <link href="Content/bootstrap.css" rel="stylesheet" type="text/css" />    
   <meta name="viewport" content="width=device-width, initial-scale=1"/>
</head>

<body>           
    <form id="form1" runat="server" > 
      <%--  class="needs-validation"--%>
        <link href="fontawesome-free-5.15.1-web/css/all.css" rel="stylesheet" />
         <asp:ScriptManager runat="server">
            <Scripts>
                <%--To learn more about bundling scripts in ScriptManager see https://go.microsoft.com/fwlink/?LinkID=301884 --%>
                <%--Framework Scripts--%>
                <asp:ScriptReference Name="MsAjaxBundle" />
                <asp:ScriptReference Name="jquery" />
                <asp:ScriptReference Name="bootstrap" />
                <asp:ScriptReference Name="WebForms.js" Assembly="System.Web" Path="~/Scripts/WebForms/WebForms.js" />
                <asp:ScriptReference Name="WebUIValidation.js" Assembly="System.Web" Path="~/Scripts/WebForms/WebUIValidation.js" />
                <asp:ScriptReference Name="MenuStandards.js" Assembly="System.Web" Path="~/Scripts/WebForms/MenuStandards.js" />
                <asp:ScriptReference Name="GridView.js" Assembly="System.Web" Path="~/Scripts/WebForms/GridView.js" />
                <asp:ScriptReference Name="DetailsView.js" Assembly="System.Web" Path="~/Scripts/WebForms/DetailsView.js" />
                <asp:ScriptReference Name="TreeView.js" Assembly="System.Web" Path="~/Scripts/WebForms/TreeView.js" />
                <asp:ScriptReference Name="WebParts.js" Assembly="System.Web" Path="~/Scripts/WebForms/WebParts.js" />
                <asp:ScriptReference Name="Focus.js" Assembly="System.Web" Path="~/Scripts/WebForms/Focus.js" />
                <asp:ScriptReference Name="WebFormsBundle" />
                <%--Site Scripts--%>
            </Scripts>
         </asp:ScriptManager>  
        <style type="text/css">
            .form-round{
                border-radius: 10px;
            }
        </style>

         <div class="navbar fixed-top bg-dark">
             <ul class="nav navbar-nav flex-fill justify-content-center">
                 <li class="nav-item ">                      
        
                 </li>
             </ul>
         </div>

        <br /><br /><br />
        <br /><br />

    <div class="container-fluid">
        <div class="row">
            <div class="col-lg-4"></div>
            <div class="col-lg-4 mx-4 "  >
                <div class="text-center">
                <h2 class="card-title  text-dark ">Welcome to PHV System Management</h2>
                </div>
                <br />
                <asp:Panel runat="server" ID="PanelLogin" DefaultButton="lnkLogin" CssClass="mx-4">
                                <div class="row">               
                                    <div class="col-lg-12">
                                        <label class="text-primary" ><i class="fas fa-user fa-lg"></i>  User Name</label>
                                    </div>
                                    <div class="col-lg-12">
                                        <input id="txtUserName" runat="server" type="text" class="form-control form-round" placeholder="insert user name"  />
                                        <div class="invalid-feedback">Please provide a valid user name.</div>
                                    </div>  
                                </div>
                                <div class="row">
                                    <div class="col-lg-12">
                                        <label id="Label2" class="text-primary"><i class="fas fa-key fa-lg"></i>  Password</label>
                                    </div>
                                    <div class="col-lg-12">
                                        <input id="txtPassword" runat="server" type="password" class="form-control form-round" placeholder="insert password"/>
                                    </div>
                                </div>           
                                <div class="row">
                                    <div class="col-lg-12" style="height:10px;">
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-lg-12">
                                        <asp:LinkButton runat="server" CssClass="btn btn-primary btn-block form-round" ToolTip ="Search" ID="lnkLogin" OnClick="lnkLogin_Click" ><i class="fas fa-sign-out-alt fa-lg"></i>  Log in</asp:LinkButton>                               
                                        <br />
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-lg-12 text-center">
                                        <asp:label runat="server" id="lblMsg" Text="" CssClass="text-danger"></asp:label><br />
                                        <strong><asp:LinkButton ID="lnkForgotPass" runat="server" CssClass="text-primary" data-toggle="modal" data-target="#modal_password" OnClientClick="return false;" ><i class="fas fa-unlock-alt fa-lg"></i>  Forgot Password</asp:LinkButton></strong>
                                    </div>
                                </div>
                </asp:Panel>
            </div>
            <div class="col-lg-4"></div>
        </div>
    </div>

       <%-- <div class="row">
            <div class="col-lg-4"></div>
            <div class="col-lg-4 mx-2">
                <div class="card border-dark text-white" >
                        <div class="card-header bg-dark">
                            <h2 class="card-title">Welcome to PHV System Management</h2>
                        </div>
                        <div class="card-body" >
                            
                        </div>
                        <div class="card-footer bg-dark">
                        </div>
                    </div>


            </div>
            <div class="col-lg-4"></div>
        </div>--%>

        <%--<section class="h-100">
          <header class="container h-100">
            <div class="d-flex align-items-center justify-content-center h-100">
              <div class="d-flex flex-column">
       
                    
        
              </div>
            </div>
          </header>
        </section>--%>
      

        <br /><br />
          

       <div id="modal_password" class="modal fade" data-backdrop="static" data-keyboard="false">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-header">
                        <h4 class="modal-title text-primary">Forgot your password?</h4>
                        <button type="button" class="close" data-dismiss="modal">&times;</button>
                    </div>
                    <div class="modal-body">
                        <div class="for-group row">
                            <div class="col-2 text-right">
                                <asp:Label ID="lbl1" runat="server" CssClass="text-primary" Text="e-mail"></asp:Label>
                            </div>
                            <div class="col-6">
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="username@domain.xxx" required="required" pattern="[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,}$" title="please provide a valid email address"></asp:TextBox>
                            </div>
                            <div class="col-4">                              
                                <asp:Button ID="cmdRecover" runat="server" Text="Reset Password" CssClass="btn btn-primary" OnClick="cmdRecover_Click"  />                                 
                            </div>
                        </div>
                    </div>                      
                </div>
            </div>
        </div>
   
        <asp:Panel runat="server" DefaultButton="btnClose">
            <div id="modal_Msg" class="modal fade" data-backdrop="static" data-keyboard="false" >
                <div class="modal-dialog modal-dialog-centered modal-sm">            
                    <div class="modal-content">
                        <div class="modal-header">
                            <h4 class="modal-title text-primary">Message</h4>
                            <button type="button" class="close" data-dismiss="modal">&times;</button>
                        </div>
                        <div class="modal-body">                      
                            <asp:Label ID="lblMsgModal" runat="server" Text=""></asp:Label>
                        </div>
                        <div class="modal-footer">                    
                            <asp:Button type="button" runat="server" id="btnClose" class="btn btn-secondary" data-dismiss="modal" Text="Close" ></asp:Button>
                        </div>
                    </div>
                </div>        
        </div>
        </asp:Panel>
          
        <div class="navbar fixed-bottom bg-dark">
             <ul class="nav navbar-nav flex-fill justify-content-center">
                 <%--<li class="nav-item ">                      
                     <div id="siteseal" class="text-center  small">
                         <script type="text/javascript" src="https://seal.godaddy.com/getSeal?sealID=PEniBTKN3nMZusYDYLfImLYkhqF2zV78xu0fTsSO41qNmK1Unxvl"></script>
                     </div>
                     <div class="text-white text-center">
                         <br />
                         -- @Copyright 2019 --
                     </div>
                 </li>--%>
             </ul>
         </div>
             
         
      </form>
</body>
</html>

