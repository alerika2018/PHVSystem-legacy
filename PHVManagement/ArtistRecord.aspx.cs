using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using System.IO;
using System.Net;
using System.ComponentModel;

namespace PHVManagement
{
    public partial class ArtistRecord : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
           

            if (Page.IsPostBack==false)
            {                
                if (Convert.ToBoolean(Session["ViewEveryoneInfo"])==false)
                {
                    SqlDataSourceArtists.DataBind();
                    ddlArtists.DataBind();
                    ddlArtists.SelectedIndex = ddlArtists.Items.IndexOf(ddlArtists.Items.FindByValue(Convert.ToString(Session["id_Artist_checkin"])));
                    ddlArtists.Enabled = false;
                    hdnArtist.Value = Convert.ToString(Session["id_Artist_checkin"]);
                    FillGrids();
                }
                else
                {
                    ddlArtists.SelectedIndex = ddlArtists.Items.IndexOf(ddlArtists.Items.FindByValue(Convert.ToString(0)));
                }
            }
        }

        protected void imgDownload_ServerClick(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((HtmlControl)sender).Parent.Parent as GridViewRow;
                hdnRowNotification.Value = Convert.ToString(Row.RowIndex);

                String sFile = GridViewArchive.Rows[Convert.ToInt32(hdnRowNotification.Value)].Cells[2].Text;
                if (sFile == "" || sFile == "&nbsp;")
                {
                    return;
                }
                string sBack = @"\";
                string path = Server.MapPath("PayRoll_Pdfs" + sBack + sFile);
                Response.ContentType = "Application/pdf";
                Response.AppendHeader("Content-Disposition", "attachment; filename=" + sFile);
                Response.TransmitFile(path);
                Response.End();

               

            }
            catch (Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }

        }

        protected void ddlArtists_SelectedIndexChanged(object sender,EventArgs e)
        {
            FillGrids();
        }

        protected void FillGrids()
        {
            hdnArtist.Value = ddlArtists.SelectedItem.Value;
            SqlDataSourceAsissting.DataBind();
            SqlDataSourceBonus.DataBind();
            SqlDataSourceArchive.DataBind();

            GridViewCount.AllowPaging = false;
            SqlDataSourceCount.DataBind();
            GridViewCount.DataBind();
            lblRows.Text = "Class count  - Records found: " + Convert.ToString( GridViewCount.Rows.Count.ToString());
            GridViewCount.AllowPaging = true;

            GridViewReviews.AllowPaging = false;
            SqlDataSourceReviews.DataBind();
            GridViewReviews.DataBind();
            lblRowsClasses.Text = "Classes - Records found: " + Convert.ToString(GridViewReviews.Rows.Count.ToString());
            GridViewReviews.AllowPaging = true;

            GridViewAsissting.AllowPaging = false;
            GridViewAsissting.DataBind();
            lblRowsAssistings.Text = "Asisstings - Records found: " + Convert.ToString(GridViewAsissting.Rows.Count.ToString());
            GridViewAsissting.AllowPaging = true;

            GridViewBonusReviewed.AllowPaging = false;
            GridViewBonusReviewed.DataBind();
            lblRowsBonus.Text = "Bonus - Records found: " + Convert.ToString(GridViewBonusReviewed.Rows.Count.ToString());
            GridViewBonusReviewed.AllowPaging = true;

            GridViewArchive.AllowPaging = false;
            GridViewArchive.DataBind();
        }

        protected void GridViewReviews_PageIndexChanged(object sender, EventArgs e)
        {

            hfTab.Value = "classes";

        }

        protected void GridViewAsissting_PageIndexChanged(object sender, EventArgs e)
        {
            hfTab.Value = "assisting";
        }

        protected void GridViewBonusReviewed_PageIndexChanged(object sender, EventArgs e)
        {
            hfTab.Value = "bonus";
        }
    }
}