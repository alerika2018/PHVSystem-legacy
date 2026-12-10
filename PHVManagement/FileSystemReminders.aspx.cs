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
    public partial class FileSystemReminders : System.Web.UI.Page
    {
        Functions func = new Functions();
        Conn conn = new Conn();
        SqlConnection oConSQL;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void ddlArtist_SelectedIndexChanged(object sender, EventArgs e)
        {            
            SqlDataReader dr;            
            string sSQL, sBody;
            try
            {
                if (ddlArtist.SelectedItem.Value == "0")
                {
                    txtBody.Text = "";
                    return;
                }
                else
                {
                    oConSQL = conn.SQLOpenConnection();
                    sSQL = "Spd_FileSystemMissingByArtist " + ddlArtist.SelectedItem.Value;
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    if (dr.HasRows)
                    {
                        sBody = "<div><b><font size=" + "" + "4" + "" + ">Hello " + ddlArtist.SelectedItem.Text + ":</font></b></div>";
                        sBody += "<div><br></div><div>This is a reminder of the painting(s) you need to&nbsp;cut and labeled correctly with the number that correspond to each painting,&nbsp;please make sure to do this in order to keep the system working properly.&nbsp;</div>";
                        sBody += "<div><b><font size=" + "" + "4" + "" + "><br></font></b></div><div><ul>";

                        while (dr.Read())
                        {
                            sBody += "<li><b><font size=" + "" + "4" + "" + ">Studio:&nbsp;</font></b>";
                            sBody += dr["Store"] + "&nbsp;<b><font size=" + "" + "4" + "" + ">Painting:&nbsp;</font></b>";
                            sBody += dr["Painting"] + "&nbsp;<b style=" + "" + "font-size: large;" + "" + ">Date added:&nbsp;</b>";
                            sBody += dr["Date Add"] + "&nbsp;<b><font size=" + "" + "4" + "" + ">Number:&nbsp;</font></b>";
                            sBody += Convert.ToString(dr["Number"]) + "&nbsp;</li>";
                        }
                        sBody += "</ul><br></div><div>If you have any questions or comments about this please contact a Studio Manager.</div>";
                        txtBody.Text = sBody;
                    }
                    else
                    {
                        txtBody.Text = "";
                    }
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

        protected void cmdSendReminder_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlArtist.SelectedItem.Value == "0")
                {
                    lblMsgModal.Text = "Please select an artist name first";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }
                else
                {
                    string[] sStudioArtistMail = func.GetArtistStudioEmail(ddlArtist.SelectedItem.Text, Convert.ToInt32(Session["id_system"]));
                    string sArtistEmail = func.GetArtistEmailAddress(Convert.ToInt32(ddlArtist.SelectedItem.Value));
                    string sMessage = func.SendEmail(sStudioArtistMail[0], sStudioArtistMail[1], sArtistEmail, "IMPORTANT: File System Missing paintings", txtBody.Text, "alerika@hotmail.com", "");
                    if (sMessage== "Success")
                    {
                        lblMsgModal.Text = "Reminder has been sent.";
                    }
                    else
                    {
                        lblMsgModal.Text = sMessage;
                    }
                    
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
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