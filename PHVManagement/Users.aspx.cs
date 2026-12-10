using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using PHVSystem.App_Code;

namespace PHVManagement
{
    public partial class Users : System.Web.UI.Page
    {
        SqlConnection oConSQL;
        SqlDataReader dr;
        Conn conn = new Conn();
        string sSQL;
        Functions func = new Functions();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack == false)
            {
                if (Convert.ToString(Session["browser"]) != "InternetExplorer") //& Convert.ToString(Session["browser"]) != "Firefox")
                {
                    divEndDateButton.Attributes.Remove("class");
                    divEndDateButton.Attributes.Add("class", "");
                    divEndDate.Attributes.Remove("Class");
                    divEndDate.Attributes.Add("class", "col-lg-10");
                    imgEndDate.Visible = false;
                    CalendarExtender1.TargetControlID = "";
                    CalendarExtender1.TargetControlID = "hdnDateExtender";
                }
            }
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                PanelDates.Visible = true;
                lblTitle.Text = "Edit User";
                CleanControls();

               oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_GetUserInformation " + Session["id_system"] + ",'" + GridViewUsers.Rows[Convert.ToInt32(hdnRow.Value)].Cells[1].Text + "'" ;
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                txtUserName.ReadOnly = true;
                txtUserName.Text = Convert.ToString( dr["cuser"]);
                txtFullName.Text = Convert.ToString(dr["cnameuser"]);
                txtMobile.Value = Convert.ToString(dr["ccellphone"]);
                txtEmail.Text = Convert.ToString(dr["cmail"]);
                ddlDay.SelectedIndex = ddlDay.Items.IndexOf(ddlDay.Items.FindByValue(Convert.ToString(dr["birthday"])));
                ddlMonth.SelectedIndex = ddlMonth.Items.IndexOf(ddlMonth.Items.FindByValue(Convert.ToString(dr["birthmonth"])));
                ddlArtist.SelectedIndex = ddlArtist.Items.IndexOf(ddlArtist.Items.FindByValue(Convert.ToString(dr["id_artist"])));
                txtDoorCode.Text = Convert.ToString(dr["icodedoor"]);
                ddlProfiles.SelectedIndex = ddlProfiles.Items.IndexOf(ddlProfiles.Items.FindByValue(Convert.ToString(dr["id_profile"])));
                if (Convert.ToInt32(dr["bViewEveryoneInfo"]) == 1)
                {
                    chkViewEveryOneInfo.Checked = true;
                }
                else
                {
                    chkViewEveryOneInfo.Checked = false;
                }
                if (Convert.ToInt32(dr["bBonusForPrivateParty"]) == 1)
                {
                    chkBonusPrivateParty.Checked = true;
                }
                else
                {
                    chkBonusPrivateParty.Checked = false;
                }                
                txtInitDate.Text = Convert.ToString(dr["dInitDate"]);
               
                dr.Close();

                if (Convert.ToString(Session["browser"]) != "InternetExplorer") //& Convert.ToString(Session["browser"]) != "Firefox")
                {
                    
                    CalendarExtender1.TargetControlID = "";
                    CalendarExtender1.TargetControlID = "hdnDateExtender";
                }

