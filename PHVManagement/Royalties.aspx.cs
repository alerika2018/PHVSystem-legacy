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
    public partial class Royalties : System.Web.UI.Page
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
                if (Convert.ToString(Session["browser"]) != "InternetExplorer") // & Convert.ToString(Session["browser"]) != "Firefox")
                {
                    divInitButtonDate.Attributes.Remove("class");
                    divInitButtonDate.Attributes.Add("class", "");
                    divEndButtonDate.Attributes.Remove("class");
                    divEndButtonDate.Attributes.Add("class", "");

                    divInitDate.Attributes.Remove("Class");
                    divInitDate.Attributes.Add("class", "col-lg-2");
                    divEndDate.Attributes.Remove("Class");
                    divEndDate.Attributes.Add("class", "col-lg-2");

                    divInitButtonDate.Visible = false;
                    divEndButtonDate.Visible = false;
                    CalendarExtender1.TargetControlID = "hdnInitDateExtender";
                    CalendarExtender2.TargetControlID = "hdnEndDateExtender";
                }
            }
        }

        protected void cmdInitialize_Click(object sender, EventArgs e)
        {

            try
            {
                string sMsg=Validations();
                if (sMsg != "")
                {
                    lblMsgModal.Text = sMsg;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }
                SqlDataSource_Royalties.DataBind();
                GridViewRoyalties.DataBind();

                lblStudio.Text = "Studio: " + ddlStudio.SelectedItem.Text;
                lblRoyalties.Text = "Royalties from: " + txtInitDate.Text + " to " + txtEndDate.Text;
                hdn_id_store.Value = ddlStudio.SelectedItem.Value;
                hdn_date1.Value = txtInitDate.Text;
                hdn_date2.Value = txtEndDate.Text;

                foreach (GridViewRow row in GridViewRoyalties.Rows)
                {

                }
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);                
            }
        }

        protected string Validations()
        {
            if (ddlStudio.SelectedItem.Value == "")
            {
                return "Select studio.";
            }
            if (txtInitDate.Text.Trim() == "" || txtEndDate.Text.Trim() == "")
            {
                return "Select dates.";
            }
            else
            {
                if (Convert.ToDateTime(txtInitDate.Text.Trim()) > Convert.ToDateTime(txtEndDate.Text.Trim()))
                {
                    return "Invalid dates.";
                }
                else
                {
                    return "";
                }
            }
        }
        protected void cmdCalculate_Click(object sender, EventArgs e)
        {
            try
            {
                Int32 id_royalties;
                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_SaveRoyaltiesID " + ddlStudio.SelectedItem.Value + ",'" + hdn_date1.Value + "','" + hdn_date2.Value + "'," + Session["id_user"];
                dr = conn.SQLOpenRd(oConSQL,sSQL);
                dr.Read();
                id_royalties = Convert.ToInt32(dr[0]);
                dr.Close();
                sSQL = "Spd_BS_DeleteRoyaltiesDetailByID " + Convert.ToSingle(id_royalties);
                conn.SQLExecCommand(oConSQL, sSQL);

                Int32 TotaliStock = 0;
                Int32 TotaliOrdered_LastWeek = 0;
                Int32 TotaliStock_LastWeek = 0;
                Int32 TotalTotalUsed = 0;
                Int32 TotalSeats = 0;
                Int32 Totaladjustment_lastweek = 0;
                Int32 TotaliStock_LastWeek_plus_adjustment_lastweek = 0;

                foreach (GridViewRow row in GridViewRoyalties.Rows)
                {
                    Int32 iMerma = 0;
                    TextBox txtSeats = row.FindControl("txtSeats") as TextBox;
                    Int32 iSeats = Convert.ToInt32(txtSeats.Text);
                    HiddenField hdnID = row.FindControl("hdnID") as HiddenField;
                    TotalSeats += iSeats;

                    Label lbliOrdered_LastWeek = row.FindControl("lbliOrdered_LastWeek") as Label;
                    Int32 iOrdered_LastWeek = Convert.ToInt32(lbliOrdered_LastWeek.Text) ;
                    TotaliOrdered_LastWeek += iOrdered_LastWeek;

                    Label lbliUsedByArtistPrePaint = row.FindControl("lbliUsedByArtistPrePaint") as Label;
                    Int32 iUsedByArtistPrePaint = Convert.ToInt32(lbliUsedByArtistPrePaint.Text);

                    Label lbliUsedByArtist = row.FindControl("lbliUsedByArtist") as Label;
                    Int32 iUsedByArtist= Convert.ToInt32(lbliUsedByArtist.Text);

                    Label lbliTotalUsed = row.FindControl("lbliTotalUsed") as Label;
                    Int32 iTotalUsed = Convert.ToInt32(lbliTotalUsed.Text);
                    TotalTotalUsed += iTotalUsed;

                    Label lbliStock_LastWeek = row.FindControl("lbliStock_LastWeek") as Label;
                    Int32 iStock_LastWeek= Convert.ToInt32(lbliStock_LastWeek.Text);
                    TotaliStock_LastWeek += iStock_LastWeek;

                    Label lbladjustment_lastweek = row.FindControl("lbladjustment_lastweek") as Label;
                    Int32 adjustment_lastweek = Convert.ToInt32(lbladjustment_lastweek.Text);
                    Totaladjustment_lastweek += adjustment_lastweek;

                    Label lbliStock_LastWeek_plus_adjustment_lastweek = row.FindControl("lbliStock_LastWeek_plus_adjustment_lastweek") as Label;
                    Int32 iStock_LastWeek_plus_adjustment_lastweek = Convert.ToInt32(lbliStock_LastWeek_plus_adjustment_lastweek.Text);
                    TotaliStock_LastWeek_plus_adjustment_lastweek += iStock_LastWeek_plus_adjustment_lastweek;

                    Label lbliStock = row.FindControl("lbliStock") as Label;
                    Int32 iStock= Convert.ToInt32(lbliStock.Text);
                    TotaliStock += iStock;

                    TextBox txtAdjustment = row.FindControl("txtAdjustment") as TextBox;
                    iMerma = iStock_LastWeek + iOrdered_LastWeek - Convert.ToInt32(txtSeats.Text) - iStock + Convert.ToInt32(txtAdjustment.Text);

                    Label lblMerma = row.FindControl("lblMerma") as Label;
                    lblMerma.Text = Convert.ToString(iMerma);

                    sSQL = "Spd_BS_SaveRoyaltiesDetails " + Convert.ToString(id_royalties) + "," + Convert.ToString(iSeats) + "," + Convert.ToString(hdnID.Value) + ",";
                    sSQL += Convert.ToString(iOrdered_LastWeek) + "," + Convert.ToString(iUsedByArtist) + "," + Convert.ToString(iUsedByArtistPrePaint) + "," ;
                    sSQL += Convert.ToString(iTotalUsed) + "," + Convert.ToString(iStock_LastWeek) + "," + Convert.ToString(adjustment_lastweek) + ",";
                    sSQL += Convert.ToString(iStock) + "," + txtAdjustment.Text;

                    conn.SQLExecCommand(oConSQL, sSQL);
                }


                Label lblTotaliStock = GridViewRoyalties.FooterRow.FindControl("lblTotaliStock") as Label;
                Label lblMessageSaved = GridViewRoyalties.FooterRow.FindControl("lblMessageSaved") as Label;
                Label lblTotaliOrdered_LastWeek = GridViewRoyalties.FooterRow.FindControl("lblTotaliOrdered_LastWeek") as Label;
                Label lblTotaliStock_LastWeek = GridViewRoyalties.FooterRow.FindControl("lblTotaliStock_LastWeek") as Label;
                Label lblTotaladjustment_lastweek = GridViewRoyalties.FooterRow.FindControl("lblTotaladjustment_lastweek") as Label;
                Label lblTotaliStock_LastWeek_plus_adjustment_lastweek = GridViewRoyalties.FooterRow.FindControl("lblTotaliStock_LastWeek_plus_adjustment_lastweek") as Label;
                Label lbliTotalTotalUsed = GridViewRoyalties.FooterRow.FindControl("lbliTotalTotalUsed") as Label;
                Label lbliTotalSeats = GridViewRoyalties.FooterRow.FindControl("lbliTotalSeats") as Label;

                lblTotaliStock.Text = Convert.ToString(TotaliStock);
                lblTotaliOrdered_LastWeek.Text = Convert.ToString(TotaliOrdered_LastWeek);
                lblTotaliStock_LastWeek.Text = Convert.ToString(TotaliStock_LastWeek);
                lblTotaladjustment_lastweek.Text = Convert.ToString(Totaladjustment_lastweek);
                lblTotaliStock_LastWeek_plus_adjustment_lastweek.Text = Convert.ToString(TotaliStock_LastWeek_plus_adjustment_lastweek);
                lbliTotalTotalUsed.Text = Convert.ToString(TotalTotalUsed);
                lbliTotalSeats.Text = Convert.ToString(TotalSeats);


                conn.SQLCloseConnection(oConSQL);
                lblMessageSaved.Text = "Royalties saved";
                lblMsgModal.Text = "Royalties saved";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
    }
}