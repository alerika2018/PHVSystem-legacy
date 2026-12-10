using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using PHVSystem.App_Code;
using AjaxControlToolkit;
namespace PHVManagement
{
    public partial class Msgs : System.Web.UI.Page
    {
        SqlConnection oConSQL;
        SqlDataReader dr;
        Conn conn = new Conn();
        Variables vars = new Variables();
        Functions func = new Functions();
        string sSQL;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack == false)
            {
                if (Convert.ToString(Session["browser"]) != "InternetExplorer")// & Convert.ToString(Session["browser"]) != "Firefox")
                {
                    divInitDateButton.Attributes.Remove("class");
                    divInitDateButton.Attributes.Add("class", "");
                    divEndDateButton.Attributes.Remove("class");
                    divEndDateButton.Attributes.Add("class", "");
                    divInitDate.Attributes.Remove("Class");
                    divInitDate.Attributes.Add("class", "col-lg-4");
                    divEndDate.Attributes.Remove("Class");
                    divEndDate.Attributes.Add("class", "col-lg-4");
                    divEndDateButton.Visible = false;
                    divInitDateButton.Visible = false;
                    calExtDateInit.TargetControlID = "hdnDateInitExtender";
                    calExtDateEnd.TargetControlID = "hdnDateEndExtender";

                    SqlDataSourceMsgs.DataBind();
                    GridViewMsg.DataBind();

                    foreach (GridViewRow row in GridViewMsg.Rows)
                    {
                        ImageButton cmdDateInit = row.FindControl("cmdDateInit") as ImageButton;
                        ImageButton cmdDateEnd = row.FindControl("cmdDateEnd") as ImageButton;
                        CalendarExtender calExtDateInit = row.FindControl("calExtDateInit") as CalendarExtender;
                        CalendarExtender calExtDateEnd = row.FindControl("calExtDateEnd") as CalendarExtender;
                        TextBox txtDateInit = (TextBox)row.FindControl("txtDateInit");
                        TextBox txtDateEnd = (TextBox)row.FindControl("txtDateEnd");
                        calExtDateInit.TargetControlID = "hdnDateInitExtender";
                        calExtDateEnd.TargetControlID = "hdnDateEndExtender";
                        cmdDateInit.Visible = false;
                        cmdDateEnd.Visible = false;
                        if (txtDateInit.Text != "") { txtDateInit.Text = Convert.ToDateTime(txtDateInit.Text).ToString("yyyy-MM-dd"); }
                        if (txtDateEnd.Text != "") { txtDateEnd.Text = Convert.ToDateTime(txtDateEnd.Text).ToString("yyyy-MM-dd"); }
                    }
                }

                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_GetLastMsgAll " + Session["id_system"];
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                txtMsgEverybody.Text = dr.GetString(0);
                if (Convert.ToString(Session["browser"]) != "InternetExplorer")
                {
                    txtDateInit.Text = Convert.ToDateTime(dr.GetString(1)).ToString("yyyy-MM-dd");
                    txtDateEnd.Text = Convert.ToDateTime(dr.GetString(2)).ToString("yyyy-MM-dd"); 
                }
                else
                {
                    txtDateInit.Text = dr.GetString(1);
                    txtDateEnd.Text = dr.GetString(2);
                }
                    
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
            }
        }

        protected string ValidateMsgAll()
        {
            string sReturn = "";

            if (txtMsgEverybody.Text.Trim() == "" & txtDateInit.Text.Trim() == "" & txtDateEnd.Text.Trim() == "")
            {
                sReturn = "";
            }
            else
            {
                if (txtMsgEverybody.Text.Trim() == "")
                {
                    sReturn = "There is no message to save.";                    
                }
                else if (txtDateInit.Text.Trim() == "" || txtDateEnd.Text.Trim() == "")
                {
                    sReturn = "You're missing one date.";
                }
                else
                {
                    DateTime temp;
                    if (!(DateTime.TryParse(txtDateInit.Text, out temp)) || !(DateTime.TryParse(txtDateEnd.Text, out temp)))  
                    {
                        sReturn = "Error on dates.";
                    }
                    else if (Convert.ToDateTime(txtDateInit.Text)> Convert.ToDateTime(txtDateEnd.Text))
                    {
                        sReturn = "Error on dates";
                    }
                }
            }
            return sReturn;
        }

        protected string ValidateIndividualMsg()
        {
            string sReturn = "";

            Label lblUser = GridViewMsg.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblUser") as Label;
            TextBox txtMsg = GridViewMsg.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("txtMsg") as TextBox;
            TextBox txtDateInit1 = GridViewMsg.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("txtDateInit") as TextBox;
            TextBox txtDateEnd1 = GridViewMsg.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("txtDateEnd") as TextBox;

            if (txtMsg.Text.Trim() == "" & txtDateInit1.Text.Trim() == "" & txtDateEnd1.Text.Trim() == "")
            {
                sReturn = "";
            }
            else
            {
                if (txtMsg.Text.Trim() == "")
                {
                    sReturn = "There is no message to save.";
                }
                else if (txtDateInit1.Text.Trim() == "" || txtDateEnd1.Text.Trim() == "")
                {
                    sReturn = "You're missing one date.";
                }
                else
                {
                    DateTime temp;
                    if (!(DateTime.TryParse(txtDateInit1.Text, out temp)) || !(DateTime.TryParse(txtDateEnd1.Text, out temp)))
                    {
                        sReturn = "Error on dates.";
                    }
                    else if (Convert.ToDateTime(txtDateInit1.Text) > Convert.ToDateTime(txtDateEnd1.Text))
                    {
                        sReturn = "Error on dates";
                    }
                }
            }
            return sReturn;
        }
        protected void btn_Save_Click(object sender, EventArgs e)
        {
            try
            {
                string sReturn = ValidateMsgAll();
                if (sReturn != "")
                {
                    lblMsgModal.Text = sReturn;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }
                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_SaveMsgs " + Session["id_system"] + ",0,'" + txtMsgEverybody.Text.Trim().Replace("'", "") + "','" + Convert.ToDateTime(txtDateInit.Text.Trim()).ToString("MM/dd/yyyy") + "','" + Convert.ToDateTime(txtDateEnd.Text.Trim()).ToString("MM/dd/yyyy") + "'";
                conn.SQLExecCommand(oConSQL, sSQL);
                lblMsgModal.Text = "Message saved.";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void btnSaveMsgUser_Click(object sender, ImageClickEventArgs e)
        {
            try
            {
                GridViewRow Row = ((ImageButton)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                string sReturn = ValidateIndividualMsg();

                if (sReturn != "")
                {
                    lblMsgModal.Text = sReturn;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }

                Label lblUser = GridViewMsg.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblUser") as Label;
                TextBox txtMsg = GridViewMsg.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("txtMsg") as TextBox;
                TextBox txtDateInit1 = GridViewMsg.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("txtDateInit") as TextBox;
                TextBox txtDateEnd1 = GridViewMsg.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("txtDateEnd") as TextBox;

                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_SaveMsgs " + Session["id_system"] + "," + Session["id_user"] + ",'" + txtMsg.Text.Trim().Replace("'", "") + "','";
                sSQL+= Convert.ToDateTime(txtDateInit1.Text.Trim()).ToString("MM/dd/yyyy") + "','" + Convert.ToDateTime (txtDateEnd1.Text.Trim()).ToString("MM/dd/yyyy") + "'";
                conn.SQLExecCommand(oConSQL, sSQL);
                lblMsgModal.Text = "Message saved.";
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