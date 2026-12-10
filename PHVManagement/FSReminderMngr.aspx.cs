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
    public partial class FSReminderMngr : System.Web.UI.Page
    {
        Functions func = new Functions();
        Conn conn = new Conn();
        SqlConnection oConSQL;
        SqlDataReader dr;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected string Validations()
        {
            Boolean entro = false;
            string sReturn="";
            foreach (ListItem li in liMembers.Items)
            {
                if (li.Selected)
                {
                    entro = true;
                    break;
                }
            }
            if (entro == false)
            {
                sReturn = "Select at least one team member or studio to send notification. ";
            }
            else
            {
                entro = false;
                foreach (ListItem li in liStudios.Items)
                {
                    if (li.Selected)
                    {
                        entro = true;
                        break;
                    }
                }
                if (entro == false)
                {
                    sReturn = "Select at least one or studio to generate email. ";
                }
               
                else
                    sReturn = "";
            }
            return sReturn;
        }
        protected void btnGenerate_Click(object sender, EventArgs e)
        {
            try
            {
                string sMsg = Validations();
                if (sMsg != "")
                {
                    lblMsgModal.Text = sMsg;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }
                
                string id_studios = "";
                foreach (ListItem li in liStudios.Items)
                {
                    if (li.Selected)
                    {
                        id_studios += li.Value + ",";
                    }
                }
                if (id_studios.Length > 0)
                {
                    id_studios = id_studios.Substring(0, id_studios.Length - 1);
                }
                else
                {
                    lblMsgModal.Text = "Select at least one studio. ";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }
                string sSQL = "", sBody = "";                
                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_FileSystemMissingToManagers '" + id_studios + "'";
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                if (dr.HasRows)
                {
                    sBody = "<div><b><font size=" + "" + "4" + "" + ">Hello: </font></b></div>";
                    sBody += "<div><br></div><div>This is a reminder of the painting(s) you need to&nbsp;review,&nbsp;please make sure to do this in order to keep the system working properly.&nbsp;</div>";
                    sBody += "<div><b><font size=" + "" + "4" + "" + "><br></font></b></div><div><ul>";

                    while (dr.Read())
                    {
                        sBody += "<li><b><font size=" + "" + "4" + "" + ">Studio:&nbsp;</font></b>" + dr["Store"] + "&nbsp;";
                        sBody += "<b><font size=" + "" + "4" + "" + ">Artist:&nbsp;</font></b>" + dr["cNameArtist"] + "&nbsp;";
                        sBody += "<b><font size=" + "" + "4" + "" + ">Painting:&nbsp;</font></b>";
                        sBody += dr["Painting"] + "&nbsp;<b style=" + "" + "font-size: large;" + "" + ">Date added:&nbsp;</b>";

                        if (Convert.ToDateTime(dr["Date Add"]).AddDays(15) < DateTime.Now)
                        {
                            sBody += "<b><font color=" + "" + "#ff0000" + ">" + dr["Date Add"] + "</font></b>&nbsp;";
                            //sBody += "< font - color: #ff0000=" + "" + "" + "><font color=" + "" + "#ff0000" + ">" + dr["Date Add"] + "</font>&nbsp;</font-color:>";
                            //sBody += " <b><font-color: " + "" + "#ff0000" + "" + ">" + dr["Date Add"] + "&nbsp;</font></b>";
                        }
                        else
                        {
                            sBody += dr["Date Add"] + "&nbsp;";
                        }

                        sBody += "<b><font size=" + "" + "4" + "" + ">Number:&nbsp;</font></b>";
                        sBody += Convert.ToString(dr["Number"]) + "&nbsp;</li>";
                    }
                    sBody += "</ul><br></div><div>Thank you!.</div>";
                    txtBody.Text = sBody;
                }
                else
                {
                    txtBody.Text = "";
                }
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }

        }

        protected void cmdSend_Click(object sender, EventArgs e)
        {
            try
            {
                string sMsg = Validations();
                if (sMsg != "")
                {
                    lblMsgModal.Text = sMsg;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }
                if (txtBody.Text == "")
                {
                    lblMsgModal.Text =  "There is no message to send.";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }
                Int32 id_studio=0;
               
                foreach (ListItem li in liStudios.Items)
                {
                    if (li.Selected)
                    {
                        id_studio = Convert.ToInt32(li.Value);                        
                        break;
                    }
                }
                string sTo="";
                foreach (ListItem li in liMembers.Items)
                {
                    if (li.Selected)
                    {
                        sTo += li.Value + ",";                        
                    }
                }
                sTo = sTo.Substring(0, sTo.Length - 1);

                string[] sStudioFrom = func.GetStudioEmailAdress(id_studio);
                string sMessage = func.SendEmail(sStudioFrom[0], sStudioFrom[1], sTo, "IMPORTANT: File System needs your attention", txtBody.Text, "", "");
                if (sMessage == "Success")
                {
                    lblMsgModal.Text = "Email has been sent.";
                }
                else
                {
                    lblMsgModal.Text = sMessage;
                }

                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

    }
}