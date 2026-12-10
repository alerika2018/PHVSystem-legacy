using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using PHVSystem.App_Code;
using System.Net.Mail;
namespace PHVManagement
{
    public partial class SendStudioCLReport : System.Web.UI.Page
    {
        Functions func = new Functions();
        Conn conn = new Conn();
        SqlConnection oConSQL;
        SqlDataReader dr;
        string sSQL;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void ddlReports_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlReports.SelectedItem.Value == "0")
                {
                    txtBody.Text = "";
                    lblCountPics.Text = "";
                }
                else
                {
                    string sBody = "";
                    string cCategory = "", cTask="", cNotes="";
                    string cPrevCategory = "";
                    oConSQL = conn.SQLOpenConnection();

                    sBody = "</br><h1 style=" + "" + "text-align:center; " + "" + "><b><font size=" + "" + "4" + "" + " color = " + "" + "#0000ff" + "" + ">Studio Checklist Report</font></b></h1></br>";
                    sBody += "<h2 style=" + "" + "text-align:center; " + "" + "><b><font size=" + "" + "4" + "" + " color = " + "" + "#000000" + "" + ">PLEASE CHECK THE LIST AND CORRECT AS SOON AS POSSIBLE</font></b></h2></br>";
                    
                    sSQL = "Spd_BS_GetStudioCheckListGeneralInfo " + ddlReports.SelectedItem.Value;
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    dr.Read();
                    sBody += "</br><b><font size=" + "" + "4" + "" + ">Studio:&nbsp;</font></b>" + dr.GetString(0) + "</br>";
                    sBody += "<b><font size=" + "" + "4" + "" + "> Date:&nbsp;</font></b>" + dr.GetDateTime(1) + "</br>";
                    sBody += "<b><font size=" + "" + "4" + "" + "> Last Class Artist:&nbsp;</font></b>" + dr.GetString(2) + "</br>";
                    sBody += "<b><font size=" + "" + "4" + "" + "> Last Class Date:&nbsp;</font></b>" + dr.GetDateTime(3) + "</br>";
                    dr.Close();

                    sSQL = "Spd_BS_GetStudioCheckListForReport " + ddlReports.SelectedItem.Value;
                    dr = conn.SQLOpenRd(oConSQL, sSQL);                    
                    while (dr.Read())
                    {
                        cCategory = dr.GetString(0);
                        cTask = dr.GetString(3);
                        cNotes = dr.GetString(2);
                        
                        if (cPrevCategory != cCategory)
                        {
                            sBody += "</br><li><b><font size=" + "" + "4" + "" + ">Category:&nbsp;</font></b>" + cCategory + "</li></br>";
                            sBody += "<b><font size=" + "" + "3" + "" + ">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Tasks:&nbsp;</font></b></br>";
                            sBody += "<li>" + cTask + "</br>";
                            if (cNotes != "")
                            {
                                sBody += "<font size=" + "" + "3" + "" + ">Notes:&nbsp;</font>" + cNotes + "</br></br>";
                            }
                        }
                        else
                        {
                            sBody += "<li>" + cTask + "</br>";
                            if (cNotes != "")
                            {
                                sBody += "<font size=" + "" + "3" + "" + ">Notes:&nbsp;</font>" + cNotes + "</br></br>";
                            }
                        }

                        cPrevCategory = cCategory;
                    }
                    dr.Close();
                    txtBody.Text = sBody;

                    sSQL = "Spd_BS_GetCountPicturesBy_id_CheckList " + ddlReports.SelectedItem.Value;
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    dr.Read();
                    if (dr.GetInt32(0) == 0)
                    {
                        lblCountPics.Text = "No pictures to attach";
                    }
                    else
                    {
                        lblCountPics.Text = Convert.ToString(dr.GetInt32(0)) + " pictures will be atteched to this report.";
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

        protected void cmdConfirmContinue_Click(object sender, EventArgs e)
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
                sMsg = SendMail();
                if (sMsg== "Success")
                {
                    lblMsgModal.Text = "This report has been sent.";
                }
                else if(sMsg == "Exceeded storage allocation. The server response was: 5.2.3 DATA size exceeds maximum permitted")
                {
                    lblMsgModal.Text = "Size of attachments is too large.";
                }
                else
                {
                    lblMsgModal.Text = sMsg;
                }
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            
        }

        protected string SendMail()
        {
            MailMessage message = new MailMessage();
            try
            {
                SmtpClient smtp = new SmtpClient();
                
                oConSQL = conn.SQLOpenConnection();

                sSQL = "Spd_BS_GetEmailBy_id_CheckList " + ddlReports.SelectedItem.Value;
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                string sFrom = dr.GetString(0);
                dr.Close();

                message.From = new MailAddress(sFrom);
                
                foreach (ListItem li in liMembers.Items)
                {
                    if (li.Selected)
                    {
                        message.To.Add(new MailAddress(li.Value));
                    }   
                }

                sSQL = "Spd_BS_GetPicturesBy_id_CheckList " + ddlReports.SelectedItem.Value;
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                while (dr.Read())
                {
                    message.Attachments.Add(new System.Net.Mail.Attachment(Server.MapPath(dr.GetString(0))));
                }
                dr.Read();

                conn.SQLCloseConnection(oConSQL);

                message.Subject = "Studio Checklist Report";
                message.IsBodyHtml = true;
                message.Body = txtBody.Text;
                smtp.EnableSsl = false;

                smtp.Send(message);
                message.Dispose();
                return "Success";
            }
            catch (Exception ex)
            {
                message.Dispose();
                return ex.Message;                
            }
        }
        protected string Validations()
        {
            string sMsg="";
            if (ddlReports.SelectedItem.Value == "0")
            {
                sMsg = "Select a report.";
            }
            else
            {
                int i = 0;
                foreach (ListItem li in liMembers.Items)
                {
                    if (li.Selected)
                    {
                        i = 1;
                        break;
                    }
                }
                if (i == 0)
                {
                    sMsg = "Select at least one recipient.";
                }
                else if (txtBody.Text == "")
                {
                    sMsg = "There is not message to send.";
                }
            }
            return sMsg;
        }

        protected void cmdSend_Click(object sender, EventArgs e)
        {
            lblContinueMsg.Text = "Do you want to send the report?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_continue').modal('show');", true);
        }
    }
}