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
    public partial class Paintings : System.Web.UI.Page
    {
        SqlDataReader dr;
        Conn conn = new Conn();
        SqlConnection oConSQL;
        string sSQL;
        Functions func = new Functions();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack == false)
            {
                try
                {
                    Session["search"] = ".";
                    SqlDataSourcePaintings.DataBind();
                    ddlTypeClass.DataBind();
                    ddlTypeClass.SelectedIndex = ddlTypeClass.Items.IndexOf(ddlTypeClass.Items.FindByValue(Convert.ToString(0)));
                    CountRows();

                    

                    liPaintings.Items.Clear();
                    liPaintings.Items.Insert(0, new ListItem("Select", "0"));
                    SqlDataSourcePaintingCatalog.DataBind();                    
                    liPaintings.DataBind();
                    liPaintings.SelectedIndex = liPaintings.Items.IndexOf(liPaintings.Items.FindByValue(Convert.ToString(0)));
                }
                catch (Exception ex)
                {
                    lblMsgModal.Text = ex.Message;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }
            }
        }

        protected void cmdSerch_Click(object sender, EventArgs e)
        {
            if (txtPaintingSearch.Text == "")
            {
                Session["search"] = ".";
            }
            else
            {
                Session["search"] = txtPaintingSearch.Text.Trim().Replace("'", "");
            }
            CountRows();
        }
        protected void CountRows()
        {
            try
            {
                GridViewPaintings.AllowPaging = false;
                SqlDataSourcePaintings.DataBind();
                GridViewPaintings.DataBind();

                if (GridViewPaintings.Rows.Count == 0)
                {
                    lblRows.Text = "";
                    br_SpaceAfterGrid.Visible = false;
                    line1.Visible = true;
                    line2.Visible = true;
                    lblNoRows.Visible = true;
                }
                else
                {
                    br_SpaceAfterGrid.Visible = true;
                    lblRows.Text = "Rows found: " + GridViewPaintings.Rows.Count.ToString();
                    line1.Visible = false;
                    line2.Visible = false;
                    lblNoRows.Visible = false;
                }
                GridViewPaintings.AllowPaging = true;
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }

        }

        //protected void imgChange_Click(object sender, ImageClickEventArgs e)
        //{
        //    GridViewRow Row = ((ImageButton)sender).Parent.Parent as GridViewRow;
        //    hdnRow.Value = Convert.ToString(Row.RowIndex);
        //    DropDownList ddlTypeChange = (GridViewPaintings.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("ddlTypeChange") as DropDownList);
        //    if (Convert.ToInt32(ddlTypeChange.SelectedItem.Value)==0)
        //    {
        //        lblMsgModal.Text = "Select the time";
        //        ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
        //    }
        //    else
        //    {
        //        string sTime = GridViewPaintings.Rows[Convert.ToInt32(hdnRow.Value)].Cells[2].ToString();
        //        if (sTime == ddlTypeChange.SelectedItem.Text)
        //        {
        //            lblMsgModal.Text = "Select a different time for the painting";
        //            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
        //            return;
        //        }
        //        else
        //        {
        //            lblChangeMsg.Text = "You are going to change the time for the painting to " + Convert.ToString(ddlTypeChange.SelectedItem.Text) + ", do you want to continue";
        //            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_change').modal('show');", true);
        //        }
        //    }
        //}

        //protected void imgCat_Click(object sender, ImageClickEventArgs e)
        //{
        //    try
        //    {
        //        GridViewRow Row = ((ImageButton)sender).Parent.Parent as GridViewRow;
        //        hdnRow.Value = Convert.ToString(Row.RowIndex);

        //        ListBox ddlSurfaces = GridViewPaintings.Rows[Convert.ToInt32(hdnRow)].FindControl("ddlSurfaces") as ListBox;
        //        Boolean bSurface = false;
        //        foreach (ListItem li in ddlSurfaces.Items)
        //        {
        //            if (li.Selected)
        //            {
        //                bSurface = true;
        //            }
        //        }

        //        if (bSurface == false)
        //        {
        //            lblMsgModal.Text = "Select at least 1 painting surface";
        //            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
        //            return;
        //        }

        //        HiddenField hdnID = GridViewPaintings.Rows[Convert.ToInt32(hdnRow)].FindControl("hdnID") as HiddenField;
        //        oConSQL = conn.SQLOpenConnection();
        //        //******************************************
        //        //SE ELIMINAN TODAS LAS SURFACES ASOCIADAS A LA PINTURA
        //        sSQL = "Spd_DeleteSurfacesFromPainting " + hdnID.Value;
        //        conn.SQLExecCommand(oConSQL, sSQL);
        //        //******************************************
        //        foreach (ListItem li in ddlSurfaces.Items)
        //        {
        //            sSQL = "dbo_Spd_InsertSurfaceByPainting " + hdnID.Value + "," + li.Value;
        //            conn.SQLExecCommand(oConSQL, sSQL);
        //        }

        //        lblMsgModal.Text = "Information saved";
        //        ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
        //    }
        //    catch (Exception ex)
        //    {
        //        lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
        //        ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
        //    }
        //}

        //protected void cmdConfirmChange_Click(object sender,EventArgs e)
        //{
        //    try
        //    {
        //        DropDownList ddlTypeChange = (GridViewPaintings.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("ddlTypeChange") as DropDownList);                

        //        oConSQL = conn.SQLOpenConnection();   

        //        if (lblChangeMsg.Text.Contains("time for the painting") == true)
        //        {
        //                sSQL = "Spd_ChangeTypeClassForPainting " + GridViewPaintings.Rows[Convert.ToInt32(hdnRow.Value)].Cells[0].ToString() ;
        //                sSQL += " , " + ddlTypeChange.SelectedItem.Value + ",'" + Session["user"] + "'";

        //                string sPath ="", sNewPath="";
        //                dr = conn.SQLOpenRd(oConSQL, sSQL);
        //                while (dr.Read())
        //                {
        //                    sPath = dr.GetString(0);
        //                    sNewPath = dr.GetString(1);
        //                }
        //                dr.Close();

        //                string sNew = @"\";

        //                sPath = sPath.Substring(2,sPath.Length-2);
        //                sPath.Replace("/", sNew);

        //                sNewPath = sNewPath.Substring(2, sNewPath.Length - 2);
        //                sNewPath.Replace( "/", sNew);

        //                string s1 = System.AppDomain.CurrentDomain.BaseDirectory;

        //                System.IO.File.Copy(s1 + sPath, s1 + sNewPath,true);
        //                System.IO.File.Delete(s1 + sPath);
        //        }
        //        conn.SQLCloseConnection(oConSQL);

        //        lblMsgModal.Text = "Information saved";
        //        ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
        //    }
        //    catch (Exception ex)
        //    {
        //        lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
        //        ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
        //    }
        //}

        protected void cmdImg_Click(object sender, ImageClickEventArgs e)
        {
            GridViewRow Row = ((ImageButton)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);

            ImageButton cmdImg = (GridViewPaintings.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("cmdImg") as ImageButton);
            string sURL = cmdImg.ImageUrl;

            Image1.ImageUrl = sURL;
            //dispara el mdal para mostrar cada pintura mas grande
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_painting').modal('show');", true);
        }

        protected void btnupload_Click(object sender, EventArgs e)
        {
            try
            {
                if (Session["iTotalFiles"] != null)
                {
                    lblMsgModal.Text = Convert.ToString(Session["iTotalFiles"]) + " file(s) uploaded";
                    Session["iTotalFiles"] = null;
                    if (txtPaintingSearch.Text == "")
                    {
                        Session["search"] = ".";
                    }
                    else
                    {
                        Session["search"] = txtPaintingSearch.Text.Trim().Replace("'", "");
                    }
                    CountRows();
                    SqlDataSourcePaintingsNoSurface.DataBind();
                    GridViewPaintingsNoSurfaces.DataBind();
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

        protected void AjaxFileUpload1_UploadComplete(object sender, AjaxControlToolkit.AjaxFileUploadEventArgs e)
        {

            if (Session["id_type_upload"] == null)
            {
                Session["id_type_upload"] = 1;
                Session["id_category"] = 1;
            }
            try
            {
                oConSQL = conn.SQLOpenConnection();

                string sFileNoExt = "", sFileWithExt = "";

                string sPhotoPath = "";
                Int16 id_type_upload = Convert.ToInt16(Session["id_type_upload"]);
                switch (id_type_upload)
                {
                    case 1:
                        sPhotoPath = "~/Paintings_WaterMarks/1.5 hours/" + e.FileName.ToString().ToLower();
                        break;
                    case 2:
                        sPhotoPath = "~/Paintings_WaterMarks/2 hours/" + e.FileName.ToString().ToLower();
                        break;
                    case 3:
                        sPhotoPath = "~/Paintings_WaterMarks/3 hours/" + e.FileName.ToString().ToLower();
                        break;
                }

                sFileWithExt = e.FileName.ToString().ToLower();
                sFileNoExt = sFileWithExt.Substring(0, sFileWithExt.Length - 4);

                string sSQL = "";
                string sMsg = "";
                sSQL = "Spd_AddPaintingInventory '" + sFileNoExt + "','" + sFileWithExt + "',0," + Session["id_type_upload"] + ",'" + sPhotoPath + "','";
                sSQL += Session["user"] + "','" + sFileNoExt.Replace("-", " ").ToLower() + "'," + Session["id_category"];
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                sMsg = dr.GetString(0);
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
                string sBack = @"\";

                if (sMsg == "Added")
                {
                    switch (id_type_upload)
                    {

                        case 1:
                            AjaxFileUpload1.SaveAs(Server.MapPath("Paintings_WaterMarks" + sBack + "1.5 hours" + sBack + e.FileName.ToString()));
                            break;
                        case 2:
                            AjaxFileUpload1.SaveAs(Server.MapPath("Paintings_WaterMarks" + sBack + "2 hours" + sBack + e.FileName.ToString()));
                            break;
                        case 3:
                            AjaxFileUpload1.SaveAs(Server.MapPath("Paintings_WaterMarks" + sBack + "3 hours" + sBack + e.FileName.ToString()));
                            break;
                    }
                    Session["iTotalFiles"] = Convert.ToInt32(Session["iTotalFiles"]) + 1;
                }

            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void ddlTypeAdd_SelectedIndexChanged(object sender, EventArgs e)
        {
            Session["id_type_upload"] = ddlTypeAdd.SelectedItem.Value;
            Session["id_category"] = ddlTypeAdd.SelectedItem.Value;
            //Session["id_category"] = txtIdCategory.Text;
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                HiddenField hdnID = GridViewPaintings.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnID") as HiddenField;
                Label lblPainting = GridViewPaintings.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblPainting") as Label;
                string sType = GridViewPaintings.Rows[Convert.ToInt32(hdnRow.Value)].Cells[1].Text;
                ImageButton cmdImg = GridViewPaintings.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("cmdImg") as ImageButton;
                string sSurfacesList = GridViewPaintings.Rows[Convert.ToInt32(hdnRow.Value)].Cells[3].Text;
                sSurfacesList = sSurfacesList.Replace("&quot;", "\"");
                //sSurfacesList = sSurfacesList.Replace("\", "");
                string[] sSurfaces = sSurfacesList.Split(',');

                hdnEditID.Value = hdnID.Value;
                hdnOldPaintingName.Value = lblPainting.Text;
                lblEditPainting.Text = lblPainting.Text;
                ddlEditTypeChange.SelectedIndex = ddlEditTypeChange.Items.IndexOf(ddlEditTypeChange.Items.FindByText(sType));
                hdn_typeclass_change.Value = sType;
                imgEdit.ImageUrl = cmdImg.ImageUrl;

                SqlDataSourceSurfaces.DataBind();
                ddlEditSurfaces.DataBind();

                for (Int32 i = 0; i < sSurfaces.Length; i++)
                {
                    ddlEditSurfaces.Items.FindByText(sSurfaces[i].Trim()).Selected = true;

                }


                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Edit').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void btnSaveEditPainting_Click(object sender, EventArgs e)
        {
            try
            {
                Boolean bSurface = false;
                Int32 newId_Painting = 0;

                if (hdnOldPaintingName.Value != lblEditPainting.Text)
                {
                    //se cambia el nombre
                    oConSQL = conn.SQLOpenConnection();
                    sSQL = "Spd_BS_PaintingChangeName " + hdnEditID.Value + ",'" + hdnOldPaintingName.Value + "','";
                    sSQL += lblEditPainting.Text + "'," + Session["id_user"];
                    conn.SQLExecCommand(oConSQL, sSQL);
                    conn.SQLCloseConnection(oConSQL);
                }

                foreach (ListItem li in ddlEditSurfaces.Items)
                {
                    if (li.Selected)
                    {
                        bSurface = true;
                    }
                }

                if (bSurface == false)
                {
                    lblMsgEdit.Text = "Select at least 1 painting surface";
                    return;
                }

                oConSQL = conn.SQLOpenConnection();
                if (hdn_typeclass_change.Value != ddlEditTypeChange.SelectedItem.Text)
                {
                    sSQL = "Spd_ChangeTypeClassForPainting " + hdnEditID.Value + "," + ddlEditTypeChange.SelectedItem.Value + ",'" + Session["user"] + "'";

                    string sPath = "", sNewPath = "";
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    while (dr.Read())
                    {
                        sPath = dr.GetString(0);
                        sNewPath = dr.GetString(1);
                        newId_Painting = dr.GetInt32(2);
                    }
                    dr.Close();

                    string sNew = @"\";

                    sPath = sPath.Substring(2, sPath.Length - 2);
                    sPath.Replace("/", sNew);

                    sNewPath = sNewPath.Substring(2, sNewPath.Length - 2);
                    sNewPath.Replace("/", sNew);

                    string s1 = System.AppDomain.CurrentDomain.BaseDirectory;

                    System.IO.File.Copy(s1 + sPath, s1 + sNewPath, true);
                    System.IO.File.Delete(s1 + sPath);
                }

                //******************************************
                //SE ELIMINAN TODAS LAS SURFACES ASOCIADAS A LA PINTURA
                sSQL = "Spd_DeleteSurfacesFromPainting " + hdnEditID.Value;
                conn.SQLExecCommand(oConSQL, sSQL);
                //******************************************
                foreach (ListItem li in ddlEditSurfaces.Items)
                {
                    if (li.Selected)
                    {
                        sSQL = "Spd_BS_InsertSurfaceByPainting " + hdnEditID.Value + "," + li.Value;
                        conn.SQLExecCommand(oConSQL, sSQL);

                        if (newId_Painting != 0)
                        {
                            sSQL = "Spd_BS_InsertSurfaceByPainting " + newId_Painting + "," + li.Value;
                            hdnEditID.Value = Convert.ToString(newId_Painting);
                            conn.SQLExecCommand(oConSQL, sSQL);
                        }
                    }
                   
                }

                

                

                conn.SQLCloseConnection(oConSQL);

                CountRows();

                lblMsgModal.Text = "Information saved";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void btnSaveSurfacesForPaintings_Click(object sender, EventArgs e)
        {
            try
            {
                oConSQL = conn.SQLOpenConnection();
                GridViewPaintingsNoSurfaces.AllowPaging = false;
                foreach (GridViewRow row in GridViewPaintingsNoSurfaces.Rows)
                {
                    Boolean bHasSurface = false;
                    HiddenField hdnIDSurface = row.FindControl("hdnID") as HiddenField;
                    ListBox ddlSurfaces = row.FindControl("ddlSurfaces") as ListBox;
                    foreach (ListItem li in ddlSurfaces.Items)
                    {
                        if (li.Selected)
                        {
                            sSQL = "Spd_BS_InsertSurfaceByPainting " + hdnIDSurface.Value + "," + li.Value;
                            conn.SQLExecCommand(oConSQL, sSQL);
                            bHasSurface = true;
                        }
                    }
                    if (bHasSurface == true)
                    {
                        //Actualizar la pintura poniendo 
                        sSQL = "Spd_BS_UpdatePaintingHasSurface " + hdnIDSurface.Value;
                        conn.SQLExecCommand(oConSQL, sSQL);
                    }
                }
                conn.SQLCloseConnection(oConSQL);
                GridViewPaintingsNoSurfaces.AllowPaging = true;
                SqlDataSourcePaintingsNoSurface.DataBind();
                GridViewPaintingsNoSurfaces.DataBind();
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void liPaintings_SelectedIndexChanged(object sender, EventArgs e)
        {
            string li = liPaintings.SelectedItem.Value;
            if (li == "") { li = "0"; }
                Check(Convert.ToInt32(li));
        }

        protected void Check(int liPainting)
        {
            if (liPainting != 0 & Convert.ToString(ddlStudios.SelectedItem.Value) != "0")
            {                
                FillImage(liPainting);
                GetNumber(liPainting);
                //if (Convert.ToInt32(ddlStudios.SelectedItem.Value) != 1)
                //{
                //    rbSurfaces.Items.FindByValue("3").Enabled = false;
                //    rbSurfaces.Items.FindByValue("3").Selected = false;
                //}
                //else
                //{
                //    rbSurfaces.Items.FindByValue("3").Enabled = true;
                //}
                
            }
            else
            {
                lblNumberInFIle.Text = "";
                cmdGenerateNumber.Visible = false;
                img.ImageUrl = "";
            }
        }

        protected void GetNumber(int liPainting)
        {
            try
            {
                if (liPainting > 0 && Convert.ToInt32(ddlStudios.SelectedItem.Value)>0)
                {
                    oConSQL = conn.SQLOpenConnection();
                    img.Visible = true;
                    string sSQL = "";
                    sSQL = "Spd_BS_Get_PaintingNumber_ByStore " + ddlStudios.SelectedItem.Value + "," + Session["id_system"] + "," + liPainting;
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    dr.Read();
                    lblNumberInFIle.Text = Convert.ToString(dr["number"]);
                    if (Convert.ToInt32(dr["NeedNumber"]) == 1)
                    {
                        cmdGenerateNumber.Visible = true;
                    }
                    else
                    {
                        cmdGenerateNumber.Visible = false;
                    }
                    dr.Close();
                    conn.SQLCloseConnection(oConSQL);
                }
                else
                {
                    lblNumberInFIle.Text = "";
                    cmdGenerateNumber.Visible = false;
                }
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
        protected void FillImage(int id_painting)
        {
            try
            {
                if (id_painting > 0)
                {
                    oConSQL = conn.SQLOpenConnection();
                    img.Visible = true;
                    string sSQL = "";
                    sSQL = "Spd_GetPathPhoto " + Convert.ToString(id_painting);
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    dr.Read();
                    img.ImageUrl = Convert.ToString(dr["cphotopath"]);
                    dr.Close();
                    conn.SQLCloseConnection(oConSQL);
                }
                else
                {
                    img.ImageUrl = "";
                }
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void ddlStudios_SelectedIndexChanged(object sender, EventArgs e)
        {
            string li = liPaintings.SelectedItem.Value;
            if (li == "") { li = "0"; }
            Check(Convert.ToInt32(li));
        }

        protected void ddlArtist_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (Convert.ToInt32(ddlArtist.SelectedItem.Value) > 0)
                {
                    oConSQL = conn.SQLOpenConnection();
                    img.Visible = true;
                    string sSQL = "";
                    sSQL = "Spd_BS_GetArtistMail " + Convert.ToString(ddlArtist.SelectedItem.Value);
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    dr.Read();
                    chkArtistSendMail.Text = "Send e-mail notification to: " + Convert.ToString(dr["cmail"]);
                    hdnArtistEmail.Value = Convert.ToString(dr["cmail"]);
                    dr.Close();
                    conn.SQLCloseConnection(oConSQL);
                    chkArtistSendMail.Visible = true;
                }
                else
                {
                    chkArtistSendMail.Text = "";
                    hdnArtistEmail.Value = "";
                    chkArtistSendMail.Visible = false;
                }
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void cmdGenerateNumber_Click(object sender, EventArgs e)
        {
            hdn_option.Value = "generate";
            lblContinueMsg.Text = "You are going to generate a number for the painting " + liPaintings.SelectedItem.Text + " in the studio: " + ddlStudios.SelectedItem.Text + ", do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }

        protected void cmdConfirmContinue_Click(object sender, EventArgs e)
        {
            if (hdn_option.Value == "generate")
            {
                try
                {
                   oConSQL = conn.SQLOpenConnection();
                   img.Visible = true;
                   string sSQL = "";
                   sSQL = "spd_BS_GetNumberForPainting " + Convert.ToString(ddlStudios.SelectedItem.Value) + "," + Session["id_system"] + ",";
                    sSQL += liPaintings.SelectedItem.Value + "," + ddlArtist.SelectedItem.Value;
                   dr = conn.SQLOpenRd(oConSQL, sSQL);
                   dr.Read();
                    int number = Convert.ToInt32(dr["number"]);
                    int id_surface = Convert.ToInt32(dr["id_surface"]);
                   dr.Close();
                   conn.SQLCloseConnection(oConSQL);

                    Finalize(number,id_surface);
                }
                catch (Exception ex)
                {
                    lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }
            }
        }

        protected void Finalize(int number, int id_surface)
        {
            if (number ==0)
            {
                lblMsgModal.Text = "The number could not be generated";
            }
            else
            {
                string sMsg = "The number for this painting is: " + Convert.ToString(number);
                lblNumberInFIle.Text = sMsg;
                lblMsgModal.Text = sMsg;
                cmdGenerateNumber.Visible = false;

                if (Convert.ToInt32(ddlArtist.SelectedItem.Value)>0 & chkArtistSendMail.Checked)
                {
                    string sMsgGenerateNumber = "";
                    if (id_surface == 3) //es 10x30

                        sMsgGenerateNumber = "Selection added. Your painting is not in the file system, please make sure to cut it and labeled correctly and add the number: " +
                                        Convert.ToString(number) + " NOTE: Use the 10x30 file system cabinet. Please make sure to do this in order to keep the system working properly. " +
                                        "Painting name: " + liPaintings.SelectedItem.Text;
                    if (id_surface == 1)//es 16x20
                        sMsgGenerateNumber = "Selection added. Your painting is not in the file system, please make sure to cut it and labeled correctly and add the number: " +
                                        Convert.ToString(number) + " NOTE: please make sure to do this in order to keep the system working properly. Painting name: " +
                                        liPaintings.SelectedItem.Text;
                                                        
                    int bEnvio = SendMail(sMsgGenerateNumber);
                    if (bEnvio == 1)
                        sMsg += "An email notification has been sent to " + ddlArtist.SelectedItem.Text;
                }
            }

            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
        }

        protected int SendMail(string sMsgGenerateNumber)
        {
            string vbCrLf = System.Environment.NewLine;
            string sArtistEmail = func.GetArtistEmailAddress(Convert.ToInt32(ddlArtist.SelectedItem.Value));
            string[] Credentials = func.GetStudioEmailAdress(Convert.ToInt32(ddlStudios.SelectedItem.Value));
            string sStudioEmail = Credentials[0];
            string sStudioEmailPassword = Credentials[1];
           

            string sBody = "<font color=#336699><b>Hi " + Convert.ToString(ddlArtist.SelectedItem.Text) + " </b> </font>";
            sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>" + sMsgGenerateNumber + "</b></b></b></b></b></b></b>";
            sBody = sBody + vbCrLf + vbCrLf + "<br></br><br></br> <br></br> <br></br> <br></br> <br></br>  <b>Store: " + Convert.ToString(ddlStudios.SelectedItem.Text) + "</b>";
            sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>" + "Painting: " + Convert.ToString(liPaintings.SelectedItem.Text) + "</b>";
            sBody = sBody + vbCrLf + vbCrLf + "<br></br><b><br></br><b>With Kindest Regards,</b>";
            sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>Painting With a Twist!</b>";


            string sMsgEmailSent = func.SendEmail(sStudioEmail, sStudioEmailPassword, sArtistEmail, "Cut and label new painting", sBody, "", "alerika@hotmail.com");
            //string sMsgEmailSent = func.SendEmail(sStudioEmail, sStudioEmailPassword, "alerika@hotmail.com", "Cut and label new painting", sBody, "", "alerika@hotmail.com");
            if (sMsgEmailSent == "Success")
                return 1;
            else
                return 0;
        }
    }


}