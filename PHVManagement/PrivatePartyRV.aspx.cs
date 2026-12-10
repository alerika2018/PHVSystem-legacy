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
    public partial class PrivatePartyRV : System.Web.UI.Page
    {
        Conn conn = new Conn();
        SqlConnection oConSQL;
        SqlCommand oCommand = new SqlCommand();
        Functions func = new Functions();
        string sSQL;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void cmdSearch_Click(object sender, EventArgs e)
        {
            try
            {
                GridViewPrivateParty.AllowPaging = false;
                SqlDataSourceList.DataBind();
                GridViewPrivateParty.DataBind();

                if (GridViewPrivateParty.Rows.Count > 0)
                {
                    lblGridRows.Text = "Private Parties found: " + GridViewPrivateParty.Rows.Count.ToString();
                    GridViewPrivateParty.AllowPaging = true;
                    GridViewPrivateParty.PageSize = 30;
                    lblGridRows.Visible = true;
                }
                else
                {
                    lblGridRows.Visible = false;
                }
                foreach (GridViewRow row in GridViewPrivateParty.Rows)
                {
                    if (row.Cells[3].Text == "New")
                    {
                        row.CssClass = "table-info";
                    }
                    if (row.Cells[3].Text == "Overlapping")
                    {
                        row.CssClass = "table-warning";
                    }
                    if (row.Cells[3].Text == "Pending")
                    {
                        row.CssClass = "table-success";
                    }
                    if (row.Cells[3].Text == "Created on Calendar")
                    {
                        row.CssClass = "table-secondary";
                        row.FindControl("btnDelete").Visible = false;
                    }
                    if (row.Cells[3].Text == "Canceled")
                    {
                        row.CssClass = "table-dark";                    
                    }                
                }
                ReloadDetailsViewPP("0", false);
                ReloadDetailsViewOffsite("0", false);                
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
           
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);

            lblDeleteMsg.Text = "You are going to delete a private party permanently, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_change').modal('show');", true);
        }

        protected void ReloadDetailsViewPP(string id, bool bVisible)
        {
            hdnIDInSite.Value = id;
            SqlDataSourcePP.DataBind();
            DetailsViewPPInsite.DataBind();
            DetailsViewPPInsite.Visible = bVisible;
        }

        protected void ReloadDetailsViewOffsite(string id, bool bVisible)
        {
            hdnIDOffSite.Value = id;
            SqlDataSourcePPOfSite.DataBind();
            DetailsViewPPOffSite.DataBind();
            DetailsViewPPOffSite.Visible = bVisible;
        }
        protected void btnSelect_Click(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                HiddenField hdnIDRow = GridViewPrivateParty.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnID") as HiddenField;
                
                if (Row.Cells[1].Text == "InSite")
                {
                    //hide PPOffsite
                    ReloadDetailsViewOffsite("0", false);                    
                    //****************************

                    ReloadDetailsViewPP(hdnIDRow.Value, true);                    
                    TextBox txtDate = DetailsViewPPInsite.FindControl("txtDate") as TextBox;
                    if (Convert.ToDateTime(txtDate.Text)< DateTime.Now)
                    {
                        Button btnSave = DetailsViewPPInsite.FindControl("btnSave") as Button;
                        btnSave.Visible = false;
                    }
                }
                if (Row.Cells[1].Text == "OffSite")
                {
                    //hide PP
                    ReloadDetailsViewPP("0", false);                    
                    //*******************

                    ReloadDetailsViewOffsite(hdnIDRow.Value, true);                    
                    TextBox txtDate = DetailsViewPPOffSite.FindControl("txtDate") as TextBox;
                    if (Convert.ToDateTime(txtDate.Text) < DateTime.Now)
                    {
                        Button btnSave = DetailsViewPPOffSite.FindControl("btnSavePffSite") as Button;
                        btnSave.Visible = false;
                    }
                }
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                //Save InSite PP
                DropDownList ddlStudios = DetailsViewPPInsite.FindControl("ddlStudios") as DropDownList;
                TextBox txtDate = DetailsViewPPInsite.FindControl("txtDate") as TextBox;
                DropDownList ddlHour = DetailsViewPPInsite.FindControl("ddlHour") as DropDownList;
                DropDownList ddlMinute = DetailsViewPPInsite.FindControl("ddlMinute") as DropDownList;
                DropDownList ddlGuests = DetailsViewPPInsite.FindControl("ddlGuests") as DropDownList;
                DropDownList ddlTypeClass = DetailsViewPPInsite.FindControl("ddlTypeClass") as DropDownList;
                TextBox txtComents = DetailsViewPPInsite.FindControl("txtComents") as TextBox;
                DropDownList ddlStatus = DetailsViewPPInsite.FindControl("ddlStatus") as DropDownList;

                string sDate = txtDate.Text.Trim() + " " + ddlHour.SelectedItem.Text + ":" + ddlMinute.SelectedItem.Text;

                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_UpdatePPInSite " + Convert.ToString(hdnIDInSite.Value) + "," + ddlStatus.SelectedItem.Value + ",'" + sDate + "'," + ddlGuests.SelectedItem.Text + "," ;
                sSQL += ddlTypeClass.SelectedItem.Value + ",'" + txtComents.Text.Trim().Replace("'", "") + "'," + ddlStatus.SelectedItem.Value + "," + Session["id_user"];
                conn.SQLExecCommand(oConSQL, sSQL);
                conn.SQLCloseConnection(oConSQL);
                lblMsgModal.Text = "Private Party updated";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
        }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void btnSavePffSite_Click(object sender, EventArgs e)
        {
            try
            {
                //Save Offsite PP
                DropDownList ddlStudios = DetailsViewPPOffSite.FindControl("ddlStudios") as DropDownList;
                TextBox txtDate = DetailsViewPPOffSite.FindControl("txtDate") as TextBox;
                DropDownList ddlHour = DetailsViewPPOffSite.FindControl("ddlHour") as DropDownList;
                DropDownList ddlMinute = DetailsViewPPOffSite.FindControl("ddlMinute") as DropDownList;            
                DropDownList ddlGuests = DetailsViewPPOffSite.FindControl("ddlGuests") as DropDownList;
                DropDownList ddlTypeClass = DetailsViewPPOffSite.FindControl("ddlTypeClass") as DropDownList;
                TextBox txtComents = DetailsViewPPOffSite.FindControl("txtComents") as TextBox;
                DropDownList ddlStatus = DetailsViewPPOffSite.FindControl("ddlStatus") as DropDownList;
                TextBox txtPartyStreet = DetailsViewPPOffSite.FindControl("txtPartyStreet") as TextBox;
                TextBox txtPartyStreet2  = DetailsViewPPOffSite.FindControl("txtPartyStreet2") as TextBox;
                TextBox txtPartyCity = DetailsViewPPOffSite.FindControl("txtPartyCity") as TextBox;
                DropDownList ddlPartyStates = DetailsViewPPOffSite.FindControl("ddlPartyStates") as DropDownList;
                TextBox txtPartyZipCode = DetailsViewPPOffSite.FindControl("txtPartyZipCode") as TextBox;

                string sDate = txtDate.Text.Trim() + " " + ddlHour.SelectedItem.Text + ":" + ddlMinute.SelectedItem.Text;

                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_UpdatePPOFFSite " + hdnIDOffSite.Value + "," + ddlStudios.SelectedItem.Value + ",'";
                sSQL += sDate + "'," + ddlGuests.SelectedItem.Text + "," + ddlTypeClass.SelectedItem.Value + ",'" + txtComents.Text.Trim().Replace("'", "");
                sSQL += "'," + ddlStatus.SelectedItem.Value + ",'" + txtPartyStreet.Text.Trim().Replace("'", "") + "','" + txtPartyStreet2.Text.Trim().Replace("'", "") + "','";
                sSQL += txtPartyCity.Text.Trim().Replace("'", "") + "'," + ddlPartyStates.SelectedItem.Value + ",'" + txtPartyZipCode.Text + "'";
                conn.SQLExecCommand(oConSQL, sSQL);
                conn.SQLCloseConnection(oConSQL);
                lblMsgModal.Text = "Offsite Private Party updated";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void cmdConfirmDelete_Click(object sender, EventArgs e)
        {
            try
            {
                oConSQL = conn.SQLOpenConnection();
                HiddenField hdnID = GridViewPrivateParty.Rows[Convert.ToInt32(hdnRow)].FindControl("hdnID") as HiddenField;
                sSQL = "Spd_BS_DeletePrivateParty " + GridViewPrivateParty.Rows[Convert.ToInt32(hdnRow)].Cells[1].Text + "," + hdnID.Value;
                conn.SQLExecCommand(oConSQL, sSQL);
                ReloadDetailsViewPP("0", false);
                ReloadDetailsViewOffsite("0", false);
            }
            catch (Exception ex)
            {                
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
    }
}