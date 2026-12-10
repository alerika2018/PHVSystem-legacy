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
    public partial class FileSystemReviewed : System.Web.UI.Page
    {
        SqlConnection oConSQL;
        Conn conn = new Conn();        
        Functions func = new Functions();
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void Bind()
        {
            SqlDataSourceReview.DataBind();
            GridViewFS.DataBind();
        }

        protected void cmdDel_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Control)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            lblContinueMsg.Text = "You're going to permanently delete a painting from the file system, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }

        protected void image_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Control)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            Image imgPic = (GridViewFS.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("imgPic") as Image);
            Image1.ImageUrl = imgPic.ImageUrl;
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_painting').modal('show');", true);
        }

        protected void cmdConfirmContinue_Click(object sender, EventArgs e)
        {
            try
            {
                HiddenField hdnId = GridViewFS.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnId") as HiddenField;
                Int32 id_Locations = Convert.ToInt32(hdnId.Value); // Convert.ToInt32(GridViewFS.Rows[Convert.ToInt32(hdnRow.Value)].Cells[0].Text);
                oConSQL = conn.SQLOpenConnection();
                string sSQL = "Spd_BS_DeletePaintintLocationFromFileSystem " + Convert.ToString(id_Locations) + ",'" + Session["user"] + "'";
                conn.SQLExecCommand(oConSQL, sSQL);
                Bind();
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            
        }

        protected void ddlStudios_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewFS.AllowPaging = false;
            Bind();
            if (GridViewFS.Rows.Count > 0)
            {
                lblRows.Text = Convert.ToString(GridViewFS.Rows.Count) + " rows found.";
            }
            else
            {
                lblRows.Text = "";
            }
            GridViewFS.AllowPaging = true;
        }
    }
}