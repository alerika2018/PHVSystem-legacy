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
    public partial class CreateClientMailTemplates : System.Web.UI.Page
    {
        Conn conn = new Conn();
        SqlDataReader dr;
        SqlConnection oConSQL = new SqlConnection();
        Functions func = new Functions();
        string sSQL;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void cmdDelete_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((ImageButton)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);

            lblDeleteMsg.Text = "You're going to delete the " + GridViewTemplates.Rows[Convert.ToInt32(hdnRow.Value)].Cells[1].Text + " template, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
        }

        protected void cmdConfirmDelete_Click(object sender, EventArgs e)
        {
            try
            {  
                string sID = GridViewTemplates.Rows[Convert.ToInt32(hdnRow.Value)].Cells[1].Text;
                sSQL = "Spd_BS_DeleteTemplateName " + sID;
                oConSQL = conn.SQLOpenConnection();
                conn.SQLExecCommand(oConSQL, sSQL);

                SqlDataSourceTemplates.DataBind();
                GridViewTemplates.DataBind();

                lblMsgModal.Text = "Deleted";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void btnNew_Click(object sender, EventArgs e)
        {
            CleanControls();
            lblId.Text = "0";
            lblChangeTitle.Text = "New Template Name";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
        }

        protected void CleanControls()
        {
            lblId.Text = "";
            txtTemplateName.Text = "";
           chkEnabled.Checked = false;
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((ImageButton)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);

            CleanControls();

            lblId.Text = GridViewTemplates.Rows[Convert.ToInt32(hdnRow.Value)].Cells[0].Text;
            txtTemplateName.Text = GridViewTemplates.Rows[Convert.ToInt32(hdnRow.Value)].Cells[2].Text;
            CheckBox chkEnabledEdit = GridViewTemplates.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("chkEnabled") as CheckBox;
            if (chkEnabledEdit.Checked)
            {
                chkEnabled.Checked = true;
            }
            else
            {
                chkEnabled.Checked = false;
            }
            lblChangeTitle.Text = "Edit Template Name";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
        }

        protected void btnSaveEdit_Click(object sender, EventArgs e)
        {
            try
            {
                Int32 iChecked = 0;
                Int32 iResult;
                if (chkEnabled.Checked)
                {
                    iChecked = 1;
                }
                sSQL = "Spd_BS_UpdateTemplateName " + lblId.Text + ",'" + txtTemplateName.Text.Trim().Replace("'", "") + "'," + Convert.ToString(iChecked) + "," + Session["id_user"] + "," + Session["id_system"];
                oConSQL = conn.SQLOpenConnection();
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                iResult = dr.GetInt32(0);
                dr.Close();
                conn.SQLCloseConnection(oConSQL);

                SqlDataSourceTemplates.DataBind();
                GridViewTemplates.DataBind();

                if (lblChangeTitle.Text == "Edit Template Name")
                {
                    if (iResult == 1)
                    {
                        lblMsgModal.Text = "Template Updated";
                    }
                    else
                    {
                        lblMsgModal.Text = "The template could not be updated";
                    }
                }
                else
                {
                    if (iResult == 1)
                    {
                        lblMsgModal.Text = "Template Saved";
                    }
                    else
                    {
                        lblMsgModal.Text = "The template could not be saved";
                    }
                }

                lblMsgModal.Text = "";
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