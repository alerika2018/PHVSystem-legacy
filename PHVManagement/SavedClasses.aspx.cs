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
    public partial class SavedClasses : System.Web.UI.Page
    {
        SqlConnection oConSQL;
        Conn conn = new Conn();
        Functions func = new Functions();
        string sSQL;
        SqlDataReader dr;
        protected void Page_Load(object sender, EventArgs e)
        {
            lblTitle.Text = Convert.ToString(Session["ArtistClassesNotReviewed"]);
            if (Convert.ToString(Session["browser"]) != "InternetExplorer")// & Convert.ToString(Session["browser"]) != "Firefox")
            {
                divDateButton.Visible = false;

                divDateButton.Attributes.Remove("class");
                divDateButton.Attributes.Add("class", "");
                divDateText.Attributes.Remove("Class");
                divDateText.Attributes.Add("class", "col-lg-6");
                CalendarExtender1.TargetControlID = "hdnDateExtender";
            }
        }

        protected void cmdImgRV_ServerClick(object sender, EventArgs e)
        {
            GridViewRow Row = ((HtmlControl)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            Image imgPic = (GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("imgPic") as Image);
            Image1.ImageUrl = imgPic.ImageUrl;
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Painting').modal('show');", true);
        }

        protected void btnEdit1_Click(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                HiddenField hdnid_paintingbyartist = GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnid_paintingbyartist") as HiddenField;
                Label lblPainting = GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblPainting") as Label;


                //hdnid_paintingbyartist_Edit.Value = hdnid_paintingbyartist.Value;
                //lblPaintingEdit.Text = lblPainting.Text;
                //lblStudio.Text = GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].Cells[2].Text;
                //lblType.Text = GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].Cells[5].Text;
                //lblPrepaint.Text = GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].Cells[8].Text;
                //if (GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].Cells[7].Text == "Yes")
                //{
                //    chkPreSketch.Checked = true;
                //}
                //else
                //{
                //    chkPreSketch.Checked = false;
                //}
                //txtGuests.Text = GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].Cells[6].Text;
                //txtdate.Text = GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].Cells[3].Text;
                //ddlHour.SelectedIndex = ddlHour.Items.IndexOf(ddlHour.Items.FindByValue(GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].Cells[4].Text));

                //oConSQL = conn.SQLOpenConnection();
                //sSQL = "Spd_BS_GetSomeInfoFromTbl_HistoryPaintings_FillByArtist " + hdnid_paintingbyartist_Edit.Value;
                //dr = conn.SQLOpenRd(oConSQL, sSQL);
                //dr.Read();
                //ddlAssistant1.SelectedIndex = ddlAssistant1.Items.IndexOf(ddlAssistant1.Items.FindByValue(Convert.ToString(dr["id_artistAsistant"])));
                //ddlAssistant2.SelectedIndex = ddlAssistant2.Items.IndexOf(ddlAssistant2.Items.FindByValue(Convert.ToString(dr["id_artistAsistant2"])));
                //ddlAssistant3.SelectedIndex = ddlAssistant3.Items.IndexOf(ddlAssistant3.Items.FindByValue(Convert.ToString(dr["id_artistAsistant3"])));
                //ddlAssistant4.SelectedIndex = ddlAssistant4.Items.IndexOf(ddlAssistant4.Items.FindByValue(Convert.ToString(dr["id_artistAsistant4"])));
                //if (Convert.ToInt32(dr["boffsite"]) == 1)
                //{
                    
                //    ddlArrivalTime.SelectedIndex = ddlArrivalTime.Items.IndexOf(ddlArrivalTime.Items.FindByValue(Convert.ToString(dr["darrivaltime"])));
                //    ddlReturningTime.SelectedIndex = ddlReturningTime.Items.IndexOf(ddlReturningTime.Items.FindByValue(Convert.ToString(dr["dreturntime"])));
                //}
                //else
                //{
                //    ddlArrivalTime.SelectedIndex = ddlArrivalTime.Items.IndexOf(ddlArrivalTime.Items.FindByValue("0"));
                //    ddlReturningTime.SelectedIndex = ddlReturningTime.Items.IndexOf(ddlReturningTime.Items.FindByValue("0"));
                    
                //}
                //dr.Close();
                //conn.SQLCloseConnection(oConSQL);

                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Edit').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            
            lblContinueMsg.Text = "You are going to delete permanently one of your classes, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }

        protected void cmdConfirmContinue_Click(object sender, EventArgs e)
        {
            try
            {
                oConSQL = conn.SQLOpenConnection();
                HiddenField hdnid_paintingbyartist = GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnid_paintingbyartist") as HiddenField;
                sSQL = "Spd_BS_DeleteArtistHistoryPaintingFillByArtistNew " + hdnid_paintingbyartist.Value;
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                string sMsg = dr.GetString(0);
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
                SqlDataSourceSavedClasses.DataBind();
                GridViewSavedClasses.DataBind();
                lblMsgModal.Text = sMsg;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                HiddenField hdnid_paintingbyartist = GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnid_paintingbyartist") as HiddenField;
                Label lblPainting = GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblPainting") as Label;

                hdnid_paintingbyartist_Edit.Value = hdnid_paintingbyartist.Value;
                lblArtist.Text = lblTitle.Text;

                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_Get_id_artist_by_name '" + lblArtist.Text + "'," + Session["id_system"];
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                hdn_id_artist.Value = Convert.ToString(dr.GetInt32(0));
                dr.Close();
                conn.SQLCloseConnection(oConSQL);

                lblPaintingEdit.Text = lblPainting.Text;
                lblStudio.Text = GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].Cells[2].Text;
                lblType.Text = GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].Cells[5].Text;
                lblPrepaint.Text = GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].Cells[8].Text;
                if (GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].Cells[7].Text == "Yes")
                {
                    chkPreSketch.Checked = true;
                }
                else
                {
                    chkPreSketch.Checked = false;
                }
                txtGuests.Text = GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].Cells[6].Text;
                txtdate.Text = GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].Cells[3].Text;
                ddlHour.SelectedIndex = ddlHour.Items.IndexOf(ddlHour.Items.FindByValue(GridViewSavedClasses.Rows[Convert.ToInt32(hdnRow.Value)].Cells[4].Text));

                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_GetSomeInfoFromTbl_HistoryPaintings_FillByArtist " + hdnid_paintingbyartist_Edit.Value;
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                ddlAssistant1.SelectedIndex = ddlAssistant1.Items.IndexOf(ddlAssistant1.Items.FindByValue(Convert.ToString(dr["id_artistAsistant"])));
                ddlAssistant2.SelectedIndex = ddlAssistant2.Items.IndexOf(ddlAssistant2.Items.FindByValue(Convert.ToString(dr["id_artistAsistant2"])));
                ddlAssistant3.SelectedIndex = ddlAssistant3.Items.IndexOf(ddlAssistant3.Items.FindByValue(Convert.ToString(dr["id_artistAsistant3"])));
                ddlAssistant4.SelectedIndex = ddlAssistant4.Items.IndexOf(ddlAssistant4.Items.FindByValue(Convert.ToString(dr["id_artistAsistant4"])));
                if (Convert.ToInt32(dr["boffsite"]) == 1)
                {

                    ddlArrivalTime.SelectedIndex = ddlArrivalTime.Items.IndexOf(ddlArrivalTime.Items.FindByValue(Convert.ToString(dr["darrivaltime"])));
                    ddlReturningTime.SelectedIndex = ddlReturningTime.Items.IndexOf(ddlReturningTime.Items.FindByValue(Convert.ToString(dr["dreturntime"])));
                }
                else
                {
                    ddlArrivalTime.SelectedIndex = ddlArrivalTime.Items.IndexOf(ddlArrivalTime.Items.FindByValue("0"));
                    ddlReturningTime.SelectedIndex = ddlReturningTime.Items.IndexOf(ddlReturningTime.Items.FindByValue("0"));

                }
                dr.Close();
                conn.SQLCloseConnection(oConSQL);

                SqlDataSourceSurfaces.DataBind();
                GridViewSurfaces.DataBind();

                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Edit').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void cmdUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                string sMsg = Validations();
                Int16 iPreSketch = 0;                
                Int16 iOffSite = 0;
                string sArrivalTime = "";
                string sReturningTime = "";
                if (sMsg != "")
                {
                    lblMsgClient.Text = sMsg;
                    //ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }
                string sEventDate = txtdate.Text + " " + ddlHour.SelectedItem.Value;
                if (chkPreSketch.Checked == true)
                {
                    iPreSketch = 1;
                }
                if (ddlArrivalTime.SelectedItem.Value != "0" && ddlReturningTime.SelectedItem.Value!= "0")
                {
                    iOffSite = 1;
                    sArrivalTime = txtdate.Text + " " + ddlArrivalTime.SelectedItem.Value;
                    sReturningTime = txtdate.Text + " " + ddlReturningTime.SelectedItem.Value;
                }

                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_UpdateClass " + hdnid_paintingbyartist_Edit.Value + ",'" + sEventDate + "'," + iPreSketch + "," + Convert.ToInt32(txtGuests.Text) + "," ;
                sSQL += ddlAssistant1.SelectedItem.Value + "," + ddlAssistant2.SelectedItem.Value + "," + ddlAssistant3.SelectedItem.Value + "," + ddlAssistant4.SelectedItem.Value + "," + iOffSite;
                sSQL += ",'" + sArrivalTime + "','" + sReturningTime + "'";
                conn.SQLExecCommand(oConSQL, sSQL);

                //se actualizan las surfaces utilizadas
                foreach (GridViewRow row in GridViewSurfaces.Rows)
                {
                    HiddenField hdnid_surface = row.FindControl("hdnid_surface") as HiddenField; //id_surface
                                                                                  
                    TextBox txtNumber = row.FindControl("txtNumber") as TextBox; //id_surface                                    
                    sSQL = "Spd_BS_SaveSurfacesByClass " + hdnid_paintingbyartist_Edit.Value + "," + hdnid_surface.Value + "," + txtNumber.Text;
                    conn.SQLExecCommand(oConSQL, sSQL);
                    
                }

                conn.SQLCloseConnection(oConSQL);
                
                GridViewSavedClasses.DataBind();                
                SqlDataSourceSavedClasses.DataBind();

                lblMsgModal.Text = "Updated";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                ScriptManager.RegisterStartupScript(this.Page, this.Page.GetType(), "Pop", "$('#modal_Edit').modal('hide');", true);

                Response.Redirect("SavedClasses");

            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected string Validations()
        {
            string sReturn="";
            try
            {
                if (Convert.ToInt32(txtGuests.Text) == 0)
                {
                    sReturn= "Select the number of guests";
                }
                if (Convert.ToInt32(ddlAssistant1.SelectedItem.Value) != 0 || Convert.ToInt32(ddlAssistant2.SelectedItem.Value) != 0 || Convert.ToInt32(ddlAssistant3.SelectedItem.Value) != 0 || Convert.ToInt32(ddlAssistant4.SelectedItem.Value) != 0)
                {
                    if (Convert.ToInt32(ddlAssistant1.SelectedItem.Value) != 0)
                    {
                        if (Convert.ToInt32(hdn_id_artist.Value) == Convert.ToInt32(ddlAssistant1.SelectedItem.Value))
                        {
                            sReturn = "The Artist and the Assistant can not be the same";
                        }
                        if (Convert.ToInt32(ddlAssistant1.SelectedItem.Value) == Convert.ToInt32(ddlAssistant2.SelectedItem.Value) || Convert.ToInt32(ddlAssistant1.SelectedItem.Value) == Convert.ToInt32(ddlAssistant3.SelectedItem.Value) || Convert.ToInt32(ddlAssistant1.SelectedItem.Value) == Convert.ToInt32(ddlAssistant4.SelectedItem.Value))
                        {
                            sReturn = "The Assistant can not be duplicated";
                        }
                    }

                    if (Convert.ToInt32(ddlAssistant2.SelectedItem.Value) != 0)
                    {
                        if (Convert.ToInt32(hdn_id_artist.Value) == Convert.ToInt32(ddlAssistant2.SelectedItem.Value))
                        {
                            sReturn = "The Artist and the Assistant can not be the same";
                        }
                        if (Convert.ToInt32(ddlAssistant2.SelectedItem.Value) == Convert.ToInt32(ddlAssistant1.SelectedItem.Value) || Convert.ToInt32(ddlAssistant2.SelectedItem.Value) == Convert.ToInt32(ddlAssistant3.SelectedItem.Value) || Convert.ToInt32(ddlAssistant2.SelectedItem.Value) == Convert.ToInt32(ddlAssistant4.SelectedItem.Value))
                        {
                            sReturn = "The Assistant can not be duplicated";
                        }
                    }

                    if (Convert.ToInt32(ddlAssistant3.SelectedItem.Value) != 0)
                    {
                        if (Convert.ToInt32(hdn_id_artist.Value) == Convert.ToInt32(ddlAssistant3.SelectedItem.Value))
                        {
                            sReturn = "The Artist and the Assistant can not be the same";
                        }
                        if (Convert.ToInt32(ddlAssistant3.SelectedItem.Value) == Convert.ToInt32(ddlAssistant1.SelectedItem.Value) || Convert.ToInt32(ddlAssistant3.SelectedItem.Value) == Convert.ToInt32(ddlAssistant2.SelectedItem.Value) || Convert.ToInt32(ddlAssistant3.SelectedItem.Value) == Convert.ToInt32(ddlAssistant4.SelectedItem.Value))
                        {
                            sReturn = "The Assistant can not be duplicated";
                        }
                    }

                    if (Convert.ToInt32(ddlAssistant4.SelectedItem.Value) != 0)
                    {
                        if (Convert.ToInt32(hdn_id_artist.Value) == Convert.ToInt32(ddlAssistant4.SelectedItem.Value))
                        {
                            sReturn = "The Artist and the Assistant can not be the same";
                        }
                        if (Convert.ToInt32(ddlAssistant4.SelectedItem.Value) == Convert.ToInt32(ddlAssistant1.SelectedItem.Value) || Convert.ToInt32(ddlAssistant4.SelectedItem.Value) == Convert.ToInt32(ddlAssistant2.SelectedItem.Value) || Convert.ToInt32(ddlAssistant4.SelectedItem.Value) == Convert.ToInt32(ddlAssistant3.SelectedItem.Value))
                        {
                            sReturn = "The Assistant can not be duplicated";
                        }
                    }
                }
                DateTime s;
                if (DateTime.TryParse(txtdate.Text, out s) == false)
                {
                    sReturn = "Select a valid party date";
                }
                if (Convert.ToString(ddlHour.SelectedItem.Value) == "")
                {
                    sReturn = "Select party time";
                }
                if (ddlArrivalTime.SelectedItem.Value!="0" || ddlReturningTime.SelectedItem.Value != "0")
                {
                    if (ddlArrivalTime.SelectedItem.Value == "0" && ddlReturningTime.SelectedItem.Value == "0")
                    {
                        sReturn = "If it was an offsite party, please select both, arrival and returning time";
                    }
                    string sArrivalTime, sReturnTime;
                    sArrivalTime = txtdate.Text + " " + ddlArrivalTime.SelectedItem.Value;
                    sReturnTime = txtdate.Text + " " + ddlReturningTime.SelectedItem.Value;

                    if (Convert.ToDateTime(ddlArrivalTime.SelectedItem.Value) > Convert.ToDateTime(ddlReturningTime.SelectedItem.Value))
                    {
                        sReturn = "Select the arrival and returning time correctly.";
                    }
                    if (Convert.ToDateTime(Convert.ToString(txtdate.Text) + " " + Convert.ToString(ddlArrivalTime.SelectedItem.Value)) > Convert.ToDateTime(Convert.ToString(txtdate.Text) + " " + Convert.ToString(ddlHour.SelectedItem.Value)))
                    {
                        sReturn = "Arrival time can not be after class time";
                    }
                    if (Convert.ToDateTime(Convert.ToString(txtdate.Text) + " " + Convert.ToString(ddlReturningTime.SelectedItem.Value)) < Convert.ToDateTime(Convert.ToString(txtdate.Text) + " " + Convert.ToString(ddlHour.SelectedItem.Value)))
                    {
                        sReturn = "Returning to studio  can not be before class time";
                    }
                }
                Int32 iTotal = 0;
                foreach (GridViewRow row in GridViewSurfaces.Rows)
                {
                    TextBox txtNumber = row.FindControl("txtNumber") as TextBox;
                    iTotal += Convert.ToInt32(txtNumber.Text);                    
                }
                if (iTotal != Convert.ToInt32(txtGuests.Text))
                {
                    sReturn = "Sum of Surfaces used is different from total of guests";
                }
                return sReturn;
            }
            catch (Exception ex)
            {
                return ex.Message;
            }
        }

        protected void cmdCerrar_Click(object sender, EventArgs e)
        {
            ScriptManager.RegisterStartupScript(this.Page, this.Page.GetType(), "Pop", "$('#modal_Edit').modal('hide');", true);            
        }
    }
}