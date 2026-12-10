using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using PHVSystem.App_Code;
using System.Web.UI.HtmlControls;

namespace PHVManagement
{
    public partial class historypaintingsreview : System.Web.UI.Page
    {
        SqlConnection oConSQL;
        SqlDataReader dr;
        Conn conn = new Conn();
        Variables vars = new Variables();
        Functions func = new Functions();
        string sSQL = "";
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack == false)
            {
                if (Convert.ToString(Session["browser"]) != "InternetExplorer" ) //& Convert.ToString(Session["browser"]) != "Firefox")
                {
                    divDateButton.Attributes.Remove("class");
                    divDateButton.Attributes.Add("class", "");
                    divDate.Attributes.Remove("Class");
                    divDate.Attributes.Add("class", "col-lg-12");
                    divDateButton.Visible = false;
                    CalendarExtender1.TargetControlID = "hdnDateExtender";
                }
            }
        }


        protected void Reload()
        {
            if (chkChecked.Checked == false)
            {
                GVAlreadyReviewed.DataSource = null;
                GVAlreadyReviewed.DataBind();

                SqlDataSourceRv.DataBind();
                GridViewRv.DataSource = SqlDataSourceRv;
                GridViewRv.DataBind();

              

                if (GridViewRv.Rows.Count == 1)
                {
                    lblCount.Text = "1 row found";
                }
                else
                {
                    lblCount.Text = Convert.ToString(GridViewRv.Rows.Count) + " rows found.";
                }
            }
            else
            {
                GridViewRv.DataSource = null;
                GridViewRv.DataBind();

                SqlDataSourceRv.DataBind();
                GVAlreadyReviewed.DataSource = SqlDataSourceRv;

                GVAlreadyReviewed.DataBind();



                if (GVAlreadyReviewed.Rows.Count == 1)
                {
                    lblCount.Text = "One class already reviewed found.";
                }
                else
                {
                    lblCount.Text = Convert.ToString(GVAlreadyReviewed.Rows.Count) + " classes already reviewed found.";
                }

            }
        }

        protected void cmdSearch_Click(object sender, EventArgs e)
        {
            Reload();
        }

        protected void cmdReviewedMarked_Click(object sender, EventArgs e)
        {
            try
            {
                Boolean bCheck = false;
                string sSQL;
                //revisa si hay alguna fila seleccionada
                foreach (GridViewRow Row in GridViewRv.Rows)
                {
                    CheckBox chkMarked = (Row.FindControl("chkMarked") as CheckBox);
                    if (chkMarked.Checked)
                    {
                        bCheck = true;
                        break;
                    }
                }

                if (bCheck == false)
                {
                    return;
                }

                //se encontro al menos una fila seleccionada
                oConSQL = conn.SQLOpenConnection();

                foreach (GridViewRow Row in GridViewRv.Rows)
                {
                    CheckBox chkMarked = (Row.FindControl("chkMarked") as CheckBox);
                    if (chkMarked.Checked)
                    {
                        //Se revisa
                        string sMsgSaved;
                        Int16 iPreSkecth = 0, iPrePaint=0;
                        string sArtist = Row.Cells[1].Text;
                        CheckBox chkPreSketch = (Row.FindControl("chkPreSketch") as CheckBox);
                        CheckBox chkPrePaint = (Row.FindControl("chkPrePaint") as CheckBox);
                        if (chkPreSketch.Checked) { iPreSkecth = 1; }
                        if (chkPrePaint.Checked) { iPrePaint = 1; }                        
                        DropDownList ddlAsistant = (Row.FindControl("ddlAsistant") as DropDownList);
                        DropDownList ddlAsistant2 = (Row.FindControl("ddlAsistant2") as DropDownList);
                        DropDownList ddlAsistant3 = (Row.FindControl("ddlAsistant3") as DropDownList);
                        DropDownList ddlAsistant4 = (Row.FindControl("ddlAsistant4") as DropDownList);
                        TextBox txtNotes = (Row.FindControl("txtNotes") as TextBox);
                        //se revisa que los asistentes no esten duplicados
                        string Msg_ValidateAssistants = ValidateAssistants(sArtist, ddlAsistant, ddlAsistant2, ddlAsistant3, ddlAsistant4);
                        if (Msg_ValidateAssistants != "")
                        {
                            if (oConSQL.State == ConnectionState.Open)
                            {
                                conn.SQLCloseConnection(oConSQL);
                            }
                            lblMsgModal.Text = Msg_ValidateAssistants;
                            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                            return;
                        }
                        //si todo esta bien, se valida esta clase
                        HiddenField hdnID = Row.FindControl("hdnID") as HiddenField;
                        sSQL = "Spd_HistoryPaintingSavePart1 " + hdnID.Value + "," + Convert.ToString(iPreSkecth) + "," + Convert.ToString(iPrePaint) + ",";
                        sSQL += Convert.ToString(ddlAsistant.SelectedItem.Value) + "," + Convert.ToString(ddlAsistant2.SelectedItem.Value) + "," + Convert.ToString(ddlAsistant3.SelectedItem.Value);
                        sSQL+= "," + Convert.ToString(ddlAsistant4.SelectedItem.Value) + ",'" + txtNotes.Text.Replace("'", "") + "'," + Session["id_user"];
                        dr = conn.SQLOpenRd(oConSQL, sSQL);
                        dr.Read();
                        sMsgSaved = dr.GetString(0);
                        dr.Close();
                        if (sMsgSaved != "Record saved")
                        {
                            if (oConSQL.State == ConnectionState.Open)
                            {
                                conn.SQLCloseConnection(oConSQL);
                            }
                            lblMsgModal.Text = sMsgSaved;
                            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                            return;
                        }
                    }
                }

                conn.SQLCloseConnection(oConSQL);

                Reload();
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }

        }

        protected string ValidateAssistants(string sArtist, DropDownList ddlAssistant1, DropDownList ddlAssistant2, DropDownList ddlAssistant3, DropDownList ddlAssistant4)
        {
            string sReturn = "";
            if (Convert.ToString(ddlAssistant1.SelectedItem.Value) != "0" || Convert.ToString(ddlAssistant2.SelectedItem.Value) != "0" || Convert.ToString(ddlAssistant3.SelectedItem.Value) != "0" || Convert.ToString(ddlAssistant4.SelectedItem.Value) != "0")
            {
                if (Convert.ToString(ddlAssistant1.SelectedItem.Value) != "0")
                {
                    if (sArtist == Convert.ToString(ddlAssistant1.SelectedItem.Text))
                    {
                        sReturn= "The Artist and the Assistant can not be the same";
                    }
                    if (Convert.ToString(ddlAssistant1.SelectedItem.Text) == Convert.ToString(ddlAssistant2.SelectedItem.Text) || Convert.ToString(ddlAssistant1.SelectedItem.Text) == Convert.ToString(ddlAssistant3.SelectedItem.Text) || Convert.ToString(ddlAssistant1.SelectedItem.Text) == Convert.ToString(ddlAssistant4.SelectedItem.Text))
                    {
                        sReturn = "The Assistant can not be duplicated";
                    }
                }

                if (Convert.ToString(ddlAssistant2.SelectedItem.Value) != "0")
                {
                    if (sArtist == Convert.ToString(ddlAssistant2.SelectedItem.Text))
                    {
                        sReturn = "The Artist and the Assistant can not be the same";
                    }
                    if (Convert.ToString(ddlAssistant2.SelectedItem.Text) == Convert.ToString(ddlAssistant1.SelectedItem.Text) || Convert.ToString(ddlAssistant2.SelectedItem.Text) == Convert.ToString(ddlAssistant3.SelectedItem.Text) || Convert.ToString(ddlAssistant2.SelectedItem.Text) == Convert.ToString(ddlAssistant4.SelectedItem.Text))
                    {
                        sReturn = "The Assistant can not be duplicated";
                    }
                }

                if (Convert.ToString(ddlAssistant3.SelectedItem.Value) != "0")
                {
                    if (sArtist == Convert.ToString(ddlAssistant3.SelectedItem.Text))
                    {
                        sReturn = "The Artist and the Assistant can not be the same";
                    }
                    if (Convert.ToString(ddlAssistant3.SelectedItem.Text) == Convert.ToString(ddlAssistant1.SelectedItem.Text) || 
                        Convert.ToString(ddlAssistant3.SelectedItem.Text) == Convert.ToString(ddlAssistant2.SelectedItem.Text) || 
                        Convert.ToString(ddlAssistant3.SelectedItem.Text) == Convert.ToString(ddlAssistant4.SelectedItem.Text))
                    {
                        sReturn = "The Assistant can not be duplicated";
                    }
                }

                if (Convert.ToString(ddlAssistant4.SelectedItem.Value) != "0")
                {
                    if (sArtist == Convert.ToString(ddlAssistant4.SelectedItem.Text))
                    {
                        sReturn = "The Artist and the Assistant can not be the same";
                    }
                    if (Convert.ToString(ddlAssistant4.SelectedItem.Text) == Convert.ToString(ddlAssistant1.SelectedItem.Text) || 
                        Convert.ToString(ddlAssistant4.SelectedItem.Text) == Convert.ToString(ddlAssistant2.SelectedItem.Text) || 
                        Convert.ToString(ddlAssistant4.SelectedItem.Text) == Convert.ToString(ddlAssistant3.SelectedItem.Text))
                    {
                        sReturn = "The Assistant can not be duplicated";
                    }
                }               
            }

            if (sReturn == "")
            {
                return "";
            }
            else
            {
                return sReturn ;
            }
        }
              
        protected void CleanElements()
        {
            hdn_id.Value = "";
            hdn_id_artist.Value = "";
            txtArtist.Text = "";
            ddlStudioEdit.SelectedIndex = ddlStudioEdit.Items.IndexOf(ddlStudioEdit.Items.FindByValue(Convert.ToString("")));
            ddlClassType.SelectedIndex = ddlClassType.Items.IndexOf(ddlClassType.Items.FindByValue(Convert.ToString("")));
            ddlPaintings.SelectedIndex = ddlPaintings.Items.IndexOf(ddlPaintings.Items.FindByValue(Convert.ToString("")));
            txtDate.Text = "";
            ddlHour.SelectedIndex = ddlHour.Items.IndexOf(ddlHour.Items.FindByValue(Convert.ToString("")));
            ddlTypeEvent.SelectedIndex = ddlTypeEvent.Items.IndexOf(ddlTypeEvent.Items.FindByValue(Convert.ToString("")));
            txtGuests.Text = "";
            ddlArrivalTime.SelectedIndex = ddlArrivalTime.Items.IndexOf(ddlArrivalTime.Items.FindByValue(Convert.ToString(0)));
            ddlReturningTime.SelectedIndex = ddlReturningTime.Items.IndexOf(ddlReturningTime.Items.FindByValue(Convert.ToString(0)));
            img.ImageUrl = "";
            lblMsgStatic.Text = "";
            lblMsg2.Text = "";
            lblMsg3.Text = "";
        }
        protected void btnEdit_Click(object sender, EventArgs e)
        {
            try
            {
                CleanElements();
                GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);
                HiddenField hdnID = Row.FindControl("hdnID") as HiddenField;
                //hdn_id_PaintingByArtist.Value = GridViewRv.Rows[Convert.ToInt32(hdnRow.Value)].Cells[0].Text;
                hdn_id_PaintingByArtist.Value = hdnID.Value;
                string sSQL = "Spd_GetClassPaintingByArtist " + Convert.ToString(hdn_id_PaintingByArtist.Value);
                oConSQL = conn.SQLOpenConnection();
                SqlDataReader dr;
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                hdn_id.Value = hdn_id_PaintingByArtist.Value;
                hdn_id_artist.Value = Convert.ToString(dr["id_artist"]);
                txtArtist.Text = Convert.ToString(dr["Artist"]);
                
                ddlStudioEdit.SelectedIndex = ddlStudioEdit.Items.IndexOf(ddlStudioEdit.Items.FindByValue(Convert.ToString(dr["id_store"])));
                ddlClassType.SelectedIndex = ddlClassType.Items.IndexOf(ddlClassType.Items.FindByValue(Convert.ToString(dr["id_TypeClass"])));
                SqlDataSourcePaintings.DataBind();
                ddlPaintings.DataBind();
                ddlPaintings.SelectedIndex = ddlPaintings.Items.IndexOf(ddlPaintings.Items.FindByValue(Convert.ToString(dr["id_painting"])));
                if (Convert.ToString(Session["browser"]) != "InternetExplorer" ) //& Convert.ToString(Session["browser"]) != "Firefox")
                {
                    txtDate.Text = Convert.ToDateTime(dr["Date"]).ToString("yyyy-MM-dd");
                }
                else
                {
                    txtDate.Text = Convert.ToString(dr["Date"]);
                }
                ddlHour.SelectedIndex = ddlHour.Items.IndexOf(ddlHour.Items.FindByValue(Convert.ToString(dr["Time"])));
                ddlTypeEvent.SelectedIndex = ddlTypeEvent.Items.IndexOf(ddlTypeEvent.Items.FindByValue(Convert.ToString(dr["id_typeevent"])));
                txtGuests.Text = Convert.ToString(dr["iguests"]);
                ddlArrivalTime.SelectedIndex = ddlArrivalTime.Items.IndexOf(ddlArrivalTime.Items.FindByValue(Convert.ToString(dr["dArrivalTime"])));
                ddlReturningTime.SelectedIndex = ddlReturningTime.Items.IndexOf(ddlReturningTime.Items.FindByValue(Convert.ToString(dr["dReturnTime"])));
                
                img.ImageUrl = Convert.ToString(dr["cPhotoPathWaterMark"]);
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Edit').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
              protected void ddlClassType_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlPaintings.Items.Clear();
            ddlPaintings.Items.Insert(0, new ListItem("Select", ""));
            ddlPaintings.Items.Insert(1, new ListItem("PAINTING NOT FOUND", "-1"));
            ddlPaintings.Items[1].Attributes.Add("style", "color:Red; font-weight:bold");
            ddlPaintings.DataBind();
        }

        protected void ddlStudioEdit_SelectedIndexChanged(object sender, EventArgs e)
        {
            PostBackDdls();
        }

        protected void ddlPaintings_SelectedIndexChanged(object sender, EventArgs e)
        {
            PostBackDdls();
        }

        protected void GridViewRv_RowCommand(object sender, GridViewCommandEventArgs e)
        {

        }

        protected void btnClose_Click(object sender, EventArgs e)
        {
            ScriptManager.RegisterStartupScript(this.Page, this.Page.GetType(), "Pop", "$('#modal_edit_new').modal('hide');", true);
        }

        protected void cmdUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                string sMsgValidation = ValidationUpdate();
                if (sMsgValidation != "")
                {
                    lblMsgStatic.Text = sMsgValidation;
                    return;
                }
                else
                {
                    oConSQL = conn.SQLOpenConnection();
                    string sDate = Convert.ToDateTime(txtDate.Text).ToString("MM/dd/yyyy");
                    string sEventDate = sDate + " " + ddlHour.SelectedItem.Value;
                    string sArrivalTime="", sReturnTime="";
                    Int32 iNumeroFileSystem = 0;
                    if (Convert.ToString(ddlArrivalTime.SelectedItem.Value) != "0" && Convert.ToString(ddlReturningTime.SelectedItem.Value) != "0") {
                        sArrivalTime = sDate + " " + ddlArrivalTime.SelectedItem.Value;
                        sReturnTime = sDate + " " + ddlReturningTime.SelectedItem.Value;
                    }
                    string sSQL = "Spd_BS_HistoryPaintingSavePart2 " + Convert.ToString(hdn_id.Value) + "," + Convert.ToString(ddlStudioEdit.SelectedItem.Value) + "," + Convert.ToString(ddlPaintings.SelectedItem.Value) ;
                    sSQL += ",'" + sEventDate + "'," + Convert.ToString(ddlClassType.SelectedItem.Value) + "," + Convert.ToString(ddlTypeEvent.SelectedItem.Value) + "," + Convert.ToString(txtGuests.Text) + ",'" + sArrivalTime + "','" + sReturnTime + "'," + Session["id_user"];

                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    dr.Read();
                    iNumeroFileSystem = dr.GetInt32(0);
                    dr.Close();

                    if (iNumeroFileSystem != 0)
                    {
                        //Mandar email con el numero de la pintura
                        //obtener email del artista                      

                        string vbCrLf = System.Environment.NewLine;
                        string sArtistEmail = func.GetArtistEmailAddress(Convert.ToInt32(hdn_id_artist.Value));
                        string[] Credentials = func.GetStudioEmailAdress(Convert.ToInt32(ddlStudioEdit.SelectedItem.Value));
                        string sStudioEmail = Credentials[0];
                        string sStudioEmailPassword = Credentials[1];
                        string sMsgEmail = "";

                        string sBody = "<font color=#336699><b>Hi " + Convert.ToString(txtArtist.Text) + " </b> </font>";
                        sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>" + "New number for painting has been assigned: " + Convert.ToString(iNumeroFileSystem) + "</b></b></b></b></b></b></b>";
                        sBody = sBody + vbCrLf + vbCrLf + "<br></br><br></br> <br></br> <br></br> <br></br> <br></br>  <b>Store: " + Convert.ToString(ddlStudio.SelectedItem.Text) + "</b>";
                        sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>" + "Painting: " + Convert.ToString(ddlPaintings.SelectedItem.Text) + "</b>";
                        sBody = sBody + vbCrLf + vbCrLf + "<br></br><b><br></br><b>With Kindest Regards,</b>";
                        sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>Painting With a Twist!</b>";

                        sMsgEmail = func.SendEmail(sStudioEmail, sStudioEmailPassword, sArtistEmail, "Cut and label new painting", sBody, "","");

                    }


                    CleanElements();
                    Reload();
                    lblMsgModal.Text = "Updated";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected string ValidationUpdate()
        {
            string sReturnMsg = "";
            string sArrivalTime, sReturnTime;
            if (Convert.ToString(ddlArrivalTime.SelectedItem.Value) != "0" || Convert.ToString(ddlReturningTime.SelectedItem.Value) != "0")
            {
                if (Convert.ToString(ddlArrivalTime.SelectedItem.Value) == "0" || Convert.ToString(ddlReturningTime.SelectedItem.Value) == "0")
                {
                    sReturnMsg = "Must select arrival and returning time for an offsite party.";
                }
                sArrivalTime = txtDate.Text + " " + ddlArrivalTime.SelectedItem.Value;
                sReturnTime = txtDate.Text + " " + ddlReturningTime.SelectedItem.Value;
                if (Convert.ToDateTime(ddlArrivalTime.SelectedItem.Value) > Convert.ToDateTime(ddlReturningTime.SelectedItem.Value))
                {
                    sReturnMsg = "Select the arrival and returning time correctly.";
                }
                if (Convert.ToDateTime(Convert.ToString(txtDate.Text) + " " + Convert.ToString(ddlArrivalTime.SelectedItem.Value)) > Convert.ToDateTime(Convert.ToString(txtDate.Text) + " " + Convert.ToString(ddlHour.SelectedItem.Value)))
                {
                    sReturnMsg = "Arrival time can not be after class time";
                }
                if (Convert.ToDateTime(Convert.ToString(txtDate.Text) + " " + Convert.ToString(ddlReturningTime.SelectedItem.Value)) < Convert.ToDateTime(Convert.ToString(txtDate.Text) + " " + Convert.ToString(ddlHour.SelectedItem.Value)))
                {
                    sReturnMsg = "Returning to studio  can not be before class time";
                }
            }
            if (sReturnMsg != "")
            {
                    return sReturnMsg;                    
            }
            else
            {
                    return "";
            }            
        }

        protected void PostBackDdls()
        {
            lblMsgStatic.Text = "";
           if (Convert.ToString(ddlPaintings.SelectedItem.Value) == "")
            {
                return;
            }

            if (Convert.ToInt32(ddlPaintings.SelectedItem.Value) != -1)
            {
                try
                {
                    oConSQL = conn.SQLOpenConnection();
                    img.Visible = true;
                    string sSQL = "";
                    sSQL = "Spd_GetPathPhoto " + Convert.ToString(ddlPaintings.SelectedItem.Value);
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    dr.Read();
                    img.ImageUrl = Convert.ToString(dr["cphotopath"]);
                    dr.Close();
                    conn.SQLCloseConnection(oConSQL);
                    Check();
                }
                catch (Exception ex)
                {
                    lblMsgStatic.Text = ex.Message;
                }
            }
            else
            {
                lblMsg2.Text = "";
                lblMsg3.Text = "";
                img.Visible = false;
            }
        }

        protected void Check()
        {
            try
            {
                lblMsgStatic.Text = "";
                //lblMsg1.Text = "";
                lblMsg2.Text = "";
                lblMsg3.Text = "";
                string sSQL = "";
                string sLocation = "";
                Int32 iTotal = 0;
                oConSQL = conn.SQLOpenConnection();

                sSQL = "Spd_BS_CheckHistoryPaintingForartistAndPaint " + Convert.ToString(hdn_id_artist.Value) + "," + Convert.ToString(ddlPaintings.SelectedItem.Value) + "," + Convert.ToString(Session["id_system"]);
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                iTotal = dr.GetInt32(0);
                dr.Close();

                if (iTotal == 0)
                {
                    lblMsg2.Text = "- The artist has never painted the painting " + Convert.ToString(ddlPaintings.SelectedItem.Text);
                }
                else
                {
                    lblMsg2.Text = "- The artist has painted the painting " + Convert.ToString(ddlPaintings.SelectedItem.Text) + " " + Convert.ToString(iTotal) + " times.";
                }

                sSQL = "Spd_SearchLocationforPainting " + Convert.ToString(ddlStudioEdit.SelectedItem.Value) + "," + Convert.ToString(ddlPaintings.SelectedItem.Value);
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                sLocation = dr.GetString(0);
                dr.Close();
                if (sLocation == "")
                {
                    lblMsg3.Text = "- The painting " + Convert.ToString(ddlPaintings.SelectedItem.Text) + " does not exist into the " + Convert.ToString(ddlStudioEdit.SelectedItem.Text) + " studio";
                }
                else
                {
                    lblMsg3.Text = "- The painting " + Convert.ToString(ddlPaintings.SelectedItem.Text) + " is located in " + sLocation;
                }
                conn.SQLCloseConnection(oConSQL);
            }
            catch (Exception ex)
            {
                lblMsgStatic.Text = func.CheckConnection(oConSQL, ex.Message);                
            }
        }

        protected void cmdDelete_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            hdn_option.Value = "Delete";
            lblContinueMsg.Text = "You are going to delete a class, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }
        protected void cmdDeleteReviewed_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            hdn_option.Value = "DeleteReviewed";
            lblContinueMsg.Text = "You are going to delete a class that has been already approved, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }

        protected void cmdUndo_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            hdn_option.Value = "Undo";
            lblContinueMsg.Text = "You are going to undo a reviewed class, do you want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }

        protected void cmdConfirmContinue_Click(object sender, EventArgs e)
        {
            try
            {
                string sSQL = "";
                string sID = "";
                oConSQL = conn.SQLOpenConnection();
                
                if (hdn_option.Value == "Delete")
                {
                    HiddenField hdnID = GridViewRv.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnID") as HiddenField;
                    //sID = GridViewRv.Rows[Convert.ToInt32(hdnRow.Value)].Cells[0].Text;
                    sID = hdnID.Value;
                    sSQL = "Spd_DeleteRowHistoryPaintingFillByArtist " + sID;                
                    lblMsgModal.Text = "Deleted";                                     
                }

                if (hdn_option.Value == "DeleteReviewed")
                {
                    HiddenField hdnID = GVAlreadyReviewed.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnID") as HiddenField;
                    sID = hdnID.Value;
                    sSQL = "Spd_DeleteRowHistoryPaintingAlreadyReviewed " + sID;
                    lblMsgModal.Text = "Deleted";
                }

                if (hdn_option.Value == "Undo")
                {
                    HiddenField hdnID = GVAlreadyReviewed.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnID") as HiddenField;
                    sID = hdnID.Value;
                    sSQL = "Spd_UndoAlreadyReviewedClass " + sID;
                    lblMsgModal.Text = "Undo Review";
                }
                conn.SQLExecCommand(oConSQL, sSQL);
                Reload();
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                conn.SQLCloseConnection(oConSQL);

            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
        protected void image_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((HtmlControl)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            Image imgPic = (GridViewRv.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("imgPic") as Image);
            Image1.ImageUrl = imgPic.ImageUrl;
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_painting').modal('show');", true);
        }
        protected void img_Click(object sender, EventArgs  e)
        {         

            GridViewRow Row = ((HtmlControl)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            Image imgPic = (GVAlreadyReviewed.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("imgPic") as Image);
            Image1.ImageUrl = imgPic.ImageUrl;
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_painting').modal('show');", true);
        }
        protected void GVAlreadyReviewed_RowCommand(object sender, GridViewCommandEventArgs e)
        {

        }

        protected void lnkPainting_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Control)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            HiddenField hdnID = GridViewRv.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnID") as HiddenField;            
            hdn_id_PaintingByArtist.Value = hdnID.Value;
            SqlDataSourceSurfacesByClass.DataBind();
            GridViewSurfaces.DataBind();
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Surfaces').modal('show');", true);
        }

        protected void cmdUpdateSurfaces_Click(object sender, EventArgs e)
        {
            try
            {
                oConSQL = conn.SQLOpenConnection();
                
                foreach(GridViewRow row in GridViewSurfaces.Rows)
                {
                    string sSurface = row.Cells[0].Text;
                    TextBox txtUsed = (TextBox)row.FindControl("txtUsed");
                    Label lblMsgSurface = row.FindControl("lblMsgSurface") as Label;
                    if (txtUsed.Text == "") txtUsed.Text = "0";
                    if (Int32.TryParse(txtUsed.Text,out Int32 Temp))
                    {
                        if (Convert.ToInt32(txtUsed.Text) < 0)
                        {
                            txtUsed.Text = "0";
                        }
                    }
                    else
                    {                     
                        lblMsgSurface.Text = "Insert a number";
                        return;
                    }

                    sSQL = "Spd_BS_UpdateSurfaces_HistoryPaintingByArtist " + hdn_id_PaintingByArtist.Value + ",'" + sSurface + "'," + txtUsed.Text;
                    conn.SQLExecCommand(oConSQL, sSQL);
                }
                conn.SQLCloseConnection(oConSQL);
                lblMsgModal.Text = "Surfaces updated";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
    }
}