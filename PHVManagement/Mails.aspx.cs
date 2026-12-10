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
    public partial class Mails : System.Web.UI.Page
    {
        static string Files ="";
        
        Conn conn = new Conn();
        SqlConnection oConSQL;
        SqlCommand oCommand = new SqlCommand();
        Functions func = new Functions();        
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack == false)
            {
                if (Session["Content"] != null)
                {
                    txtMessage.Text = Convert.ToString(Session["Content"]);
                    Session["Content"] = null;
                }
            }
        }

        protected string ValidateSubjectMsg()
        {
            if (txtSubject.Text.Trim() == "" || txtMessage.Text.Trim() == "")
            {
               return "Write a subject and a Message";
            }
            else
            {
                return "";
            }
        }

        protected Boolean ValidateEmails()
        {
            Boolean Emails = false;
            foreach (ListItem li in lstBoxEmployees.Items)
            {
                if (li.Selected)
                {
                    Emails = true;
                    break;
                }
            }
            return Emails;
        }
        protected void btnSend_Click(object sender, EventArgs e)
        {
            try
            {
                string sCC = "";
                lblMsgSent.Text = "";
                string sValidate1 = ValidateSubjectMsg();
                Boolean sValidate2 = ValidateEmails();

                if (sValidate1 != "")
                {
                    lblMsgSent.Text = sValidate1;
                    return;
                }
                if (sValidate2 == false)
                {
                    lblMsgSent.Text = "Select at least 1 employee to send the email";
                    return;
                }

                foreach (ListItem li in lstBoxEmployees.Items)
                {
                    if (li.Selected)
                    {
                        sCC += li.Value + ",";
                    }
                }

                if (sCC != "")
                {
                    sCC = sCC.Substring(0, sCC.Length - 1);
                }


                string[] EmailCredentials = func.GetStudioEmailPasswordAddressDefault(Convert.ToInt32(Session["id_system"]));
                string sResult = func.SendEmail(EmailCredentials[0], EmailCredentials[1],"", txtSubject.Text, txtMessage.Text, "",sCC);

                if (sResult == "Success")
                {
                    SaveInfo(EmailCredentials[0], sCC, 1);
                    lblMsgSent.Text = "Your mail has been sent";
                    ClieanBasicControls();
                }
                else
                {
                    SaveInfo(EmailCredentials[0], sCC, 0);
                    if (sResult.Contains("The SMTP server requires a secure connection or the client was not authenticated."))
                    {
                        lblMsgSent.Text = "Studio email credentials error.";
                    }
                    else
                    {
                        lblMsgSent.Text = sResult;
                    }
                }
            }
            catch(Exception ex)
            {
                lblMsgSent.Text = ex.Message;
            }
        }

        protected void ClieanBasicControls()
        {
            txtSubject.Text = "";
            txtMessage.Text = "";
            //SqlDataSourceEmployees.DataBind();
            //lstBoxEmployees.DataBind();
            //lstBoxEmployees.Visible = true;

            //foreach (ListItem li in lstBoxEmployees.Items)
            //{
            //    li.Selected = false;
            //}
        }
        protected void AjaxFileUpload1_UploadComplete(object sender, AjaxControlToolkit.AjaxFileUploadEventArgs e)
        {
            string sBack = @"\";
            string sFile = Server.MapPath("Attachments" + sBack + e.FileName.ToString());
            Files += sFile + ";";
            AjaxFileUpload1.SaveAs(sFile);
        }

        protected void btnAttachment_Click(object sender, EventArgs e)
        {
            if (btnAttachment.Text == "Add Attachment")
            {                
                lblMsgSent.Text = "";
                string sValidate1 = ValidateSubjectMsg();
                Boolean sValidate2 = ValidateEmails();

                if (sValidate1 != "")
                {
                    lblMsgSent.Text = sValidate1;
                    return;
                }
                if (sValidate2 == false)
                {
                    lblMsgSent.Text = "Select at least 1 employee to send the email";
                    return;
                }
                Files = "";
                AjaxFileUpload1.Visible = true;
                btnAttachment.Text = "Cancel Attachment";
                btnSend.Visible = false;
                lblMsgAttach.Text = "After attaching files click Upload button to send the email.";
                line1.Visible = true;
                line2.Visible = true;
                lblMsgSent.Text = "";
                return;
                
            }
            if (btnAttachment.Text == "Cancel Attachment")
            {
                CancelAttachment();
            }
        }

        protected void CancelAttachment()
        {
            Files = "";
            AjaxFileUpload1.Visible = false;
            btnAttachment.Text = "Add Attachment";
            btnSend.Visible = true;
            lblMsgAttach.Text = "";
            line1.Visible = false;
            line2.Visible = false;
        }

        protected void SaveInfo(string sMailFrom, string sMailTo,Int32 iSuccess)
        {
            try
            {
                SqlCommand Comm = new SqlCommand();
                oConSQL = conn.SQLOpenConnection();

                Comm.Connection = oConSQL;
                Comm.CommandType = CommandType.StoredProcedure;
                Comm.CommandText = "Spd_BS_SaveMailSentToArtist";

                Comm.Parameters.AddWithValue("@id_system", Session["id_system"]);
                Comm.Parameters.AddWithValue("@cMailFrom", sMailFrom);
                Comm.Parameters.AddWithValue("@cMailTo", sMailTo);
                Comm.Parameters.AddWithValue("@cSubject", txtSubject.Text.Trim());
                Comm.Parameters.AddWithValue("@cMessage", txtMessage.Xhtml.Replace("'", "~"));
                Comm.Parameters.AddWithValue("@id_user", Session["id_user"]);
                Comm.Parameters.AddWithValue("@bsuccess", iSuccess);

                Comm.ExecuteNonQuery();
                conn.SQLCloseConnection(oConSQL);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
        protected void btnupload_Click(object sender, EventArgs e)
        {
            try
            {
                string sCC = "";
                lblMsgSent.Text = "";
                string sValidate1 = ValidateSubjectMsg();
                Boolean sValidate2 = ValidateEmails();

                if (sValidate1 != "")
                {
                    lblMsgSent.Text = sValidate1;
                    return;
                }
                if (sValidate2 == false)
                {
                    lblMsgSent.Text = "Select at least 1 employee to send the email";
                    return;
                }

                foreach (ListItem li in lstBoxEmployees.Items)
                {
                    if (li.Selected)
                    {
                        sCC += li.Value + ",";
                    }
                }

                if (sCC != "")
                {
                    sCC = sCC.Substring(0, sCC.Length - 1);
                }
                if (Files != "")
                {
                    Files = Files.Substring(0, Files.Length - 1);
                }
                //string[] sFilesNames = Files.Split(';');
                string[] EmailCredentials = func.GetStudioEmailPasswordAddressDefault(Convert.ToInt32(Session["id_system"]));
                string sResult = func.SendEmailWithAttachments(EmailCredentials[0], EmailCredentials[1],sCC, txtSubject.Text, txtMessage.Text, "", Files);
                CancelAttachment();
                if (sResult == "Success")
                {
                    SaveInfo(EmailCredentials[0],sCC,1);
                    lblMsgSent.Text = "Your mail has been sent";
                    ClieanBasicControls();

                }
                else
                {
                    SaveInfo(EmailCredentials[0], sCC, 0);
                    if (sResult.Contains("The SMTP server requires a secure connection or the client was not authenticated."))
                    {
                        lblMsgSent.Text = "Studio email credentials error.";
                    }
                    else
                    {
                        lblMsgSent.Text = sResult;
                    }
                }
                lblMsgModal.Text = lblMsgSent.Text;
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