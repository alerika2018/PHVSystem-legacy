using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using System.Data;
using System.Data.SqlClient;
using PHVSystem.App_Code;

namespace PHVManagement
{
    public partial class ReviewFileSystem : System.Web.UI.Page
    {
        SqlConnection oConSQL;
        Conn conn = new Conn();
        Functions func = new Functions();
        SqlDataReader dr;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack == false)
            {
                if (Session["id_locationUpdate"] != null & Session["id_storeUpdate"] != null & Session["id_artistUpdate"] != null)
                {
                    ddlStudios.SelectedIndex = ddlStudios.Items.IndexOf(ddlStudios.Items.FindByValue(Convert.ToString(Session["id_storeUpdate"])));
                    ddlArtists.SelectedIndex = ddlArtists.Items.IndexOf(ddlArtists.Items.FindByValue(Convert.ToString(Session["id_artistUpdate"])));
                    Session["id_locationUpdate"] = null;
                    Session["id_storeUpdate"] = null;
                    Session["id_artistUpdate"] = null;
                }
                Reload();
            }
        }

        protected void Reload()
        {
            try
            {
                SqlDataSourceReview.DataBind();
                GridViewPaintings.DataBind();

                if (GridViewPaintings.Rows.Count == 0)
                {
                    lblRows.Text = "There are no paintings to review";
                }
                else
                {
                    lblRows.Text = "You have " + Convert.ToString(GridViewPaintings.Rows.Count) + " paintings to review.";
                }
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
        protected void cmdSearch_Click(object sender, EventArgs e)
        {
            Reload();
        }

        protected void cmdImgRV_ServerClick(object sender, EventArgs e)
        {
            GridViewRow Row = ((HtmlControl)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            Image imgPic = (GridViewPaintings.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("imgPic") as Image);
            Image1.ImageUrl = imgPic.ImageUrl;
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_painting').modal('show');", true);
        }

        protected void cmdDel_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((LinkButton)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            hdn_option.Value = "Delete";
            lblContinueMsg.Text = "You are going to delete a painting from the file system, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }

        protected void cmdReviewAll_Click(object sender, EventArgs e)
        {
            try
            {
                Int32 i = 0;
 oConSQL = conn.SQLOpenConnection();
                foreach (GridViewRow row in GridViewPaintings.Rows)
                {                
                    CheckBox chkCheckAll = row.FindControl("chkCheckAll") as CheckBox;
                   
                    if (chkCheckAll.Checked)
                    {
                        HiddenField id_Locations = row.FindControl("lblId") as HiddenField;
                        string sPainting = row.Cells[4].Text;
                        string sSQL = "Spd_UpdateLocationPainting_byNumber_new " + id_Locations.Value + ",'" + sPainting + "'";
                        conn.SQLExecCommand(oConSQL, sSQL);
                        i += 1;
                    }
                   
                }
                conn.SQLCloseConnection(oConSQL);
                if (i > 0)
                {
                    Reload();
                    lblMsgModal.Text = Convert.ToString(i) + " painting(s) reviewed";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        //protected void imgUpdate_Click(object sender, ImageClickEventArgs e)
        //{   
        //    GridViewRow Row = ((LinkButton)sender).Parent.Parent as GridViewRow;
        //    hdnRow.Value = Convert.ToString(Row.RowIndex);
        //    hdn_option.Value = "Update";
        //    lblContinueMsg.Text = "You are going to update the name of the painting, do you want to continue?";
        //    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        //}

        protected void lnkUpdate_Click(object sender, EventArgs e)
        {

            GridViewRow Row = ((LinkButton)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            hdn_option.Value = "Update";
            lblContinueMsg.Text = "You are going to update the name of the painting, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }

        protected void liPaintings_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((ImageButton)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);
                oConSQL = conn.SQLOpenConnection();
                DropDownList liPaintings = GridViewPaintings.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("liPaintings") as DropDownList;
                Image imgPic = GridViewPaintings.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("imgPic") as Image;
                string sSQL= "Spd_GetPaintingURLbyID " + liPaintings.SelectedItem.Value;
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                while (dr.Read())
                {
                    imgPic.ImageUrl = dr.GetString(0);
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

        protected void cmdConfirmContinue_Click(object sender, EventArgs e)
        {
            try
            {                
                HiddenField lblId = GridViewPaintings.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblId") as HiddenField;
                if (hdn_option.Value == "Delete")
                {
                    string sSQL;
                    oConSQL = conn.SQLOpenConnection();
                    string sPainting = GridViewPaintings.Rows[Convert.ToInt32(hdnRow.Value)].Cells[4].Text;
                    sSQL = "Spd_DeletePaintintLocationFromFileSystem " + lblId.Value + ",'" + Session["user"] + "'";
                    conn.SQLExecCommand(oConSQL, sSQL);                                   
                    lblMsgModal.Text = "Painting deleted from file system.";
                    conn.SQLCloseConnection(oConSQL);
                    Reload();
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }
                if (hdn_option.Value == "Update")
                {
                    Session["id_locationUpdate"] = lblId.Value;
                    Session["id_storeUpdate"] = ddlStudios.SelectedItem.Value;
                    Session["id_artistUpdate"] = ddlArtists.SelectedItem.Value;
                    Response.Redirect("UpdatePaintingFileSystem");                    
                }
                
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        
    }
}