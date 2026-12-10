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
    public partial class ReviewInventory : System.Web.UI.Page
    {
        SqlConnection oConSQL;
        Conn conn = new Conn();
        Functions func = new Functions();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                ddlYear.DataBind();
                ddlYear.SelectedIndex = ddlYear.Items.IndexOf(ddlYear.Items.FindByValue(Convert.ToString(DateTime.Now.Year)));
                //InitLabels()
            }
            else
            {
                if (Convert.ToString(Session["saved"]) == "1")
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#nav-tab li:nth-child(2) a').tab('show')", true);
                    Session["saved"] = null;
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            SqlDataSourceInventories.DataBind();
            GridViewInventory.DataBind();
        }

       

        protected void InitGridColumns()
        {
            GridViewSurfaces.Columns[0].Visible = true;
            GridViewSurfaces.Columns[7].Visible = true;
            GridView1Paint.Columns[0].Visible = true;
            GridView1Paint.Columns[5].Visible = true;
            GridViewPaper.Columns[0].Visible = true;
            GridViewPaper.Columns[5].Visible = true;
            GridViewSupplies.Columns[0].Visible = true;
            GridViewSupplies.Columns[6].Visible = true;
            GridViewBrushes.Columns[0].Visible = true;
            GridViewBrushes.Columns[5].Visible = true;
            GridViewPromo.Columns[0].Visible = true;
            GridViewPromo.Columns[6].Visible = true;
            GridViewCandleSupplies.Columns[0].Visible = true;
            GridViewCandleFragance.Columns[6].Visible = true;
        }

        protected void InitLabels()
        {
            lblDateSurfaces.Text = "";
            lblStudioSurfaces.Text = "";
            lblDatePaint.Text = "";
            lblStudioPaint.Text = "";
            lblDateSupplies.Text = "";
            lblStudioSupplies.Text = "";
            lblDatePromo.Text = "";
            lblStudioPromo.Text = "";
            lblDateCandleSupplies.Text = "";
            lblStudioCandleSupplies.Text = "";
            lblDateCandleFragance.Text = "";
            lblStudioCandleFragance.Text = "";

            lbl1.Visible = false;
            lbl2.Visible = false;
            lbl3.Visible = false;
            lbl4.Visible = false;
            lbl5.Visible = false;
            lbl6.Visible = false;
            lbl7.Visible = false;
            lbl8.Visible = false;
            lbl9.Visible = false;
            lbl10.Visible = false;
            lbl11.Visible = false;
            lbl12.Visible = false;
        }

        protected void BindGrids() {
            SqlDataSourceSurfaces.DataBind();
            GridViewSurfaces.DataBind();
            SqlDataSourcePaint.DataBind();
            GridView1Paint.DataBind();
            SqlDataSourcePaper.DataBind();
            GridViewPaper.DataBind();
            SqlDataSourceSupplies.DataBind();
            GridViewSupplies.DataBind();
            SqlDataSourceBrushes.DataBind();
            GridViewBrushes.DataBind();
            SqlDataSourcePromo.DataBind();
            GridViewPromo.DataBind();
            GridViewCandleSupplies.DataBind();
            GridViewCandleFragance.DataBind();
        }
        protected void lnkSelect_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((LinkButton)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
        }

        protected void imgSaveCanvas_Click(object sender, EventArgs e)
        {
            try
            {
                
                oConSQL = conn.SQLOpenConnection();

                foreach (GridViewRow row in GridViewSurfaces.Rows)
                {                    
                    HiddenField hdnID = row.FindControl("hdnID") as HiddenField;
                    DropDownList ddlOrdered = row.FindControl("ddlOrdered") as DropDownList;
                    string s = "Spd_SaveOrderedItems " + hdnID.Value + "," + ddlOrdered.SelectedItem.Value;
                    conn.SQLExecCommand(oConSQL, s);
                }
                Session["saved"] = "1";

                conn.SQLCloseConnection(oConSQL);

                lblMsgModal.Text = "Updated";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);

                
                
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }        
        }
        protected void GridViewInventory_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            switch (e.CommandName)
            {
                case "Select":
                    InitLabels();
                    InitGridColumns();
                    txtDate.Text = GridViewInventory.Rows[Convert.ToInt32(hdnRow.Value)].Cells[1].Text;
                    txtStudio.Text = GridViewInventory.Rows[Convert.ToInt32(hdnRow.Value)].Cells[2].Text;
                    BindGrids();
                    if (GridViewSurfaces.Rows.Count > 0) {
                        lbl1.Visible = true;
                        lbl2.Visible = true;
                        lblDateSurfaces.Text = GridViewSurfaces.Rows[0].Cells[7].Text;
                        Label lblStudio = GridViewSurfaces.Rows[0].FindControl("lblStudio") as Label;
                        lblStudioSurfaces.Text = lblStudio.Text;
                        GridViewSurfaces.Columns[0].Visible = false;
                        GridViewSurfaces.Columns[7].Visible = false;
                    }

                    if (GridView1Paint.Rows.Count > 0)
                    {
                        lbl3.Visible = true;
                        lbl4.Visible = true;
                        lblDatePaint.Text = GridView1Paint.Rows[0].Cells[5].Text;
                        lblStudioPaint.Text = GridView1Paint.Rows[0].Cells[0].Text;
                        GridView1Paint.Columns[0].Visible = false;
                        GridView1Paint.Columns[5].Visible = false;
                    }

                    if (GridViewPaper.Rows.Count > 0) {
                        lbl5.Visible = true;
                        lbl6.Visible = true;
                        lblDateSupplies.Text = GridViewPaper.Rows[0].Cells[5].Text;
                        lblStudioSupplies.Text = GridViewPaper.Rows[0].Cells[0].Text;
                        GridViewPaper.Columns[0].Visible = false;
                        GridViewPaper.Columns[5].Visible = false;
                    }

                    if (GridViewSupplies.Rows.Count > 0) {
                        lbl5.Visible = true;
                        lbl6.Visible = true;
                        lblDateSupplies.Text = GridViewSupplies.Rows[0].Cells[6].Text;
                        lblStudioSupplies.Text = GridViewSupplies.Rows[0].Cells[0].Text;
                        GridViewSupplies.Columns[0].Visible = false;
                        GridViewSupplies.Columns[6].Visible = false;
                    }

                    if (GridViewBrushes.Rows.Count > 0) {
                        lbl7.Visible = true;
                        lbl8.Visible = true;
                        lblDatePromo.Text = GridViewBrushes.Rows[0].Cells[5].Text;
                        lblStudioPromo.Text = GridViewBrushes.Rows[0].Cells[0].Text;
                        GridViewBrushes.Columns[0].Visible = false;
                        GridViewBrushes.Columns[5].Visible = false;
                    }

                    if (GridViewPromo.Rows.Count > 0) {
                        lbl7.Visible = true;
                        lbl8.Visible = true;
                        lblDatePromo.Text = GridViewPromo.Rows[0].Cells[6].Text;
                        lblStudioPromo.Text = GridViewPromo.Rows[0].Cells[0].Text;
                        GridViewPromo.Columns[0].Visible = false;
                        GridViewPromo.Columns[6].Visible = false;
                    }
                    if (GridViewCandleSupplies.Rows.Count > 0)
                    {
                        lbl9.Visible = true;
                        lbl10.Visible = true;
                        lblDateCandleSupplies.Text = GridViewCandleSupplies.Rows[0].Cells[6].Text;
                        lblStudioCandleSupplies.Text = GridViewCandleSupplies.Rows[0].Cells[0].Text;
                        GridViewCandleSupplies.Columns[0].Visible = false;
                        GridViewCandleSupplies.Columns[6].Visible = false;
                    }
                    if (GridViewCandleFragance.Rows.Count > 0)
                    {
                        lbl11.Visible = true;
                        lbl12.Visible = true;
                        lblDateCandleFragance.Text = GridViewCandleFragance.Rows[0].Cells[6].Text;
                        lblStudioCandleFragance.Text = GridViewCandleFragance.Rows[0].Cells[0].Text;
                        GridViewCandleFragance.Columns[0].Visible = false;
                        GridViewCandleFragance.Columns[6].Visible = false;
                    }
                    break;
            }
        }
    }
}