                conn.SQLCloseConnection(oConSQL);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Edit').modal('show');", true);
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
        protected void ddlArtist_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                oConSQL= conn.SQLOpenConnection();
                sSQL = "Spd_GetDataByArtist " + ddlArtist.SelectedItem.Value;
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                if (dr["cnameartist"] != System.DBNull.Value) { txtFullName.Text = Convert.ToString(dr["cnameartist"]); }
                if (dr["ccellphone"] != System.DBNull.Value) { txtMobile.Value = Convert.ToString(dr["ccellphone"]); }
                if (dr["cmail"] != System.DBNull.Value) { txtEmail.Text = Convert.ToString(dr["cmail"]); }
                if (dr["BirthDay"] != System.DBNull.Value) { ddlDay.SelectedIndex = ddlDay.Items.IndexOf(ddlDay.Items.FindByValue(Convert.ToString(dr["BirthDay"]))); }
                if (dr["BirthMonth"] != System.DBNull.Value) { ddlMonth.SelectedIndex = ddlMonth.Items.IndexOf(ddlMonth.Items.FindByValue(Convert.ToString(dr["BirthMonth"]))); }
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void btnClose_Click(object sender, EventArgs e)
        {
            ScriptManager.RegisterStartupScript(this.Page, this.Page.GetType(), "Pop", "$('#modal_Edit').modal('hide');", true);
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string sBirthday = "";
            Int32 iViewAllInfo = 0, iBonusPP = 0;
            try
            {
                
                if (txtUserName.ReadOnly == true)
                {
                    //Edit
                    if (lblMsgEndDate.Text == "Please review the initial and ending dates.")
                    {
                        return;
                    }
                    string id_artist = "0";
                    if (ddlArtist.SelectedItem.Value != "")
                    {
                        id_artist = ddlArtist.SelectedItem.Value;
                    }
                    oConSQL = conn.SQLOpenConnection();
                    sBirthday = Convert.ToString(ddlMonth.Items[ddlMonth.SelectedIndex].Value) + "/" + Convert.ToString(ddlDay.Items[ddlDay.SelectedIndex].Value) + "/1900";                    
                    if (chkViewEveryOneInfo.Checked) { iViewAllInfo = 1; }
                    if (chkBonusPrivateParty.Checked) { iBonusPP = 1; }
                    sSQL = "Spd_BS_EditUser '" + txtUserName.Text.Trim().Replace("'", "") + "'," + id_artist + ",'" + txtFullName.Text.Trim().Replace("'", "");
                    sSQL += "','" + txtMobile.Value + "','" + txtEmail.Text + "','" + sBirthday + "','" + txtDoorCode.Text + "'," + ddlProfiles.SelectedItem.Value;
                    sSQL += "," + Convert.ToString(iViewAllInfo) + "," + Convert.ToString(iBonusPP) + "," + Session["id_system"] + ",'" + txtEndDate.Text + "'";
                    conn.SQLExecCommand(oConSQL, sSQL);
                    conn.SQLCloseConnection(oConSQL);
                    CleanControls();
                    SqlDataSourceUsers.DataBind();
                    GridViewUsers.DataBind();
                    lblMsgModal.Text = "User Updated";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }
                else
                {
                    //new user         

                    if (lblMsgUser.Text == "User name is already taken, try another one." || lblMsgName.Text == "This person has already a user name.")
                    {
                        return;
                    }

                    //Int32 iExists;
                    //txtUserName.Text = txtUserName.Text.Trim().Replace("'", "");
                    //sSQL = "Spd_BS_CheckName_User '" + txtUserName.Text + "'," + Session["id_system"];
                    //dr = conn.SQLOpenRd(oConSQL, sSQL);
                    //dr.Read();
                    //iExists = dr.GetInt32(0);
                    //dr.Close();
                    //if (iExists == 1)
                    //{
                    //    conn.SQLCloseConnection(oConSQL);
                    //    lblMsg.Text = "User name is already taken, try another one.";
                    //    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_message').modal('show');", true);
                    //    return;
                    //}
                    //sSQL = "Spd_BS_CheckFullName_ForUser '" + txtFullName.Text.Trim().Replace("'","") + "'," + Session["id_system"];
                    //dr = conn.SQLOpenRd(oConSQL, sSQL);
                    //dr.Read();
                    //iExists = dr.GetInt32(0);
                    //dr.Close();
                    //if (iExists == 1)
                    //{
                    //    conn.SQLCloseConnection(oConSQL);                        
                    //    lblMsg.Text = "This person has already a user name.";
                    //    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_message').modal('show');", true);
                    //    return;
                    //}
                    oConSQL = conn.SQLOpenConnection();
                    sBirthday = Convert.ToString(ddlMonth.Items[ddlMonth.SelectedIndex].Value) + "/" + Convert.ToString(ddlDay.Items[ddlDay.SelectedIndex].Value) + "/1900" ;                    
                    if (chkViewEveryOneInfo.Checked) { iViewAllInfo = 1; }
                    if (chkBonusPrivateParty.Checked) { iBonusPP = 1; }
                    string sid_artist = "0";
                    if (ddlArtist.SelectedItem.Value != "")
                    {
                        sid_artist = ddlArtist.SelectedItem.Value;
                    }

                    sSQL = "Spd_BS_AddNewUser '" + txtUserName.Text.Trim().Replace("'","") + "'," + sid_artist + ",'" + txtFullName.Text.Trim().Replace("'","");
                    sSQL += "','" + txtMobile.Value + "','" + txtEmail.Text + "','" + sBirthday + "','" + txtDoorCode.Text + "'," + ddlProfiles.SelectedItem.Value ;
                    sSQL += "," + Convert.ToString(iViewAllInfo) + "," + Convert.ToString(iBonusPP) + "," + Session["id_user"] + "," + Session["id_system"];

                    conn.SQLExecCommand(oConSQL, sSQL);
                    conn.SQLCloseConnection(oConSQL);
                    SqlDataSourceUsers.DataBind();
                    GridViewUsers.DataBind();
                    Functions func = new Functions();
                    string sEmailMsg = "";
                    string vbCrLf = System.Environment.NewLine;
                    string[] sEmailPassDefault = func.GetStudioEmailPasswordAddressDefault(Convert.ToInt32(Session["id_system"]));
                    
                    if (sEmailPassDefault[0]!= "" & sEmailPassDefault[1] != "")
                    {
                        
                        string sBody = "<font color=#336699><b>Hi " + Convert.ToString(txtFullName.Text.Trim()) + " </b> </font>";
                        sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>You have a new user and password to access the website www.phvsystem.com</b></b></b></b></b></b></b>";
                        sBody = sBody + vbCrLf + vbCrLf + "<br></br><br></br> <br></br> <br></br> <br></br> <br></br>  <b>user name: " + Convert.ToString(txtUserName.Text.Trim()) + "</b>";
                        sBody = sBody + vbCrLf + vbCrLf + "<br></br><br></br> <br></br> <br></br> <br></br> <br></br>  <b>Password: Pa$$W0rd</b>";
                        sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>" + "Please go online and change your password</b>";
                        sBody = sBody + vbCrLf + vbCrLf + "<br></br><b><br></br><b>With Kindest Regards,</b>";
                        sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>Painting With a Twist!</b>";
                        sEmailMsg = func.SendEmail(sEmailPassDefault[0], sEmailPassDefault[1], txtEmail.Text, "New User for PHVSystem", sBody, "","");
                    }
                    
                    CleanControls();
                    ScriptManager.RegisterStartupScript(this.Page, this.Page.GetType(), "Pop", "$('#modal_Edit').modal('hide');", true);
                    if (sEmailMsg != "Success")
                    {
                        lblMsgModal.Text = "New user saved, temporal password = Pa$$W0rd. " + vbCrLf + vbCrLf + sEmailMsg;
                    }
                    else
                    {
                        lblMsgModal.Text = "New user saved, temporal password = Pa$$W0rd";
                    }
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void btnNew_Click(object sender, EventArgs e)
        {
            CleanControls();
            lblTitle.Text = "New User";
            PanelDates.Visible = false;
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Edit').modal('show');", true);
        }

        protected void CleanControls()
        {
            txtUserName.ReadOnly = false;
            txtUserName.Text = "";
            txtFullName.Text = "";
            txtMobile.Value = "";
            txtEmail.Text = "";
            ddlDay.SelectedIndex = ddlDay.Items.IndexOf(ddlDay.Items.FindByValue(Convert.ToString("")));
            ddlMonth.SelectedIndex = ddlMonth.Items.IndexOf(ddlMonth.Items.FindByValue(Convert.ToString("")));
            ddlArtist.SelectedIndex = ddlArtist.Items.IndexOf(ddlArtist.Items.FindByValue(Convert.ToString("")));
            txtDoorCode.Text = "";
            ddlProfiles.SelectedIndex = ddlProfiles.Items.IndexOf(ddlProfiles.Items.FindByValue(Convert.ToString("")));
            chkViewEveryOneInfo.Checked = false;
            chkBonusPrivateParty.Checked = false;
            lblMsgUser.Text = "";
            lblMsgName.Text = "";
            lblMsgEndDate.Text = "";
        }

        protected void txtUserName_TextChanged(object sender, EventArgs e)
        {
            try
            {                
                    Int32 iExists;
                    oConSQL = conn.SQLOpenConnection();
                    txtUserName.Text = txtUserName.Text.Trim().Replace("'", "");
                    sSQL = "Spd_BS_CheckName_User '" + txtUserName.Text + "'," + Session["id_system"];
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    dr.Read();
                    iExists = dr.GetInt32(0);
                    dr.Close();
                    if (iExists == 1)
                    {
                        lblMsgUser.Text = "User name is already taken, try another one.";
                    }
                    else
                    {
                        lblMsgUser.Text = "";
                    }
              
                conn.SQLCloseConnection(oConSQL);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }            
        }
        protected void txtFullName_TextChanged(object sender, EventArgs e)
        {            
                if (lblTitle.Text == "New User")
                {
                    try
                    {
                        Int32 iExists;
                        oConSQL = conn.SQLOpenConnection();
                        sSQL = "Spd_BS_CheckFullName_ForUser '" + txtFullName.Text.Trim().Replace("'", "") + "'," + Session["id_system"];
                        dr = conn.SQLOpenRd(oConSQL, sSQL);
                        dr.Read();
                        iExists = dr.GetInt32(0);
                        dr.Close();
                        if (iExists == 1)
                        {
                            lblMsgName.Text = "This person has already a user name.";
                        }
                        else
                        {
                            lblMsgName.Text = "";
                        }
                        oConSQL = conn.SQLOpenConnection();
                    }
                    catch (Exception ex)
                    {
                    lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    }
                }                            
           
        }

        protected void txtEndDate_TextChanged(object sender, EventArgs e)
        {
            if (txtEndDate.Text != "")
            {
                DateTime temp;
                if (DateTime.TryParse(txtEndDate.Text, out temp) == false)
                {
                    Int32 result = DateTime.Compare(Convert.ToDateTime(txtInitDate.Text), Convert.ToDateTime(txtEndDate.Text));
                    if (result > 0)
                    {
                        lblMsgEndDate.Text = "Please review the initial and ending dates.";
                        return;
                    }
                }
            }
        }

        protected void btnInactive_Click(object sender, EventArgs e)
        {
            SqlDataSourceInactiveUsers.DataBind();
            GridViewInactiveUsers.DataBind();
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_InactiveUsers').modal('show');", true);
        }

        protected void cmdActivate_Click(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                oConSQL = conn.SQLOpenConnection();
                Label lblUserName = GridViewInactiveUsers.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblUserName") as Label;
                sSQL = "Spd_BS_ActivateUser '" + lblUserName.Text.Trim().Replace("'", "") + "'," + Session["id_system"];
                conn.SQLExecCommand(oConSQL, sSQL);
                conn.SQLCloseConnection(oConSQL);
                SqlDataSourceUsers.DataBind();
                GridViewUsers.DataBind();
                lblMsgModal.Text = "User Activated, temporal password = Pa$$w0rd";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
    }
}