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
    public partial class Home : System.Web.UI.Page
    {
        SqlConnection oConSQL;
        Conn conn = new Conn();
        Functions func = new Functions();
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (Page.IsPostBack == false){
                    Conn conn = new Conn();
                    SqlConnection oConSQL = conn.SQLOpenConnection();
                    SqlDataReader dr;
                    string sSQL = "Spd_GetMsgs " + Session["id_user"];
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    dr.Read();

                    lblMsgAll.Text = dr.GetString(0);
                    lblMsgByUser.Text = dr.GetString(1);

                    dr.Close();
                    conn.SQLCloseConnection(oConSQL);

                    if (lblMsgAll.Text == "")
                    {
                        div_alertAllUsers.Visible = false;
                    }
                    else
                    {
                        div_alertAllUsers.Visible = true;
                    }

                    if (lblMsgByUser.Text == "")
                    {
                        div_alertUser.Visible = false;
                    }
                    else
                    {
                        div_alertUser.Visible = true;
                    }
                    Loads();
                }
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void Loads()
        {
            SqlDataSourceCheck.DataBind();
            SqlDataSourceBonus.DataBind();
            SqlDataSourceFileSystem.DataBind();
            GridViewBonus.DataBind();
            GridViewReviews.DataBind();
            GridViewFileSystem.DataBind();
            string sCount = "";
            //if (GridViewFileSystem.Rows.Count > 0)
            //{
            //    if (Convert.ToInt32(Session["id_profile"]) != 1 && GridViewFileSystem.Rows.Count>0)
            //    {
            //        //no es admin
            //        lblMessageFileSystem.Text = "Please mark as done the paintings that are already cut and saved in the file system, otherwise, cut them and put them in the       filing cabinet and then mark them as done.";
            //    }
            //    sCount = Convert.ToString(GridViewFileSystem.Rows.Count);
            //    lblRowsPaintingns.Text = sCount + " row(s) found.";
            //}
            InitFileSistemGrid();

            if (GridViewReviews.Rows.Count > 0)
            {
                sCount = Convert.ToString(GridViewReviews.Rows.Count);
                lblRowsReviews.Text = sCount + " row(s) found.";
            }
            else
            {
                lblRowsReviews.Text = "";
            }
            if (GridViewBonus.Rows.Count > 0)
            {
                sCount = Convert.ToString(GridViewBonus.Rows.Count);
                lblRowsBonus.Text = sCount + " row(s) found.";
            }
            else
            {
                lblRowsBonus.Text = "";
            }
        }

        protected void cmdMarkASDone_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((System.Web.UI.WebControls.Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            hdn_option.Value = "done";
            lblContinueMsg.Text = "You are going to mark a painting as done and ready in file system, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }

        protected void cmdConfirmContinue_Click(object sender, EventArgs e)
        {
            try
            {
                string sSQL="";
                oConSQL = conn.SQLOpenConnection();
                HiddenField lblId = GridViewFileSystem.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblId") as HiddenField;
             
                if (hdn_option.Value == "done")
                {
                    sSQL = "Spd_MarkPaintingAsCut " + lblId.Value;
                    lblMsgModal.Text = "Painting marked as done!";
                }
                if (hdn_option.Value == "undo")
                {
                    sSQL = "Spd_MarkPaintingAsNotCut " + lblId.Value;
                    lblMsgModal.Text = "Painting marked as undone!";
                }

                conn.SQLExecCommand(oConSQL, sSQL);                
                conn.SQLCloseConnection(oConSQL);

                Loads();

                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void cmdImgRV_ServerClick(object sender, EventArgs e)
        {
            GridViewRow Row = ((System.Web.UI.HtmlControls.HtmlButton)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            Image imgPic = (GridViewFileSystem.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("imgPic") as Image);
            Image1.ImageUrl = imgPic.ImageUrl;
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_painting').modal('show');", true);
        }

        protected void cmdSearch_Click(object sender, EventArgs e)
        {
            InitFileSistemGrid();

           
        }

        protected void InitFileSistemGrid()
        {
            string sCount;
            SqlDataSourceFileSystem.DataBind();
            GridViewFileSystem.DataBind();
            if (GridViewFileSystem.Rows.Count > 0)
            {
                if (Convert.ToInt32(Session["id_profile"]) != 1 && GridViewFileSystem.Rows.Count > 0)
                {
                    //no es admin
                    lblMessageFileSystem.Text = "Please mark as done the paintings that are already cut and saved in the file system, otherwise, cut them and put them in the       filing cabinet and then mark them as done.";
                }
                sCount = Convert.ToString(GridViewFileSystem.Rows.Count);
                lblRowsPaintingns.Text = sCount + " row(s) found.";

                foreach (GridViewRow row in GridViewFileSystem.Rows)
                {
                    Button cmdMarkASDone = row.FindControl("cmdMarkASDone") as Button;
                    Button cmdMarkASUnDone = row.FindControl("cmdMarkASUnDone") as Button;
                    Label lblDone = row.FindControl("lblDone") as Label;
                    if (lblDone.Text == "No")
                    {
                        cmdMarkASDone.Visible = true;
                        cmdMarkASUnDone.Visible = false;
                    }
                    else
                    {
                        cmdMarkASDone.Visible = false;
                        cmdMarkASUnDone.Visible = true;
                    }
                }
            }
        }

        protected void cmdMarkASUnDone_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((System.Web.UI.WebControls.Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            hdn_option.Value = "undo";
            lblContinueMsg.Text = "You are going to mark a painting as NOT done, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }
    }
}