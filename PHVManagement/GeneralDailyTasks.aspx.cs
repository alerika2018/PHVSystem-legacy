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
    public partial class GeneralDailyTasks : System.Web.UI.Page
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
                InitializeTasksGrid();                
            }
        }

        protected void InitializeTasksGrid()
        {
            try
            {
                SqlDataSourceTasks.DataBind();
                GridViewTasks.DataBind();

                SqlDataSourceTasks.DataBind();
                GridViewTaskByStudioDay.DataBind();
                if (GridViewTasks.Rows.Count > 0)
                {
                    foreach (GridViewRow row in GridViewTasks.Rows)
                    {
                        HiddenField hdnCountRows = row.FindControl("hdnCountRows") as HiddenField;
                        Button btnDelete = row.FindControl("btnDelete") as Button;
                        if (Convert.ToInt32(hdnCountRows.Value) > 0)
                        {
                            btnDelete.Enabled = false;
                        }
                        else
                        {
                            btnDelete.Enabled = true;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            hdnOption.Value = "Update";
            lblContinueMsg.Text = "You are going to update a task, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            hdnOption.Value = "Delete";
            lblContinueMsg.Text = "You are going to delete a task, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            hdnOption.Value = "Save";
            lblContinueMsg.Text = "You are going to save a new task, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }

        protected void cmdConfirmContinue_Click(object sender, EventArgs e)
        {
            try
            {
                string sMsg;
                string sEnabled = "0";
                
                
                switch (hdnOption.Value)
                {
                    case "Update":
                        {
                            HiddenField hdnID = GridViewTasks.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnID") as HiddenField;
                            TextBox txtTask = GridViewTasks.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("txtTask") as TextBox;
                            CheckBox chkEnabled = GridViewTasks.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("chkEnabled") as CheckBox;
                            if (chkEnabled.Checked) { sEnabled = "1"; }
                            sSQL = "Spd_BS_UpdateDailyTask " + Session["id_system"] + "," + hdnID.Value + ",'" + txtTask.Text.Trim().Replace("'", "") + "'," + sEnabled;
                            break;
                        }
                    case "Delete":
                        {
                            HiddenField hdnID = GridViewTasks.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnID") as HiddenField;                           
                            sSQL = "Spd_BS_DeleteDailyActivity " + hdnID.Value;
                            break;
                        }
                    case "Save":
                        {
                            TextBox txtNewTask = GridViewTasks.FooterRow.FindControl("txtNewTask") as TextBox;
                            sSQL = "Spd_BS_InsertNewDailyTask " + Session["id_system"] + ",'" + txtNewTask.Text.Trim().Replace("'", "") + "'";
                            break;
                        }
                }
                oConSQL = conn.SQLOpenConnection();
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                sMsg = dr.GetString(0);
                dr.Close();                
                conn.SQLCloseConnection(oConSQL);

                InitializeTasksGrid();
                
                lblMsgModal.Text = sMsg;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void ddlDay_SelectedIndexChanged(object sender, EventArgs e)
        {
            FillGridDailyTasks();
        }

        protected void ddlStudio_SelectedIndexChanged(object sender, EventArgs e)
        {
            FillGridDailyTasks();
        }
       
        protected void FillGridDailyTasks()
        {
            try
            {
                CleanGridViewTaskByStudioDay();
                if (ddlStudio.SelectedItem.Value == "0" || ddlDay.SelectedItem.Value == "0")
                { return; }
                    oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_GetActivitiesByStudioDay " + Session["id_system"] + "," + ddlStudio.SelectedItem.Value + "," + ddlDay.SelectedItem.Value;
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                while (dr.Read())
                {
                    foreach (GridViewRow row in GridViewTaskByStudioDay.Rows)
                    {
                        HiddenField hdnID = row.FindControl("hdnID") as HiddenField;
                        Label txtTask = row.FindControl("txtTask") as Label;
                        CheckBox chkEnabled = row.FindControl("chkEnabled") as CheckBox;
                        if (Convert.ToInt32(dr["id_activity"]) == Convert.ToInt32(hdnID.Value))
                        {
                            chkEnabled.Checked = true;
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

        protected void CleanGridViewTaskByStudioDay()
        {
            foreach (GridViewRow row in GridViewTaskByStudioDay.Rows)
            {
                CheckBox chkEnabled = row.FindControl("chkEnabled") as CheckBox;
                chkEnabled.Checked = false;
            }
        }
        protected void btnSaveTasksByDay_Click(object sender, EventArgs e)
        {
            try
            {   

                if(ddlStudio.SelectedItem.Value=="0" || ddlDay.SelectedItem.Value == "0")
                {
                    CleanGridViewTaskByStudioDay();

                    lblMsgModal.Text = "Select a studio and a day.";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }

                oConSQL = conn.SQLOpenConnection();

                //Delete all rows
                sSQL = "Spd_BS_DeleteActivitiesByStudioDay " + Session["id_system"] + "," + ddlStudio.SelectedItem.Value + "," + ddlDay.SelectedItem.Value;
                conn.SQLExecCommand(oConSQL, sSQL);

                foreach (GridViewRow row in GridViewTaskByStudioDay.Rows)
                {
                    HiddenField hdnID = row.FindControl("hdnID") as HiddenField;
                    Label txtTask = row.FindControl("txtTask") as Label;
                    CheckBox chkEnabled = row.FindControl("chkEnabled") as CheckBox;
                    if (chkEnabled.Checked)
                    {
                        sSQL = "Spd_BS_UpdateActivitiesByStudioDay " + Session["id_system"] + "," + ddlStudio.SelectedItem.Value + "," + ddlDay.SelectedItem.Value + "," + hdnID.Value ;
                        conn.SQLExecCommand(oConSQL, sSQL);
                    }
                }
                conn.SQLCloseConnection(oConSQL);
                lblMsgModal.Text = "Daily tasks have been updated.";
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