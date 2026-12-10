using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PHVManagement
{
    using System.Data;
    using System.Data.SqlClient;
    using System.Globalization;
    using PHVSystem.App_Code;
    public partial class StudioCheckList : System.Web.UI.Page
    {
        Functions func = new Functions();
        Conn conn = new Conn();
        SqlConnection oConSQL;
        SqlDataReader dr;
        string sSQL;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack == false)
            {
                
                if (Convert.ToString(Session["browser"]) != "InternetExplorer")// & Convert.ToString(Session["browser"]) != "Firefox")
                {
                    divDateButton.Visible = false;

                    divDateButton.Attributes.Remove("class");
                    divDateButton.Attributes.Add("class", "");
                    divDateText.Attributes.Remove("Class");
                    divDateText.Attributes.Add("class", "col-lg-6");
                    CalendarExtender1.TargetControlID = "hdnDateExtender";

                    divLastClassDateButton.Visible = false;

                    divLastClassDateButton.Attributes.Remove("class");
                    divLastClassDateButton.Attributes.Add("class", "");
                    divLastClassDateText.Attributes.Remove("Class");
                    divLastClassDateText.Attributes.Add("class", "col-lg-6");
                    CalendarExtender2.TargetControlID = "hdnLastClassDateExtender";
                }
            }
        }

        protected void GridViewCheckList_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                //switch for first row 
                if (e.Row.RowIndex == 1)
                {
                    GridViewRow Gprev = GridViewCheckList.Rows[e.Row.RowIndex - 1];
                    if (Gprev.Cells[0].Text.Equals(e.Row.Cells[0].Text))
                    {
                        e.Row.Cells[0].Text = "";
                    }
                }
                //now continue with the rest of the rows

                if (e.Row.RowIndex > 1)
                {
                    //set reference to the row index and the current value
                    int intC = e.Row.RowIndex;
                    string lookfor = e.Row.Cells[0].Text;

                    //now loop back through checking previous entries for matches 
                    do
                    {
                        GridViewRow Gprev = GridViewCheckList.Rows[intC - 1];

                        if (Gprev.Cells[0].Text.Equals(e.Row.Cells[0].Text))
                        {
                            e.Row.Cells[0].Text = "";
                        }

                        intC = intC - 1;
                    } while (intC > 0);
                }
            }
        }

        protected string Validate()
        {   
            try
            {
                DateTime fromDateValue;
                var formats = new[] { "MM/dd/yyyy","yyyy-MM-dd" };
                if (ddlStudio.SelectedItem.Value == "")
                {
                    return "Select a studio";
                }
                else if (txtDate.Text=="" || ddlHour.SelectedItem.Value == "")
                {
                    return "Select a date and time for this report";
                }
                else if (txtLastTimeClass.Text == "" || ddlLastClassHour.SelectedItem.Value == "")
                {
                    return "Select a date and time of the last class in " + ddlStudio.SelectedItem.Text + " studio";
                }
                else if (ddlArtist.SelectedItem.Value == "")
                {
                    return "Select an artist";
                }
                else if (DateTime.TryParseExact(txtDate.Text, formats, CultureInfo.InvariantCulture, DateTimeStyles.None, out fromDateValue)==false)
                {
                    return "Date for this report is not valid";
                }
                else if (DateTime.TryParseExact(txtLastTimeClass.Text, formats, CultureInfo.InvariantCulture, DateTimeStyles.None, out fromDateValue) == false)
                {
                    return "Date of the last class is not valid";
                }               
                else if (Convert.ToDateTime(txtDate.Text) < Convert.ToDateTime(txtLastTimeClass.Text))
                {
                    return "Report date can not be earlier than last class date";
                }
                else
                {
                    return "";
                }
                
            }
            catch (Exception ex)
            {   
                lblMsgModal.Text =  ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                return ex.Message;
            }
        }
        protected void btnSave_Click(object sender, EventArgs e)
        {
            lblContinueMsg.Text = "You are going to save this report, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }

        protected void cmdConfirmContinue_Click(object sender, EventArgs e)
        {
            try
            {
                string sMsg = Validate();
                if (sMsg != "")
                {
                    lblMsgModal.Text = sMsg;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }
                Int32 i = 0;
                foreach (GridViewRow row in GridViewCheckList.Rows)
                {                    
                    CheckBox chkCheck = row.FindControl("chkCheck") as CheckBox;
                    if (chkCheck.Checked)
                    {
                        i = 1;
                        break;
                    }
                }

                if (i == 0)
                {
                    lblMsgModal.Text = "Select the tasks that have been done.";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }

                    oConSQL = conn.SQLOpenConnection();
                string sDate = txtDate.Text + " " + ddlHour.SelectedItem.Value;
                string sDateLastClass = txtLastTimeClass.Text + " " + ddlLastClassHour.SelectedItem.Value;
                //se crea la base del reporte
                sSQL = "Spd_BS_Spd_InsertStudioGradedChechkList '" + sDate + "'," + ddlStudio.SelectedItem.Value + "," + ddlArtist.SelectedItem.Value + ",'" + sDateLastClass + "'," + Session["id_user"];
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                Int32 id_CheckList = dr.GetInt32(0);
                dr.Close();

                //se borran todas las filas del reporte para volverlas a guardar
                sSQL = "Spd_BS_DeleteTaskByid_CheckList" + id_CheckList;
                conn.SQLExecCommand(oConSQL, sSQL);

                //sender guardan todas las filas del grid
                foreach (GridViewRow row in GridViewCheckList.Rows)
                {
                    HiddenField hdnID = row.FindControl("hdnID") as HiddenField;
                    TextBox txtNotes = row.FindControl("txtNotes") as TextBox;
                    CheckBox chkCheck = row.FindControl("chkCheck") as CheckBox;
                    string sDone = "0";
                    if (chkCheck.Checked) { sDone = "1"; }
                    sSQL = "Spd_BS_InsertTaskByid_CheckList " + id_CheckList + "," + hdnID.Value + ",'" + txtNotes.Text.Replace("'","") + "'," + sDone ;
                    conn.SQLExecCommand(oConSQL, sSQL);
                }
                conn.SQLCloseConnection(oConSQL);
                Response.Redirect("UploadPicsCheckList");
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
    }
}