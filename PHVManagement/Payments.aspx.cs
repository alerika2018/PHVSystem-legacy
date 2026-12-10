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
    public partial class Payments : System.Web.UI.Page
    {
        Conn conn = new Conn();
        SqlConnection oConSQL;
        SqlCommand oCommand = new SqlCommand();
        string sSQL = "";
        Functions func = new Functions();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack==false){
                SqlDataSourcePaymentsByArtist.DataBind();
                GridViewByArtist.DataBind();
                if (GridViewByArtist.Rows.Count > 0)
                {
                    lblSecondGrid.Visible = true;
                }
                else
                {
                    lblSecondGrid.Visible = false;
                }
            }
        }
        protected void cmdConfirmContinue_Click(object sender, EventArgs e)
        {
            oConSQL = conn.SQLOpenConnection();
            try
            {
                if (hdn_option.Value == "Update")
                {                    
                        
                        foreach (GridViewRow row in GridGeneralPayments.Rows)
                        {
                            Label lblTypeClass = row.FindControl("lblTypeClass") as Label;
                            TextBox txtArtistPayment = row.FindControl("txtArtistPayment") as TextBox;
                            TextBox txtAssistantPayment = row.FindControl("txtAssistantPayment") as TextBox;
                            TextBox txtPreSketchPayment = row.FindControl("txtPreSketchPayment") as TextBox;
                            TextBox txtPrePaintPayment = row.FindControl("txtPrePaintPayment") as TextBox;
                            TextBox txtArtistOffsiteHour = row.FindControl("txtArtistOffsiteHour") as TextBox;
                            TextBox txtAsistantOffsiteHour = row.FindControl("txtAsistantOffsiteHour") as TextBox;
                            sSQL = "Spd_BS_UpdateGeneralPayments '" + lblTypeClass.Text.Trim() + "','" + txtArtistPayment.Text.Trim() + "','";
                            sSQL += txtAssistantPayment.Text.Trim() + "','" + txtPreSketchPayment.Text.Trim() + "','" + txtPrePaintPayment.Text.Trim() + "','";
                            sSQL += txtArtistOffsiteHour.Text.Trim() + "','" + txtAsistantOffsiteHour.Text.Trim() + "'";
                            conn.SQLExecCommand(oConSQL, sSQL);
                        }
                        lblMsgModal.Text = "Parameters updated";                    
                }
                if (hdn_option.Value == "Delete")
                {
                        Label lblArtist = GridViewByArtist.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblArtist") as Label;
                        Label lblTypeClass = GridViewByArtist.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblTypeClass") as Label;
                        sSQL = "Spd_BS_DeletePaymentParameterByArtist " + Session["id_system"] + ",'" + lblArtist.Text.Trim() + "','" + lblTypeClass.Text.Trim() + "',0";
                        conn.SQLExecCommand(oConSQL, sSQL);
                        SqlDataSourcePaymentsByArtist.DataBind();
                        GridViewByArtist.DataBind();
                        lblMsgModal.Text = "Deleted";                 
                }
                if (hdn_option.Value == "SaveParam")
                {
                    SqlDataReader dr;                    
                    sSQL = "Spd_BS_InsertPaymentByArtist " + Session["id_system"] + "," + ddlArtists.SelectedItem.Value + "," + ddlTypeClass.SelectedItem.Value + ",'";
                    sSQL += txtArtistPayment.Text.Trim() + "','" + txtAssistantPayment.Text.Trim() + "','" + txtPreSketchPayment.Text.Trim() + "','";
                    sSQL += txtPrePaintPayment.Text.Trim() + "','" + txtArtistOffsiteHour.Text.Trim() + "','" + txtAssistantOffsiteHour.Text.Trim() + "'";
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    dr.Read();
                    lblMsgModal.Text = dr.GetString(0);
                    dr.Close();
                    SqlDataSourcePaymentsByArtist.DataBind();
                    GridViewByArtist.DataBind();                    
                    //CleanControls();
                }
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);                
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            conn.SQLCloseConnection(oConSQL);
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg).modal('show');", true);
        }

        protected void cmdUpdate_Click(object sender, EventArgs e)
        {
            string sMsg = ValidateParameters();
            if (sMsg != "")
            {
                lblMsgModal.Text = sMsg;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                return;
            }
            cmdConfirmContinue.Text = "Continue";
            cmdDeleteAllPaymentsSameArtist.Visible = false;
            hdn_option.Value = "Update";
            lblContinueMsg.Text = "You are going to update the general payments parameters por all the artist, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }
        protected string ValidateParameters()
        {
            string sReturn = "";
            foreach(GridViewRow row in GridGeneralPayments.Rows)
            {
                TextBox txtArtistPayment = row.FindControl("txtArtistPayment") as TextBox;
                TextBox txtAssistantPayment = row.FindControl("txtAssistantPayment") as TextBox;
                TextBox txtPreSketchPayment = row.FindControl("txtPreSketchPayment") as TextBox;
                TextBox txtPrePaintPayment = row.FindControl("txtPrePaintPayment") as TextBox;
                TextBox txtArtistOffsiteHour = row.FindControl("txtArtistOffsiteHour") as TextBox;
                TextBox txtAsistantOffsiteHour = row.FindControl("txtAsistantOffsiteHour") as TextBox;

                if (txtArtistPayment.Text.Trim() == "" || txtAssistantPayment.Text.Trim()=="" || txtPreSketchPayment.Text.Trim()=="" || txtPrePaintPayment.Text.Trim()=="" || txtArtistOffsiteHour.Text.Trim()=="" || txtAsistantOffsiteHour.Text.Trim() =="")
                {
                    sReturn = "Please fill all the fields.";
                    break;
                }
                if (Convert.ToDecimal(txtArtistPayment.Text.Trim()) <0 || Convert.ToDecimal(txtAssistantPayment.Text.Trim()) < 0 || Convert.ToDecimal(txtPreSketchPayment.Text.Trim()) < 0 || Convert.ToDecimal(txtPrePaintPayment.Text.Trim()) < 0 || Convert.ToDecimal(txtArtistOffsiteHour.Text.Trim()) < 0 || Convert.ToDecimal(txtAsistantOffsiteHour.Text.Trim()) < 0)
                {
                    sReturn = "All parameters must be greater than or equal to zero.";
                    break;
                }
            }
            return sReturn;
        }
        protected void CleanControls()
        {
            ddlArtists.SelectedIndex = ddlArtists.Items.IndexOf(ddlArtists.Items.FindByValue(""));
            ddlTypeClass.SelectedIndex = ddlTypeClass.Items.IndexOf(ddlTypeClass.Items.FindByValue(""));
            txtArtistPayment.Text = "";
            txtAssistantPayment.Text = "";
            txtPreSketchPayment.Text = "";
            txtPrePaintPayment.Text = "";
            txtArtistOffsiteHour.Text = "";
            txtAssistantOffsiteHour.Text = "";
        }
        protected void cmdDelete_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            Label lblArtist = GridViewByArtist.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblArtist") as Label;
            hdn_option.Value = "Delete";
            cmdConfirmContinue.Text = "Delete";
            cmdDeleteAllPaymentsSameArtist.Visible = true;
            lblContinueMsg.Text = "You are going to delete a payment parameter for: " + lblArtist.Text + ", do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }

        protected void cmdAddParameterByArtist_Click(object sender, EventArgs e)
        {
            string sMsg = ValidateParametersByArtist();
            if (sMsg != "")
            {
                lblMsgModal.Text = sMsg;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                return;
            }

            cmdConfirmContinue.Text = "Continue";
            cmdDeleteAllPaymentsSameArtist.Visible = false;
            hdn_option.Value = "SaveParam";
            lblContinueMsg.Text = "You are going to save or update payment parameters for " + ddlArtists.SelectedItem.Text + ", do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }   

        protected  string ValidateParametersByArtist()
        {
            string sReturn = "";

            if (ddlArtists.SelectedItem.Value == "" || ddlTypeClass.SelectedItem.Text == "" || txtArtistPayment.Text.Trim() == "" || txtAssistantPayment.Text.Trim() == "" || txtPreSketchPayment.Text.Trim() == "" || txtPrePaintPayment.Text.Trim() == "" || txtArtistOffsiteHour.Text.Trim() == "" || txtAssistantOffsiteHour.Text.Trim() == "")
            {
                sReturn = "Please fill all the fields.";             
            }
            if (Convert.ToDecimal(txtArtistPayment.Text.Trim()) < 0 || Convert.ToDecimal(txtAssistantPayment.Text.Trim()) < 0 || Convert.ToDecimal(txtPreSketchPayment.Text.Trim()) < 0 || Convert.ToDecimal(txtPrePaintPayment.Text.Trim()) < 0 || Convert.ToDecimal(txtArtistOffsiteHour.Text.Trim()) < 0 || Convert.ToDecimal(txtAssistantOffsiteHour.Text.Trim()) < 0)
            {
                sReturn = "All parameters must be greater than or equal to zero.";
            }
            return sReturn;
        }

        protected void cmdDeleteAllPaymentsSameArtist_Click(object sender, EventArgs e)
        {
            try
            {
                oConSQL = conn.SQLOpenConnection();
                Label lblArtist = GridViewByArtist.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblArtist") as Label;
                Label lblTypeClass = GridViewByArtist.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblTypeClass") as Label;
                sSQL = "Spd_BS_DeletePaymentParameterByArtist " + Session["id_system"] + ",'" + lblArtist.Text.Trim() + "','" + lblTypeClass.Text.Trim() + "',1";
                conn.SQLExecCommand(oConSQL, sSQL);
                conn.SQLCloseConnection(oConSQL);
                SqlDataSourcePaymentsByArtist.DataBind();
                GridViewByArtist.DataBind();
                lblMsgModal.Text = "Deleted";
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
    }
}