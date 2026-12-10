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
using System.IO;
using System.Configuration;

namespace PHVManagement
{
    public partial class UploadPicsCheckList : System.Web.UI.Page
    {
        SqlDataReader dr;
        Conn conn = new Conn();
        SqlConnection oConSQL;
        string sSQL="";
        Functions func = new Functions();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack == false)
            {
                ReloadGrids();
                if (GridViewCheckList.Rows.Count > 0)
                {
                    InitDivs();
                }
            }
        }

        protected void InitDivs()
        {
            divGridReports.Visible = true;
            divGridReports.Attributes.Remove("class");
            divGridReports.Attributes.Add("class", "col-lg-12");

            divEditPics.Visible = false;
            divEditPics.Attributes.Remove("Class");
        }

        protected void Divs6by6()
        {
            divGridReports.Visible = true;
            divGridReports.Attributes.Remove("class");
            divGridReports.Attributes.Add("class", "col-lg-6");

            divEditPics.Visible = true;
            divEditPics.Attributes.Remove("Class");
            divEditPics.Attributes.Add("class", "col-lg-6");
        }

        protected void btnupload_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlReports.SelectedItem.Value == "0")
                {
                    lblMsgModal.Text = "Select a report";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }

                if (Session["iTotalFiles"] != null)
                {
                    lblMsgModal.Text = Convert.ToString(Session["iTotalFiles"]) + " file(s) uploaded";
                    Session["iTotalFiles"] = null;

                    ReloadGrids();
                }
                else
                {
                    lblMsgModal.Text = "0 files uploaded";
                }
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void ReloadGrids()
        {
            SqlDataSource_StudioCheckList.DataBind();
            GridViewCheckList.DataBind();
            SqlDataSourceFiles.DataBind();
            GridViewPics.DataBind();
        }

        
        protected string  ResizeImage(string image, int width, int height, string sPath,string sFileName, string sExt)
        {
            try
            {
                string Okey = "1";
                System.Drawing.Image oImg = System.Drawing.Image.FromFile(HttpContext.Current.Server.MapPath("~/" + ConfigurationManager.AppSettings[Okey] + image));                

                System.Drawing.Image oThumbNail = new System.Drawing.Bitmap(width, height);//, System.Drawing.Imaging.PixelFormat.Format24bppRgb

                System.Drawing.Graphics oGraphic = System.Drawing.Graphics.FromImage(oThumbNail);

                oGraphic.CompositingQuality = System.Drawing.Drawing2D.CompositingQuality.HighQuality;

                //set smoothing mode to high quality
                oGraphic.SmoothingMode = System.Drawing.Drawing2D.SmoothingMode.HighQuality;
                //set the interpolation mode
                oGraphic.InterpolationMode = System.Drawing.Drawing2D.InterpolationMode.HighQualityBicubic;
                //set the offset mode
                oGraphic.PixelOffsetMode = System.Drawing.Drawing2D.PixelOffsetMode.HighQuality;

                System.Drawing.Rectangle oRectangle = new System.Drawing.Rectangle(0, 0, width, height);

                oGraphic.DrawImage(oImg, oRectangle);

                if (sExt != ".png" & sExt != ".PNG")
                {
                    oThumbNail.Save(HttpContext.Current.Server.MapPath(sPath + sFileName.Replace(".jpeg", "")), System.Drawing.Imaging.ImageFormat.Jpeg);                    
                }
                else
                {                    
                    oThumbNail.Save(HttpContext.Current.Server.MapPath(sPath+ sFileName), System.Drawing.Imaging.ImageFormat.Png);                    
                }
                
                oImg.Dispose();
                oThumbNail.Dispose();
                oGraphic.Dispose();
                

                System.IO.File.Delete(Server.MapPath(image));

                if (sExt != ".png" & sExt != ".PNG")
                {
                    File.Move(HttpContext.Current.Server.MapPath(sPath + sFileName), Path.ChangeExtension(HttpContext.Current.Server.MapPath(sPath + sFileName), "jpeg"));
                    return sFileName + ".jpeg";
                }
                else
                {
                    File.Move(HttpContext.Current.Server.MapPath(sPath + sFileName), Path.ChangeExtension(HttpContext.Current.Server.MapPath(sPath + sFileName), "png"));
                    return sFileName + ".png";
                }

                //return sFileName;
              
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                return "";
            }
        }
        protected void AjaxFileUpload1_UploadComplete(object sender, AjaxControlToolkit.AjaxFileUploadEventArgs e)
        {
            try
            {
                if (Session["id_CheckList"] == "0")
                {                                   
                    return;
                }
                else
                {
                    oConSQL = conn.SQLOpenConnection();

                    //Session["iFile"] contiene el numero total de archivos guardados previamente en DB
                    Session["iFile"] = Convert.ToInt32(Session["iFile"]) + 1;

                    //SE GUARDA EL ARCHIVO EN EL SERVIDOR                    
                    string sBack = @"\";
                    string sPicPathToSaveOnServer = "PicsStudioCheckList" + sBack + Session["id_system"] + sBack + Session["report"]  + "_" + Session["iFile"] + "_" + e.FileName.ToString();                    
                    AjaxFileUpload1.SaveAs(Server.MapPath(sPicPathToSaveOnServer));
                    //****************************************************************

                    //SE REDUCE EL TAMANO DEL ARCHIVO
                    string sTempFile = e.FileName.ToString().Substring(0, e.FileName.ToString().IndexOf(".")) ;
                    string sFileReduced = Session["report"] + "_" + Session["iFile"] + "_" + sTempFile;
                    string sPathToReduced = "~/PicsStudioCheckList/" + Session["id_system"] + "/";

                    string sFileSmall = ResizeImage(sPicPathToSaveOnServer, 400, 300, sPathToReduced, sFileReduced, e.ContentType);
                   //*************************************************************************
                    
                    string sPicPathToDB = "~/PicsStudioCheckList/" + Session["id_system"] + "/" + sFileSmall;
                   
                    string sSQL = "Spd_BS_SaveStudioCheckListPic " + Session["id_CheckList"] + "," + Session["iFile"] + ",'" + sPicPathToDB + "'";
                    conn.SQLExecCommand(oConSQL, sSQL);                   
                    
                    conn.SQLCloseConnection(oConSQL);
                    if (Session["iTotalFiles"] == null)
                    {
                        Session["iTotalFiles"] = 1;
                    }
                    else
                    {
                        Session["iTotalFiles"] = Convert.ToInt32(Session["iTotalFiles"]) + 1;
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void ddlReports_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlReports.SelectedItem.Value == "0")
                {
                    Session["iFile"] = 0;
                    return;
                }
                else
                {
                    Session["id_CheckList"] = ddlReports.SelectedItem.Value;
                    Session["report"] = ddlReports.SelectedItem.Text;

             
                    oConSQL = conn.SQLOpenConnection();
                    sSQL = "Spd_BS_GetMaxFileCheckListPic " + Session["id_CheckList"];
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    dr.Read();
                    Session["iFile"] = dr.GetInt32(0);
                    dr.Close();
                    conn.SQLCloseConnection(oConSQL);
                }
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }

        }

        protected void btnDetail_Click(object sender, ImageClickEventArgs e)
        {
            try
            {
                GridViewRow Row = ((ImageButton)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                HiddenField hdnID = GridViewCheckList.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnID") as HiddenField;
                Session["id_CheckList"] = hdnID.Value;
                Int32 nNumber = Convert.ToInt32(GridViewCheckList.Rows[Convert.ToInt32(hdnRow.Value)].Cells[2].Text);
                if (nNumber > 0)
                {
                    Label lblStudio = GridViewCheckList.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblStudio") as Label;
                    lblTitle.Text = lblStudio.Text + " - " + GridViewCheckList.Rows[Convert.ToInt32(hdnRow.Value)].Cells[1].Text + " - " + GridViewCheckList.Rows[Convert.ToInt32(hdnRow.Value)].Cells[2].Text + " pics.";
                    divEditPics.Visible = true;
                    SqlDataSourceFiles.DataBind();
                    GridViewPics.DataBind();

                    Divs6by6();
                }
                else
                {
                    InitDivs();
                    lblMsgModal.Text = "There is no pictures to show.";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            lblContinueMsg.Text = "You are going to delete a picture, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }

        protected void cmdImgRV_ServerClick(object sender, EventArgs e)
        {
            GridViewRow Row = ((HtmlControl)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);

            Image imgPic = (GridViewPics.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("imgPic") as Image);
            Image1.ImageUrl = imgPic.ImageUrl;

            //dispara el mdal para mostrar cada pintura mas grande
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_pic').modal('show');", true);
        }

        protected void cmdConfirmContinue_Click(object sender, EventArgs e)
        {
            try
            {
                HiddenField hdnID = GridViewPics.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnID") as HiddenField;
                Label lblNumber = GridViewPics.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblNumber") as Label;
                Image imgPic = GridViewPics.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("imgPic") as Image;
                Int32 numberToDelete = Convert.ToInt32(lblNumber.Text);
                string sUrl = imgPic.ImageUrl;

                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_DeleteFileNameCheckList " + hdnID.Value ;
                conn.SQLExecCommand(oConSQL, sSQL);

                File.Delete(Server.MapPath(sUrl));

                
                for (Int32 i= Convert.ToInt32(hdnRow.Value) + 1; i<GridViewPics.Rows.Count ; i++)
                {
                    HiddenField hdnIDNext = GridViewPics.Rows[i].FindControl("hdnID") as HiddenField;
                    Label lblNumberNext = GridViewPics.Rows[i].FindControl("lblNumber") as Label;
                    Image imgPicNext = GridViewPics.Rows[i].FindControl("imgPic") as Image;

                    Int32 iNewNumber = Convert.ToInt32(lblNumberNext.Text) - 1;
                    string sNewNameFile = imgPicNext.ImageUrl.Replace("_"+ lblNumberNext.Text+"_", "_"+Convert.ToString(iNewNumber)+"_");
                    
                    File.Move(Server.MapPath(imgPicNext.ImageUrl), Server.MapPath(imgPicNext.ImageUrl.Replace("_" + lblNumberNext.Text + "_", "_" + Convert.ToString(iNewNumber) + "_")));
                    sSQL = "Spd_BS_UpdateFileNameCheckList " + hdnIDNext.Value + "," + iNewNumber + ",'" + sNewNameFile + "'";
                    conn.SQLExecCommand(oConSQL, sSQL);
                }
                conn.SQLCloseConnection(oConSQL);
                ReloadGrids();

                if (GridViewPics.Rows.Count > 0)
                {
                    Divs6by6();
                }
                else
                {
                    InitDivs();
                }
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
    }
}