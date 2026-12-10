using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using PHVSystem.App_Code;
using System.ComponentModel.DataAnnotations;

namespace PHVManagement
{
    public partial class ClientMail : System.Web.UI.Page
    {
        Conn conn = new Conn();
        SqlConnection oConSQL;
        SqlCommand oCommand = new SqlCommand();
        Functions func = new Functions();
        SqlDataReader dr;
        string sSQL;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void ddlTemplate_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlTemplate.SelectedItem.Value == "")
                {
                    txtMessage.Text = "";
                }
                else
                {
                    oConSQL = conn.SQLOpenConnection();
                    sSQL = "Spd_BS_GetContentfromClientTemplate " + ddlTemplate.SelectedItem.Value;
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    dr.Read();
                    txtSubject.Text = dr.GetString(0);
                    txtMessage.Text = HttpContext.Current.Server.HtmlDecode(dr.GetString(1));
                    dr.Close();
                }
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
           


            try
            {
                txtTo.Text.Replace(":", "").Replace(";", "");
                txtBCC.Text.Replace(":", "").Replace(";", "");
                txtCC.Text.Replace(":", "").Replace(";", "");
                if (txtTo.Text.Trim().Length > 0)
                {
                    if (txtTo.Text.Trim().Substring(txtTo.Text.Trim().Length - 1, 1) == ",")
                    {
                        txtTo.Text = txtTo.Text.Trim().Substring(0, txtTo.Text.Length - 1);
                    }
                }
                if (txtCC.Text.Trim().Length > 0)
                {
                    if (txtCC.Text.Trim().Substring(txtCC.Text.Trim().Length - 1, 1) == ",")
                    {
                        txtCC.Text = txtCC.Text.Trim().Substring(0, txtCC.Text.Length - 1);
                    }
                }
                if (txtBCC.Text.Trim().Length > 0)
                {
                    if (txtBCC.Text.Trim().Substring(txtBCC.Text.Trim().Length - 1, 1) == ",")
                    {
                        txtBCC.Text = txtBCC.Text.Trim().Substring(0, txtBCC.Text.Length - 1);
                    }
                }
                string sMsg = Validations();
                if (sMsg != "")
                {
                    lblMsgModal.Text = sMsg;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }

                string[] EmailCredentials = func.GetStudioEmailAdress(Convert.ToInt32(ddlFrom.SelectedItem.Value));
                sMsg = func.SendEmail(EmailCredentials[0], EmailCredentials[1], txtTo.Text.Trim(), txtSubject.Text.Trim(), txtMessage.Text, txtBCC.Text.Trim(), txtCC.Text.Trim());                
                string sSuc = "0";
                if (sMsg == "Success")
                {
                    lblMsgModal.Text = "Your mail has been sent.";
                    sSuc = "1";
                    
                    string sSentTo = txtTo.Text.Trim();
                    if (sSentTo != "")
                    {
                        if (txtCC.Text.Trim() != "") { sSentTo += ", " + txtCC.Text.Trim(); }
                        if (txtBCC.Text.Trim() != "") { sSentTo += ", " + txtBCC.Text.Trim(); }
                    }
                    else if (txtCC.Text.Trim() != "")
                    {
                        sSentTo = txtCC.Text.Trim() ;
                        if (sSentTo != "") { sSentTo += ", " + txtBCC.Text.Trim(); }
                    }
                    else
                    {
                        sSentTo = txtBCC.Text.Trim();
                    }
                    //aqui se manda una copia al correo del studio
                    string sBack = @"\";
                    string sSubject = "Email sent from phvsystem.com - " + txtSubject.Text.Trim();
                    string sMessage = "Email sent from phvsystem.com to the following email address(es): " + sSentTo  + sBack + sBack + txtMessage.Text;
                    sMsg = func.SendEmail(EmailCredentials[0], EmailCredentials[1], EmailCredentials[0], sSubject, sMessage, "", "");
                }
                else
                {
                    lblMsgModal.Text = sMsg;
                }

                sSQL = "Spd_BS_SaveCustomerMail " + Session["id_system"] + ",'" + txtTo.Text.Trim() + "','" + txtCC.Text.Trim() + "','" + txtBCC.Text.Trim();
                sSQL += "','" + EmailCredentials[0] + "','" + txtSubject.Text.Trim() + "','" + txtMessage.Xhtml.Replace("'", "~") + "'," + Session["id_user"] + "," + sSuc;
                sSQL += ",'" + ddlTemplate.SelectedItem.Text + "'";
                oConSQL = conn.SQLOpenConnection();
                conn.SQLExecCommand(oConSQL, sSQL);

                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected string  Validations()
        {
            string sReturn="";
            if (txtTo.Text.Trim()=="" & txtCC.Text.Trim() == "" & txtBCC.Text.Trim() == "")
            {
                sReturn = "This message must have at least one recipient.";
                return sReturn;
            }
            var EmailValidator = new EmailAddressAttribute();
            string sInvalidEmails = "";

            if (txtTo.Text.Trim() != "")
            {
                string[] arrayTo = txtTo.Text.Split(',');
                for(Int32 i=0; i< arrayTo.Length; i++)
                {   
                    if ( EmailValidator.IsValid(arrayTo[i].Trim()) == false)
                    {
                        sInvalidEmails += arrayTo[i] + ", ";
                    }
                }
            }

            if (sInvalidEmails != "")
            {
                sInvalidEmails = sInvalidEmails.Substring(0, sInvalidEmails.Length - 2);
                sReturn = "The following email account(s) are invalid: " + sInvalidEmails.Substring(0, sInvalidEmails.Length - 2);
                return sReturn;
            }

            if (txtCC.Text.Trim() != "")
            {
                string[] arrayCC = txtCC.Text.Split(',');
                for (Int32 i = 0; i < arrayCC.Length; i++)
                {
                    if (EmailValidator.IsValid(arrayCC[i].Trim()) == false)
                    {
                        sInvalidEmails += arrayCC[i] + ", ";
                    }
                }
            }

            if (sInvalidEmails != "")
            {
                sInvalidEmails = sInvalidEmails.Substring(0, sInvalidEmails.Length - 2);
                sReturn = "The following email account(s) are invalid: " + sInvalidEmails.Substring(0, sInvalidEmails.Length - 2);
                return sReturn;
            }

            if (txtBCC.Text.Trim() != "")
            {
                string[] arrayBCC = txtBCC.Text.Split(',');
                for (Int32 i = 0; i < arrayBCC.Length; i++)
                {
                    if (EmailValidator.IsValid(arrayBCC[i].Trim()) == false)
                    {
                        sInvalidEmails += arrayBCC[i] + ", ";
                    }
                }
            }

            if (sInvalidEmails != "")
            {
                sInvalidEmails = sInvalidEmails.Substring(0, sInvalidEmails.Length - 2);
                sReturn = "The following email account(s) are invalid: " + sInvalidEmails.Substring(0,sInvalidEmails.Length-2);
                return sReturn;
            }

            if (txtMessage.Text.Trim()=="")
            {
                sReturn = "Tere is no message to send.";
            }
            return sReturn;
        }
    }
}