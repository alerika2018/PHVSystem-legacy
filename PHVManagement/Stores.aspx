<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Stores.aspx.cs" Inherits="PHVManagement.Stores" %>



<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
     
    <div class="card border-dark " >
    <div class="card-header bg-dark text-white" style="height:32px;" ></div>
    <div class="card-body">
        

              <div class="table-responsive">  
         <div class="container">
            <div class="row">
              <div class="col-md-12">
                    <asp:GridView ID="GridStores" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSourceStores" CssClass="table table-hover table-bordered table-condensed" OnRowCommand="GridStores_RowCommand" >
                         <Columns>     
                            <asp:TemplateField HeaderText="Studio">
                                <ItemTemplate>
                                    <asp:Label ID="lblStore" Width="80px" runat="server" Text='<%# Bind("Store") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Address">
                                <ItemTemplate>                   
                                    <textarea id="txtaddress" runat="server" type="text"  style="width:150px" value='<%# Bind("Address") %>' required/>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="State">
                                <ItemTemplate>
                                    <asp:DropDownList ID="ddlStates" runat="server" DataSourceID="SqlDataSource1" 
                                        DataTextField="cstate" DataValueField="id_state" 
                                        SelectedValue='<%# Bind("id_state") %>' AppendDataBoundItems="True">
                                        <asp:ListItem Value="0">Select</asp:ListItem>
                                    </asp:DropDownList>
                                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                                        ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" 
                                        SelectCommand="select id_state,cstate from cat_states"></asp:SqlDataSource>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="City">
                                <ItemTemplate>
                                    <input id="txtCity" type="text" style="Width:100px;" runat="server" value='<%# Bind("City") %>' required />                    
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Zip">
                                <ItemTemplate>
                                    <asp:TextBox id="txtZip" type="number" style="Width:70px;"  maxlength="5" runat="server" Text='<%# Bind("Zip") %>' required="required" pattern="[0-9]{5}" title="please enter a valid zip code"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Phone">
                                <ItemTemplate>
                                    <input id="txtPhone" type="text" style="Width:100px;" runat="server" value='<%# Bind("Phone") %>' required/>                              
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Mail" >
                                <ItemTemplate >
                                    <asp:TextBox id="txtMail"  type="email" runat="server" Text='<%# Bind("Mail") %>' required="required" pattern="[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,}$" title="please provide a valid email address"></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>                    
                            <asp:TemplateField>
                                <ItemTemplate>
                                   
                                    <asp:ImageButton ID="btnUpdate" runat="server" ImageUrl="~/Images/refresh.png" onclick="btnUpdate_Click" ToolTip="Update"  Width="20" Height="20" CommandName="Up" data-toggle="modal" data-target="#modal_Msg"/>
                                    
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
          <asp:HiddenField ID="hdnRow" runat="server" />
        <asp:SqlDataSource ID="SqlDataSourceStores" runat="server" 
            ConnectionString="<%$ ConnectionStrings:db_phvConnectionString %>" 
            SelectCommand="Spd_BS_Stores" SelectCommandType="StoredProcedure">
            <SelectParameters>
                <asp:SessionParameter Name="id_System" SessionField="id_system" Type="Int32" />
            </SelectParameters>
            </asp:SqlDataSource>       
        

         </div>


        
    <div id="modal_Msg" class="modal fade" data-backdrop="static" data-keyboard="false" >
        <div class="modal-dialog modal-sm">            
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title text-primary">Mensaje</h4>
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
   

</asp:Content>
