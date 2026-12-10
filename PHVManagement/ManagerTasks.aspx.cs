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
    public partial class ManagerTasks : System.Web.UI.Page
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
                    divDateText.Attributes.Add("class", "col-lg-10");
                    CalendarExtender1.TargetControlID = "hdnDateExtender";
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            try
            {
                if(ddlStudio.SelectedItem.Value=="" || txtDate.Text.Trim() == "")
                {
                    lblMsgModal.Text = "Select and studio and a date.";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }
                switch (Convert.ToDateTime(txtDate.Text).DayOfWeek.ToString())
                {
                    case "Monday":
                        hdnDayNumber.Value = "1";
                        break;
                    case "Tuesday":
                        hdnDayNumber.Value = "2";
                        break;
                    case "Wednesday":
                        hdnDayNumber.Value = "3";
                        break;
                    case "Thursday":
                        hdnDayNumber.Value = "4";
                        break;
                    case "Friday":
                        hdnDayNumber.Value = "5";
                        break;
                    case "Saturday":
                        hdnDayNumber.Value = "6";
                        break;
                    case "Sunday":
                        hdnDayNumber.Value = "7";
                        break;
                }
                hdnid_store.Value = ddlStudio.SelectedItem.Value;


                SqlDataSourceTasks.DataBind();
                GridViewTaskByStudioDay.DataBind();
                
                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_GetActivitiesbyUserStudioDay '" + txtDate.Text.Trim() + "'," + Session["id_user"] + "," + ddlStudio.SelectedItem.Value;

                dr = conn.SQLOpenRd(oConSQL, sSQL);
                while (dr.Read())
                {
                    foreach(GridViewRow row in GridViewTaskByStudioDay.Rows)
                    {
                        HiddenField hdnID = row.FindControl("hdnID") as HiddenField;
                        CheckBox chkEnabled = row.FindControl("chkEnabled") as CheckBox;

                        if (Convert.ToInt32(hdnID.Value) == dr.GetInt32(0))
                        {
                            if (dr.GetInt32(1) == 1)
                            {
                                chkEnabled.Checked = true;
                            }
                            else
                            {
                                chkEnabled.Checked = false;
                            }
                            
                        }                        
                    }
                }
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
                
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlStudio.SelectedItem.Value == "" || txtDate.Text.Trim() == "")
                {
                    lblMsgModal.Text = "Select and studio and a date.";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }

                string sNumber = "";
                switch (Convert.ToDateTime(txtDate.Text).DayOfWeek.ToString())
                {
                    case "Monday":
                        sNumber = "1";
                        break;
                    case "Tuesday":
                        sNumber = "2";
                        break;
                    case "Wednesday":
                        sNumber = "3";
                        break;
                    case "Thursday":
                        sNumber = "4";
                        break;
                    case "Friday":
                        sNumber = "5";
                        break;
                    case "Saturday":
                        sNumber = "6";
                        break;
                    case "Sunday":
                        sNumber = "7";
                        break;
                }
                if (hdnid_store.Value != ddlStudio.SelectedItem.Value || sNumber != hdnDayNumber.Value)
                {
                    lblMsgModal.Text = "Tasks don't match with studio and day of the week";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }

                oConSQL = conn.SQLOpenConnection();

                sSQL = "Spd_BS_DeleteTasksByManager " + Session["id_user"] + ",'" + txtDate.Text + "'," + ddlStudio.SelectedItem.Value;
                conn.SQLExecCommand(oConSQL, sSQL);

                foreach (GridViewRow row in GridViewTaskByStudioDay.Rows)
                {
                    HiddenField hdnID = row.FindControl("hdnID") as HiddenField;
                    CheckBox chkEnabled = row.FindControl("chkEnabled") as CheckBox;
                    string sEnabled = "0";
                    if (chkEnabled.Checked) { sEnabled = "1"; }
                    sSQL = "Spd_BS_InsertTaskByManager " + hdnID.Value + "," + Session["id_user"] + ",'" + txtDate.Text + "'," + ddlStudio.SelectedItem.Value + "," + sEnabled;
                    conn.SQLExecCommand(oConSQL, sSQL);
                }
                conn.SQLCloseConnection(oConSQL);
                lblMsgModal.Text = "Information saved";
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