using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using PHVSystem.App_Code;
using System.Web.UI.HtmlControls;
namespace PHVManagement
{
    public partial class CaptureClasses : System.Web.UI.Page
    {
        SqlConnection oConSQL;
        SqlDataReader dr;
        Conn conn = new Conn();
        Variables vars = new Variables();
        Functions func = new Functions();

        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "anything", "$('.selectpicker').selectpicker('refresh');", true);

                if (Convert.ToString(Session["browser"]) != "InternetExplorer")
                {
                    divDateButton.Visible = false;

                    divDateButton.Attributes.Remove("class");
                    divDateButton.Attributes.Add("class", "");
                    divDateText.Attributes.Remove("Class");
                    divDateText.Attributes.Add("class", "col-lg-6");
                    CalendarExtender1.TargetControlID = "hdnDateExtender";
                }

                if (Page.IsPostBack == false)
                {
                    liPaintings.Items.Clear();
                    liPaintings.Items.Insert(0, new ListItem("Select", "0"));
                    liPaintings.SelectedIndex = liPaintings.Items.IndexOf(liPaintings.Items.FindByValue(Convert.ToString(0)));

                    SqlDataSourceArtist.DataBind();
                    ddlArtist.DataBind();
                    if (Convert.ToBoolean(Session["ViewEveryoneInfo"]) == false)
                    {
                        if (Convert.ToInt32(Session["id_Artist_checkin"]) == 0 || Session["id_Artist_checkin"] == null)
                        {
                            ddlArtist.SelectedIndex = ddlArtist.Items.IndexOf(ddlArtist.Items.FindByValue(Convert.ToString(Convert.ToInt32(0))));
                        }
                        else
                        {
                            ddlArtist.SelectedIndex = ddlArtist.Items.IndexOf(ddlArtist.Items.FindByValue(Convert.ToString(Convert.ToInt32(Session["id_Artist_checkin"]))));
                        }
                        ddlArtist.Enabled = false;
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try { 
                string sMsg = Validations();
                if (sMsg!="")
                {
                    lblMsgModal.Text = sMsg;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }

                if (Convert.ToInt32(liPaintings.SelectedItem.Value) == -1)
                {
                    //Es painting not found
                    string sMsgNotFound = PaintingNotFound();
                    if (sMsgNotFound == "Success")
                    {
                        lblMsgModal.Text = "A PAINTING NOT FOUND notification has been sent, a system administrator will be in touch shortly, thank you";
                    }
                    else
                    {
                        lblMsgModal.Text = sMsgNotFound;
                    }
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }
                else
                {
                    Int16 iPreSketch = 0;
                    Int16 iPrePaint = 0;
                    Int16 iOffSite = 0;
                    string id_SurfacePrepaint = "0";
                    string iRecycledSurface = "0";
                    string sSQL = "";
                    string sNotes = "";
                    string sArrivalTime = "";
                    string sReturningTime = "";
                    string sMsgSavedClass = "";
                    SqlDataReader dr;
                    Conn conn = new Conn();
                    SqlConnection oConSQL;
                    oConSQL = conn.SQLOpenConnection();

                    string sEventDate = txtdate.Text + " " + ddlHour.SelectedItem.Value;

                    sNotes = txtNotes.Text;

                    if (chkPrePaint.Checked == true)
                    {
                        iPrePaint = 1;
                    }
                    if (chkPreSketch.Checked == true)
                    {
                        iPreSketch = 1;
                    }
                    if (chkOffsite.Checked == true)
                    {
                        iOffSite = 1;
                        sArrivalTime = txtdate.Text + " " + ddlArrivalTime.SelectedItem.Value;
                        sReturningTime = txtdate.Text + " " + ddlReturningTime.SelectedItem.Value;
                    }
                    if (chkPrePaint.Checked)
                    {
                        id_SurfacePrepaint = ddlSurfacePrePaint.SelectedItem.Value;
                    }
                    if (chkRecycledSurface.Checked)
                    {
                        iRecycledSurface = "1";
                    }


                    sSQL = "Spd_BS_AddHistoryPaintingsFillByArtistNew " + Convert.ToInt32(ddlArtist.SelectedItem.Value) + "," + Convert.ToInt32(liPaintings.SelectedItem.Value);
                    sSQL += "," + Convert.ToInt32(ddlStudio.SelectedItem.Value) + ",'" + sEventDate + "'," + iPrePaint + "," + iPreSketch + "," + Convert.ToInt32(txtGuests1.Text);
                    sSQL += "," + Convert.ToInt32(ddlAssistant1.SelectedItem.Value) + "," + Session["id_user"] + "," + Convert.ToInt32(ddlTypeEvent.SelectedItem.Value);
                    sSQL += "," + Convert.ToInt32(ddlClassType.SelectedItem.Value) + ",'" + sNotes + "'," + iOffSite + ",'" + sArrivalTime + "','" + sReturningTime;
                    sSQL += "'," + Convert.ToInt32(ddlAssistant2.SelectedItem.Value) + "," + Convert.ToInt32(ddlAssistant3.SelectedItem.Value) + "," + Convert.ToInt32(ddlAssistant4.SelectedItem.Value);
                    sSQL += "," + id_SurfacePrepaint + "," + Session["id_system"] + "," + iRecycledSurface;

                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    dr.Read();
                    sMsgSavedClass = dr.GetString(0);
                    dr.Close();

                    if (sMsgSavedClass.Contains("added")== true) 
                    {
                        //Se guardo la clase, ahora hay que guardar las surfaces utilizadas
                        //Se busca el id de la clase guardada
                        sSQL = "Spd_BS_Get_id_PaintingByArtist " + Convert.ToInt32(liPaintings.SelectedItem.Value) + "," + Session["id_user"] + "," + Session["id_system"];
                        dr = conn.SQLOpenRd(oConSQL, sSQL);
                        dr.Read();
                        Int32 id_PaintingByArtist = dr.GetInt32(0);
                        dr.Close();
                        if (id_PaintingByArtist != 0)
                        {
                            foreach (GridViewRow row in GridViewSurfaces.Rows)
                            {
                                TextBox txtSurface = row.FindControl("txtSurface") as TextBox; //Total de surfaces utilizadas
                                //if (Convert.ToInt32(txtSurface.Text) > 0)
                                //{
                                    HiddenField hdnID = row.FindControl("hdnID") as HiddenField; //id_surface                                    
                                    sSQL = "Spd_BS_SaveSurfacesByClass " + id_PaintingByArtist + "," + hdnID.Value + "," + txtSurface.Text;
                                    conn.SQLExecCommand(oConSQL, sSQL);
                                //}
                            }
                        }
                    }

                    conn.SQLCloseConnection(oConSQL);

                    if (sMsgSavedClass.Contains("Your painting is not in the file system") == true)
                    {
                        //Send an email notification with file system number
                        string vbCrLf = System.Environment.NewLine;
                        string sArtistEmail = func.GetArtistEmailAddress(Convert.ToInt32(ddlArtist.SelectedItem.Value));
                        string[] Credentials = func.GetStudioEmailAdress(Convert.ToInt32(ddlStudio.SelectedItem.Value));
                        string sStudioEmail = Credentials[0];
                        string sStudioEmailPassword = Credentials[1];
                        string sMsgEmail = "";

                        string sBody = "<font color=#336699><b>Hi " + Convert.ToString(ddlArtist.SelectedItem.Text) + " </b> </font>";
                        sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>" + sMsgSavedClass + "</b></b></b></b></b></b></b>";
                        sBody = sBody + vbCrLf + vbCrLf + "<br></br><br></br> <br></br> <br></br> <br></br> <br></br>  <b>Store: " + Convert.ToString(ddlStudio.SelectedItem.Text) + "</b>";
                        sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>" + "Painting: " + Convert.ToString(liPaintings.SelectedItem.Text) + "</b>";
                        sBody = sBody + vbCrLf + vbCrLf + "<br></br><b><br></br><b>With Kindest Regards,</b>";
                        sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>Painting With a Twist!</b>";

                        sMsgEmail= func.SendEmail(sStudioEmail, sStudioEmailPassword, sArtistEmail, "Cut and label new painting", sBody, "","");
                    }

                    CleanElements();

                    lblMsgModal.Text = sMsgSavedClass;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }
             }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
        protected string PaintingNotFound()
        {
            try
            {
                string sArtistEmail = func.GetArtistEmailAddress(Convert.ToInt32(ddlArtist.SelectedItem.Value));
                string[] Credentials = func.GetStudioEmailAdress(Convert.ToInt32(ddlStudio.SelectedItem.Value));
                string sStudioEmail = Credentials[0];
                string sStudioEmailPassword = Credentials[1];

                string sPaintingNotFoundEmail = vars.sPaintingNotFoundEmail;
                string vbCrLf = System.Environment.NewLine;

                string sTexto = "We have received the information of the painting you did not find, this information is not yet in database, we are going to review it and let you know the right name of the painting or, if the painting is not in the system we will load it, so that you can save your class.";
                String sBody = "<font color=#336699><b>Hi " + Convert.ToString(ddlArtist.SelectedItem.Text) + " </b> </font>";
                sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>" + sTexto + "</b></b></b></b></b></b></b>";

                sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>Store: " + ddlStudio.SelectedItem.Text + "</b>";
                sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>" + "Painting: " + liPaintings.SelectedItem.Text + "</b>";
                sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>" + "Guests: " + txtGuests1.Text + "</b>";
                sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>" + "Party type: " + ddlTypeEvent.SelectedItem.Text + "</b>";                
                sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>" + "Date: " +  txtdate.Text + "</b>";
                sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>" + "Hour: " + ddlHour.SelectedItem.Text + "</b>";
                sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>" + "Notes: " + txtNotes.Text + "</b>";

                sBody = sBody + vbCrLf + vbCrLf + "<br></br><b><br></br><b>With Kindest Regards,</b>";
                sBody = sBody + vbCrLf + vbCrLf + "<br></br> <b>Painting With a Twist!</b>";

                return func.SendEmail(sStudioEmail, sStudioEmailPassword, sArtistEmail, "PAINTING NOT FOUND", sBody,"", vars.sPaintingNotFoundEmail);
                  
            }
            catch(Exception ex)
            {
                return ex.Message;
            }            
        }
        protected string Validations()
        {
            if (Convert.ToString(ddlArtist.SelectedItem.Value) == "")
            {
                return "Select an artist";
            }
            if (Convert.ToString(ddlStudio.SelectedItem.Value)=="")
            {
                return "Select an studio";
            }
            if (Convert.ToString(txtdate.Text.Trim() ) == "")
            {
                return "Select a day";
            }
            DateTime s;
            if (DateTime.TryParse(txtdate.Text, out s) == false)
            {
                return "Select a valid party date";
            }
            if (Convert.ToString(ddlHour.SelectedItem.Value)=="")
            {
                return "Select party time";
            }
            
            if (Convert.ToInt32(ddlAssistant1.SelectedItem.Value)!=0 || Convert.ToInt32(ddlAssistant2.SelectedItem.Value) != 0 || Convert.ToInt32(ddlAssistant3.SelectedItem.Value) != 0 || Convert.ToInt32(ddlAssistant4.SelectedItem.Value) != 0)
            {
                if (Convert.ToInt32(ddlAssistant1.SelectedItem.Value) != 0)
                {
                    if (Convert.ToInt32(ddlArtist.SelectedItem.Value) == Convert.ToInt32(ddlAssistant1.SelectedItem.Value) )
                    {
                        return "The Artist and the Assistant can not be the same";
                    }
                    if (Convert.ToInt32(ddlAssistant1.SelectedItem.Value) == Convert.ToInt32(ddlAssistant2.SelectedItem.Value) || Convert.ToInt32(ddlAssistant1.SelectedItem.Value) == Convert.ToInt32(ddlAssistant3.SelectedItem.Value) || Convert.ToInt32(ddlAssistant1.SelectedItem.Value) == Convert.ToInt32(ddlAssistant4.SelectedItem.Value) )
                    {
                        return "The Assistant can not be duplicated";
                    }
                }

                if (Convert.ToInt32(ddlAssistant2.SelectedItem.Value) != 0)
                {
                    if (Convert.ToInt32(ddlArtist.SelectedItem.Value) == Convert.ToInt32(ddlAssistant2.SelectedItem.Value))
                    {
                        return "The Artist and the Assistant can not be the same";
                    }
                    if (Convert.ToInt32(ddlAssistant2.SelectedItem.Value) == Convert.ToInt32(ddlAssistant1.SelectedItem.Value) || Convert.ToInt32(ddlAssistant2.SelectedItem.Value) == Convert.ToInt32(ddlAssistant3.SelectedItem.Value) || Convert.ToInt32(ddlAssistant2.SelectedItem.Value) == Convert.ToInt32(ddlAssistant4.SelectedItem.Value))
                    {
                        return "The Assistant can not be duplicated";
                    }
                }

                if (Convert.ToInt32(ddlAssistant3.SelectedItem.Value) != 0)
                {
                    if (Convert.ToInt32(ddlArtist.SelectedItem.Value) == Convert.ToInt32(ddlAssistant3.SelectedItem.Value))
                    {
                        return "The Artist and the Assistant can not be the same";
                    }
                    if (Convert.ToInt32(ddlAssistant3.SelectedItem.Value) == Convert.ToInt32(ddlAssistant1.SelectedItem.Value) || Convert.ToInt32(ddlAssistant3.SelectedItem.Value) == Convert.ToInt32(ddlAssistant2.SelectedItem.Value) || Convert.ToInt32(ddlAssistant3.SelectedItem.Value) == Convert.ToInt32(ddlAssistant4.SelectedItem.Value))
                    {
                        return "The Assistant can not be duplicated";
                    }
                }

                if (Convert.ToInt32(ddlAssistant4.SelectedItem.Value) != 0)
                {
                    if (Convert.ToInt32(ddlArtist.SelectedItem.Value) == Convert.ToInt32(ddlAssistant4.SelectedItem.Value))
                    {
                        return "The Artist and the Assistant can not be the same";
                    }
                    if (Convert.ToInt32(ddlAssistant4.SelectedItem.Value) == Convert.ToInt32(ddlAssistant1.SelectedItem.Value) || Convert.ToInt32(ddlAssistant4.SelectedItem.Value) == Convert.ToInt32(ddlAssistant2.SelectedItem.Value) || Convert.ToInt32(ddlAssistant4.SelectedItem.Value) == Convert.ToInt32(ddlAssistant3.SelectedItem.Value))
                    {
                        return "The Assistant can not be duplicated";
                    }
                }
            }

            if (Convert.ToString(ddlClassType.SelectedItem.Value)=="")
            {
                return "Select the class type";
            }
            if (Convert.ToString(liPaintings.SelectedItem.Value) == "")
            {
                return "Select the painting";
            }
            if (Convert.ToInt32(liPaintings.SelectedItem.Value) == -1)
            {
                return "";
            }
            if (Convert.ToInt32(txtGuests1.Text) == 0)
            {
                return "Select the number of guests";
            }
            
            if (Convert.ToString(ddlTypeEvent.SelectedItem.Value)=="")
            {
                return "Select the event type";
            }
            if (chkOffsite.Checked == true)
            {
                string sArrivalTime, sReturnTime;
                if (Convert.ToString(ddlArrivalTime.SelectedItem.Value) == "0" || Convert.ToString(ddlReturningTime.SelectedItem.Value) == "0")
                {
                    return "Select the arrival and returning time at the studio.";
                }
                    sArrivalTime = txtdate.Text + " " + ddlArrivalTime.SelectedItem.Value;
                    sReturnTime = txtdate.Text + " " + ddlReturningTime.SelectedItem.Value;
                
                if (Convert.ToDateTime(ddlArrivalTime.SelectedItem.Value) > Convert.ToDateTime(ddlReturningTime.SelectedItem.Value))
                {
                    return "Select the arrival and returning time correctly.";
                }
                if (Convert.ToDateTime(Convert.ToString(txtdate.Text) + " " + Convert.ToString(ddlArrivalTime.SelectedItem.Value)) > Convert.ToDateTime(Convert.ToString(txtdate.Text) + " " + Convert.ToString(ddlHour.SelectedItem.Value)))
                {
                    return "Arrival time can not be after class time";
                }
                if (Convert.ToDateTime(Convert.ToString(txtdate.Text) + " " + Convert.ToString(ddlReturningTime.SelectedItem.Value)) < Convert.ToDateTime(Convert.ToString(txtdate.Text) + " " + Convert.ToString(ddlHour.SelectedItem.Value)))
                {
                    return "Returning to studio  can not be before class time";
                }
            }

            if (Convert.ToInt32(liPaintings.SelectedItem.Value) != -1)
            {
                if (chkPrePaint.Checked == true)
                {
                    if (lblMsg2.Text.Contains("You have never painted the painting") == false && lblMsg3.Text.Contains("is located in") == true)
                    {
                        return "You CAN NOT select pre-paint.";
                    }
                    //if (lblMsg3.Text.Contains("is located in") == false)
                    //{
                    //    return "You CAN NOT select pre-paint.";
                    //}
                }
            }

            if (chkPrePaint.Checked)
            {
                if (ddlSurfacePrePaint.SelectedItem.Value == "0")
                {
                    return "You must select the surface you used for prepaint.";
                }
            }
            Int32 iGuest = 0;
            if (GridViewSurfaces.Rows.Count > 0)
            {                
                foreach(GridViewRow row in GridViewSurfaces.Rows)
                {
                    TextBox txtSurface = row.FindControl("txtSurface") as TextBox;
                    if (txtSurface.Text == "")
                    {
                        txtSurface.Text = "0";
                    }
                    iGuest += Convert.ToInt32(txtSurface.Text);
                }
                if (iGuest > 0) { txtGuests1.Text = Convert.ToString(iGuest); }
            }
            if (iGuest == 0)
            {
                return "Numbert of guests can not be 0";
            }
            if (txtGuests1.Text == "")
            {
                txtGuests1.Text = "0";
            }
            if (Convert.ToInt32(txtGuests1.Text) != iGuest)
            {
                return "Sum of guests is not correct";
            }

            return "";
        }
        protected void ddlClassType_SelectedIndexChanged(object sender, EventArgs e)
        {
          
            liPaintings.Items.Clear();
            liPaintings.Items.Insert(0, new ListItem("Select", ""));
            liPaintings.Items.Insert(1, new ListItem("PAINTING NOT FOUND", "-1"));
            liPaintings.Items[1].Attributes.Add("style", "color:Red; font-weight:bold");
            SqlDataSourcePaintings.DataBind();
            liPaintings.DataBind();

            lblMsg2.Text = "";
            lblMsg3.Text = "";
            img.Visible = false;
            PanelSurfaces.Visible = false;
            //liPaintings.SelectedIndex = liPaintings.Items.IndexOf(liPaintings.Items.FindByValue(liPaintings.Items[liPaintings.Items.Count - 1].Value));
            //liPaintings.SelectedIndex = liPaintings.Items.IndexOf(liPaintings.Items.FindByValue(Convert.ToString(0)));

        }
        protected void chkOffsite_CheckedChanged(object sender, EventArgs e)
        {
            if (chkOffsite.Checked)
            {
                PanelOffsite.Visible = true;
            }
            else
            {
                ddlArrivalTime.SelectedIndex = ddlArrivalTime.Items.IndexOf(ddlArrivalTime.Items.FindByValue(Convert.ToString(0)));
                ddlReturningTime.SelectedIndex = ddlReturningTime.Items.IndexOf(ddlReturningTime.Items.FindByValue(Convert.ToString(0)));
                PanelOffsite.Visible = false;
            }            
        }

      

        protected void PostBackDdls()
        {
            try
            {
                lblMsgStatic.Text = "";
              
                if (Convert.ToString(ddlArtist.SelectedItem.Value) == "" || Convert.ToString(liPaintings.SelectedItem.Value) == "" || Convert.ToString(ddlStudio.SelectedItem.Value) == "")
                {
                    return;
                }

                if (Convert.ToInt32(liPaintings.SelectedItem.Value) != 0 && Convert.ToInt32(liPaintings.SelectedItem.Value) != -1)
                {
                    try
                    {
                        oConSQL = conn.SQLOpenConnection();
                        img.Visible = true;
                        string sSQL = "";
                        sSQL = "Spd_GetPathPhoto " + Convert.ToString(liPaintings.SelectedItem.Value);
                        dr = conn.SQLOpenRd(oConSQL, sSQL);
                        dr.Read();
                        img.ImageUrl = Convert.ToString(dr["cphotopath"]);
                        dr.Close();
                        conn.SQLCloseConnection(oConSQL);
                        Check();

                        PanelSurfaces.Visible = true;

                    }
                    catch (Exception ex)
                    {
                        lblMsgStatic.Text = func.CheckConnection(oConSQL, ex.Message);
                    }
                }
                else
                {
                    lblMsg2.Text = "";
                    lblMsg3.Text = "";
                    img.Visible = false;
                    PanelSurfaces.Visible = false;
                }

                SqlDataSourceSurfaces.DataBind();
                GridViewSurfaces.DataBind();
            }
            catch(Exception ex)
            {
                if (ex.Message == "Object reference not set to an instance of an object.")
                {
                    return;
                }
            }

        }

        protected void Check()
        {
            try
            {
                lblMsgStatic.Text = "";
                lblMsg1.Text = "";
                lblMsg2.Text = "";
                lblMsg3.Text = "";
                string sSQL = "";
                string sLocation = "";
                Int32 iTotal = 0;
                oConSQL = conn.SQLOpenConnection();

                sSQL = "Spd_BS_CheckHistoryPaintingForartistAndPaint " + Convert.ToString(ddlArtist.SelectedItem.Value) + "," + Convert.ToString(liPaintings.SelectedItem.Value) + "," + Convert.ToString(Session["id_system"]);
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                iTotal = dr.GetInt32(0);
                dr.Close();

                if (iTotal == 0)
                {
                    lblMsg2.Text = "- You have never painted the painting " + Convert.ToString(liPaintings.SelectedItem.Text);
                }
                else
                {
                    lblMsg2.Text = "- You have painted the painting " + Convert.ToString(liPaintings.SelectedItem.Text) + " " + Convert.ToString(iTotal) + " times.";
                }

                sSQL = "Spd_SearchLocationforPainting " + Convert.ToString(ddlStudio.SelectedItem.Value) + "," + Convert.ToString(liPaintings.SelectedItem.Value);
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                sLocation = dr.GetString(0);
                dr.Close();
                if (sLocation == "")
                {
                    lblMsg3.Text = "- The painting " + Convert.ToString(liPaintings.SelectedItem.Text) + " does not exist into the " + Convert.ToString(ddlStudio.SelectedItem.Text) + " studio";
                }
                else
                {
                    lblMsg3.Text = "- The painting " + Convert.ToString(liPaintings.SelectedItem.Text) + " is located in " + sLocation;
                }
                conn.SQLCloseConnection(oConSQL);
            }
            catch (Exception ex)
            {
                lblMsgStatic.Text = ex.Message;
            }
        }

        protected void CleanElements()
        {
            lblMsgStatic.Text = "";
            ddlArtist.SelectedIndex = ddlArtist.Items.IndexOf(ddlArtist.Items.FindByValue(Convert.ToString("")));
            ddlStudio.SelectedIndex = ddlStudio.Items.IndexOf(ddlStudio.Items.FindByValue(Convert.ToString("")));            
            ddlClassType.SelectedIndex = ddlClassType.Items.IndexOf(ddlClassType.Items.FindByValue(Convert.ToString("")));
            ddlTypeEvent.SelectedIndex = ddlTypeEvent.Items.IndexOf(ddlTypeEvent.Items.FindByValue(Convert.ToString("")));
            ddlArrivalTime.SelectedIndex = ddlArrivalTime.Items.IndexOf(ddlArrivalTime.Items.FindByValue(Convert.ToString(0)));
            ddlReturningTime.SelectedIndex = ddlReturningTime.Items.IndexOf(ddlReturningTime.Items.FindByValue(Convert.ToString(0)));
            ddlAssistant1.SelectedIndex = ddlAssistant1.Items.IndexOf(ddlAssistant1.Items.FindByValue(Convert.ToString(0)));
            ddlAssistant2.SelectedIndex = ddlAssistant2.Items.IndexOf(ddlAssistant2.Items.FindByValue(Convert.ToString(0)));
            ddlAssistant3.SelectedIndex = ddlAssistant3.Items.IndexOf(ddlAssistant3.Items.FindByValue(Convert.ToString(0)));
            ddlAssistant4.SelectedIndex = ddlAssistant4.Items.IndexOf(ddlAssistant4.Items.FindByValue(Convert.ToString(0)));
            ddlSurfacePrePaint.SelectedIndex = ddlSurfacePrePaint.Items.IndexOf(ddlSurfacePrePaint.Items.FindByValue(Convert.ToString(0)));
            chkRecycledSurface.Checked = false;
            PanelSurfaces.Visible = false;
            txtdate.Text = "";
            ddlHour.SelectedIndex = ddlHour.Items.IndexOf(ddlHour.Items.FindByValue(Convert.ToString("")));
            txtGuests1.Text = "";
            txtNotes.Text = ""; 
            lblMsg1.Text = "";
            lblMsg2.Text = "";
            lblMsg3.Text = "";
            img.ImageUrl = null;
            PanelOffsite.Visible = false;
            chkOffsite.Checked = false;
            chkPrePaint.Checked = false;
            chkPreSketch.Checked = false;
            liPaintings.Items.Clear();
            liPaintings.Items.Insert(0, new ListItem("Select", ""));
            liPaintings.SelectedIndex = liPaintings.Items.IndexOf(liPaintings.Items.FindByValue(Convert.ToString("")));
        }

        protected void ddlArtist_SelectedIndexChanged(object sender, EventArgs e)
        {
            PostBackDdls();
        }

        protected void ddlStudio_SelectedIndexChanged(object sender, EventArgs e)
        {
            PostBackDdls();
        }

        protected void btnSavedClasses_Click(object sender, EventArgs e)
        {
            if (ddlArtist.SelectedItem.Value == "")
            {
                lblMsgModal.Text = "Please select an artist";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                return;
            }
            Session["id_ArtistClassesNotReviewed"] = ddlArtist.SelectedItem.Value;
            Session["ArtistClassesNotReviewed"] = ddlArtist.SelectedItem.Text;
            Response.Redirect("SavedClasses");
            
        }

        protected void liPaintings_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (Convert.ToString(ddlArtist.SelectedItem.Value) == "" || Convert.ToString(liPaintings.SelectedItem.Value) == "" || Convert.ToString(ddlStudio.SelectedItem.Value) == "")
            {
                lblMsgModal.Text = "Please select an artist and a studio";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            else
            {
                //ClientScript.RegisterStartupScript(this.GetType(), "anything", "$('.selectpicker').selectpicker(); ", true);

                PostBackDdls();
                //ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "anything", "$('.selectpicker').selectpicker();", true);
            }
        }
       

        protected void chkPrePaint_CheckedChanged(object sender, EventArgs e)
        {
            if (chkPrePaint.Checked)
            {
                PanelPrePaint.Visible = true;
            }
            else
            {
                ddlSurfacePrePaint.SelectedIndex = ddlSurfacePrePaint.Items.IndexOf(ddlSurfacePrePaint.Items.FindByValue(Convert.ToString("0")));
                chkRecycledSurface.Checked = false;
                PanelPrePaint.Visible = false;
            }
        }
    }
}