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
using System.Globalization;

namespace PHVManagement
{
    public partial class ReviewBonus : System.Web.UI.Page
    {
        public SqlConnection oConSQL;
        public SqlDataReader dr;
        public Conn conn = new Conn();
        Variables vars = new Variables();
        Functions func = new Functions();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack==false)
            {
                SqlDataSourceToReviwed.DataBind();
                GridViewBonusReviewed.DataBind();

                ValidateDateInGridViewBonus();
                if (GridViewBonusReviewed.Rows.Count > 0)
                {
                    lblBonusReviewed.Visible = true;                    
                }
                else
                {
                    lblBonusReviewed.Visible = false;
                }
            }
            
        }

        protected void ValidateDateInGridViewBonus()
        {
            
            if (Convert.ToString(Session["browser"]) != "InternetExplorer")// & Convert.ToString(Session["browser"]) != "Firefox")
            {
                GridViewReviewBonus.DataBind();
                SqlDataSourceToReviwed.DataBind();

                if (GridViewReviewBonus.Rows.Count > 0)
                {
                    foreach (GridViewRow row in GridViewReviewBonus.Rows)
                    {
                        ImageButton imgCal = row.FindControl("imgCal") as ImageButton;
                        CalendarExtender CalendarExtender1 = row.FindControl("CalendarExtender1") as CalendarExtender;
                        TextBox hdnDateExtender = row.FindControl("hdnDateExtender") as TextBox;
                        TextBox txtDate = row.FindControl("txtDate") as TextBox;
                        string sDate = txtDate.Text;
                        txtDate.Text = Convert.ToDateTime(sDate).ToString("yyyy-MM-dd");
                        imgCal.Visible = false;
                        CalendarExtender1.TargetControlID = "hdnDateExtender";
                    }
                }
            }
        }

        protected void cmdDeleteReviewBonus_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            hdn_option.Value = "Delete";
            lblContinueMsg.Text = "You are going to delete a bonus, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }

        protected void cmdDeleteReviewed_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            hdn_option.Value = "Delete_Reviewed";
            lblContinueMsg.Text = "You are going to delete a reviewed bonus, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }

        protected string CheckInfo( DropDownList ddlStudio,TextBox txtDate, TextBox txtDescription, TextBox txtAmount)
        {   
            if (Convert.ToInt32(ddlStudio.SelectedItem.Value) == 0)
            {
                return "Select an studio";
            }
            CultureInfo enUS = new CultureInfo("en-US");            
            DateTime dateValue;
            if (Convert.ToString(Session["browser"]) != "InternetExplorer")
            {
                if (DateTime.TryParseExact(txtDate.Text, "yyyy-MM-dd", enUS, DateTimeStyles.None, out dateValue) == false)
                {
                    return "Select a valid date using mm/dd/yyyy format";
                }
            }
            else
            {
                if (DateTime.TryParseExact(txtDate.Text, "MM/dd/yyyy", enUS, DateTimeStyles.None, out dateValue) == false)
                {
                    return "Select a valid date using mm/dd/yyyy format";
                }
            }
            
            if (txtDescription.Text.Trim() == "")
            {
                return "Insert a description";
            }
            if (Convert.ToDecimal(txtAmount.Text) == 0)
            {
                return "Amount is missing";
            }
            return "";
        }
        protected void cmdReviewAll_Click(object sender, EventArgs e)
        {
            try
            {
                Boolean bReview = false;
                oConSQL= conn.SQLOpenConnection();
                foreach (GridViewRow row in GridViewReviewBonus.Rows)
                {
                    CheckBox chkReview = row.FindControl("chkReview") as CheckBox;
                    TextBox txtDescription1 = row.FindControl("txtDescription") as TextBox;
                    string sDesc = txtDescription1.Text;
                    if (chkReview.Checked == true)
                    {
                        HiddenField hdnID = row.FindControl("hdnID") as HiddenField;
                        Int32 id = Convert.ToInt32(hdnID.Value);
                        DropDownList ddlStore = row.FindControl("ddlStores") as DropDownList;
                        TextBox txtDate = row.FindControl("txtDate") as TextBox;
                        TextBox txtAmount = row.FindControl("txtAmount") as TextBox;
                        TextBox txtDescription = row.FindControl("txtDescription") as TextBox;

                        string sMsg = CheckInfo(ddlStore, txtDate, txtDescription, txtAmount);
                        if (sMsg != "")
                        {
                            SqlDataSourceToReviwed.DataBind();
                            GridViewReviewBonus.DataBind();
                            lblMsgModal.Text = sMsg;
                            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                            return;
                        }


                        string s = "Spd_ReviewArtistBonus " + id + ",";
                        s += ddlStore.SelectedItem.Value + ",'" + txtDate.Text.Trim() + "','" + txtAmount.Text.Trim() + "','" + txtDescription.Text.Trim().Replace("'", "") + "'";
                        conn.SQLExecCommand(oConSQL, s);
                        bReview = true;
                    }
                }
                conn.SQLCloseConnection(oConSQL);
                if (bReview == true)
                {                    
                    SqlDataSourceToReviwed.DataBind();
                    GridViewReviewBonus.DataBind();
                    ValidateDateInGridViewBonus();
                    lblMsgModal.Text = "Done!";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void cmdConfirmContinue_Click(object sender, EventArgs e)
        {
            try
            {
                string s;
                oConSQL = conn.SQLOpenConnection();
                if (hdn_option.Value == "Delete")
                {
                    //Delete a bonus
                    HiddenField hdnID = GridViewReviewBonus.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnID") as HiddenField;                    
                    s = "Spd_DeleteArtistBonus " + hdnID.Value + "," + Session["id_user"];
                    conn.SQLExecCommand(oConSQL, s);
                    SqlDataSourceToReviwed.DataBind();
                    GridViewReviewBonus.DataBind();
                    ValidateDateInGridViewBonus();
                }
                if (hdn_option.Value == "Delete_Reviewed")
                {
                    //Delete a reviewed bonus
                    HiddenField hdnID = GridViewBonusReviewed.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnID") as HiddenField;
                    s = "Spd_DeleteArtistBonus " + hdnID.Value + "," + Session["id_user"];
                    conn.SQLExecCommand(oConSQL, s);
                    SqlDataSourceBonusReviewed.DataBind();
                    GridViewBonusReviewed.DataBind();
                }
                conn.SQLCloseConnection(oConSQL);
                lblMsgModal.Text = "Deleted";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
    }
}