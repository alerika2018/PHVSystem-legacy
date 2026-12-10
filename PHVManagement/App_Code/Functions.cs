using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Net;
using System.Net.Mail;
using System.Data.SqlClient;
using PHVSystem.App_Code;
using System.Data;
using System.IO;

namespace PHVSystem.App_Code
{

	public class Functions
	{
         Variables vars = new Variables();
        SqlConnection oConSQL;
        SqlDataReader dr;
        Conn conn = new Conn();
        //string sSQL;

        bool IsValidEmail(string email)
        {
            try
            {
                var addr = new MailAddress(email);
                return  addr.Address == email;
            }
            catch
            {
                return false;
            }
        }
        public string CheckConnection(SqlConnection oConSQL, string exceptionMsg)
        {
            string sReturn;

            if (oConSQL != null)
            {
                if (oConSQL.State == ConnectionState.Open)
                {
                    conn.SQLCloseConnection(oConSQL);
                }
            }
            if (oConSQL == null)
            {
                sReturn = "Please check your internet connection";
            }
            else
            {
                sReturn = exceptionMsg;
            }
            return sReturn;
        }
        public string SendEmail(string FromMailAddress,string sPassword, string ToMailAddress, string sSubject, string htmlBodyString,string sBCC, string sCC  )
        {
            try
            {
                MailMessage message = new MailMessage();
                SmtpClient smtp = new SmtpClient();
                message.From = new MailAddress(FromMailAddress);
                if (ToMailAddress != "")
                {
                    string[] To = ToMailAddress.Split(',');
                    foreach (string sTo in To)
                    {
                        message.To.Add(new MailAddress(sTo));
                    }
                }
                if (sCC != "")
                {
                    string[] ToCC = sCC.Split(',');
                    foreach (string ToEmailCC in ToCC)
                    {
                        message.CC.Add(new MailAddress(ToEmailCC));
                    }
                }
                if (sBCC != "")
                {
                    string[] ToBCC = sBCC.Split(',');
                    foreach (string ToEmail in ToBCC)
                    {
                        message.Bcc.Add(new MailAddress(ToEmail));
                    }
                }                
                message.Subject = sSubject;
                message.IsBodyHtml = true; //to make message body as html  
                message.Body = htmlBodyString;

                //lines only for goddady pero ya se le pasaron por el web config
                //smtp.Port = 25;
                //smtp.Host = "relay-hosting.secureserver.net";
                smtp.EnableSsl = false;
                //***********************
                //smtp.Port = 587;
                //smtp.Host = "smtp.gmail.com"; //for gmail host  
                //smtp.EnableSsl = true;
                //smtp.UseDefaultCredentials = false;
                //smtp.Credentials = new NetworkCredential(FromMailAddress, sPassword);
                //smtp.DeliveryMethod = SmtpDeliveryMethod.Network;
                smtp.Send(message);
                message.Dispose();
                return  "Success";
            }
            catch (Exception ex)
            {
                return ex.Message;
            }
        }

        public string SendEmailWithAttachments(string FromMailAddress, string sPassword, string ToMailAddress, string sSubject, string htmlBodyString, string sBCC, string sAttachments )
        {
            try
            {
                MailMessage message = new MailMessage();
                SmtpClient smtp = new SmtpClient();
                message.From = new MailAddress(FromMailAddress);
                if (ToMailAddress != "")
                {
                    string[] To = ToMailAddress.Split(',');
                    foreach(string sTo in To)
                    {
                        message.To.Add(new MailAddress(sTo));
                    }                    
                }
                if (sBCC != "")
                {
                    string[] ToBCC = sBCC.Split(',');
                    foreach (string ToEmail in ToBCC)
                    {
                        message.Bcc.Add(new MailAddress(ToEmail));
                    }
                }
                if (sAttachments != "")
                {
                    string[] sAttachsToSend = sAttachments.Split(',');
                    foreach(string sFile in sAttachsToSend)
                    {
                        message.Attachments.Add(new System.Net.Mail.Attachment(sFile));
                    }                    
                }
                message.Subject = sSubject;
                message.IsBodyHtml = true; //to make message body as html  
                message.Body = htmlBodyString;
                //lines only for goddady pero ya se le pasaron por el web config
                //smtp.Port = 25;
                //smtp.Host = "relay-hosting.secureserver.net";
                smtp.EnableSsl = false;
                //***********************
                //las siguientes tres lineas se usan en forma local
                //smtp.Port = 587;
                //smtp.Host = "smtp.gmail.com"; //for gmail host 
                //smtp.EnableSsl = true;
                //smtp.UseDefaultCredentials = false;
                //smtp.Credentials = new NetworkCredential(FromMailAddress, sPassword);
                //smtp.DeliveryMethod = SmtpDeliveryMethod.Network;
                smtp.Send(message);
                message.Dispose();
                if (sAttachments != "")
                {
                    //Delete files
                    string[] sAttachsToSend = sAttachments.Split(';');
                    foreach (string sFile in sAttachsToSend)
                    {
                        if (File.Exists(sFile))
                        {
                            File.Delete(sFile);
                        }                        
                    }
                }
                    return "Success";
            }
            catch (Exception ex)
            {
                return ex.Message;
            }
        }

        public string SendPayrollNotificationEmailWithAttach(string sArtistsName, string ToArtistMailAddress, string sSubject, string htmlBodyString, string sBCC,string sFile, Int32 id_system)
        {
            try
            {
                MailMessage message = new MailMessage();
                SmtpClient smtp = new SmtpClient();
                string[] sEmailPass = new string[2];
                sEmailPass = GetArtistStudioEmail(sArtistsName, id_system);
                message.From = new MailAddress(sEmailPass[0]);
                message.To.Add(new MailAddress(ToArtistMailAddress));
                //message.To.Add(new MailAddress("alerika@hotmail.com"));
                if (sBCC != "")
                {
                    message.Bcc.Add(new MailAddress(sBCC));
                }
                
                message.Attachments.Add(new System.Net.Mail.Attachment(sFile));
                message.Subject = sSubject;
                message.IsBodyHtml = true; //to make message body as html  
                message.Body = htmlBodyString;
                //lines only for goddady pero ya se le pasaron por el web config
                //smtp.Port = 25;
                //smtp.Host = "relay-hosting.secureserver.net";
                smtp.EnableSsl = false;
                //***********************
                //las siguientes tres lineas se usan en forma local
                //smtp.Port = 587;
                //smtp.Host = "smtp.gmail.com"; //for gmail host 
                //smtp.EnableSsl = true;
                //smtp.UseDefaultCredentials = false;
                //string sMailEnvio = sEmailPass[0];
                //string sPassEnvio = sEmailPass[1];
                //smtp.Credentials = new NetworkCredential(sMailEnvio, sPassEnvio);
                //smtp.DeliveryMethod = SmtpDeliveryMethod.Network;
                smtp.Send(message);
                return "Success";
            }
            catch (Exception ex)
            {
                return ex.Message;
            }
        }

        public string SendOffSitePPEmail(Int32 id_studio_from, string sEmailTo, string sSubject, string htmlBodyString, string sBCC, string sFile1, string sFile2)
        {
            try
            {
                string[] Credentials = GetStudioEmailAdress(Convert.ToInt32(id_studio_from));
                string sStudioEmail = Credentials[0];
                string sStudioEmailPassword = Credentials[1];

                MailMessage message = new MailMessage();
                SmtpClient smtp = new SmtpClient();
                
                message.From = new MailAddress(sStudioEmail);
                message.To.Add(new MailAddress(sEmailTo));                
                if (sBCC != "")
                {
                    message.Bcc.Add(new MailAddress(sBCC));
                }

                message.Attachments.Add(new System.Net.Mail.Attachment(sFile1));
                message.Attachments.Add(new System.Net.Mail.Attachment(sFile2));
                message.Subject = sSubject;
                message.IsBodyHtml = true; //to make message body as html  
                message.Body = htmlBodyString;
                //lines only for goddady pero ya se le pasaron por el web config
                //smtp.Port = 25;
                //smtp.Host = "relay-hosting.secureserver.net";
                smtp.EnableSsl = false;
                //***********************
                //las siguientes tres lineas se usan en forma local
                //smtp.Port = 587;
                //smtp.Host = "smtp.gmail.com"; //for gmail host  
                //smtp.EnableSsl = true;
                //smtp.UseDefaultCredentials = false;                
                //smtp.Credentials = new NetworkCredential(sStudioEmail, sStudioEmailPassword);
                //smtp.DeliveryMethod = SmtpDeliveryMethod.Network;
                smtp.Send(message);
                message.Dispose();
                return "Success";
            }
            catch (Exception ex)
            {
                return ex.Message;
            }
        }

        public string[] GetArtistStudioEmail(string sNameArtist, Int32 id_system)
        {
            string[] sEmailPass = new string[2];

            try
            {
                string sStudioEmail = "";
                string sStudioEmailPassword = "";
                string sSQL = "";
                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_GetArtist_StudioMailAndPassword '" + sNameArtist + "'," + Convert.ToString(id_system);
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                sStudioEmail = Convert.ToString(dr["cmail"]);
                sStudioEmailPassword = Convert.ToString(dr["cmailpassword"]);
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
                sEmailPass[0] = sStudioEmail;
                sEmailPass[1] = sStudioEmailPassword;
                return sEmailPass; ;
            }
            catch(Exception ex)
            {

                if (oConSQL.State == ConnectionState.Open)
                {
                    conn.SQLCloseConnection(oConSQL);
                }
                sEmailPass[0] = ex.Message;
                sEmailPass[1] = "";
                return sEmailPass;
            }           
        }

        public string[] GetStudioEmailAdress(Int32 id_Studio)
        {
            string[] Credential = new string[2];
            string sStudioEmail = "";
            string sStudioEmailPassword = "";
            string sSQL = "";
            oConSQL = conn.SQLOpenConnection();
            sSQL = "Spd_BS_GetStudioMailAndPassword " + Convert.ToString(id_Studio);
            dr = conn.SQLOpenRd(oConSQL, sSQL);
            dr.Read();
            sStudioEmail = Convert.ToString(dr["cmail"]);
            sStudioEmailPassword = Convert.ToString(dr["cmailpassword"]);
            dr.Close();
            conn.SQLCloseConnection(oConSQL);
            Credential[0] = sStudioEmail;
            Credential[1] = sStudioEmailPassword;
            return Credential;
        }

        public string GetArtistEmailAddress(Int32 id_artist)
        {
            string sSQL = "";
            string sArtistEmail = "";
            oConSQL = conn.SQLOpenConnection();
            sSQL = "Spd_BS_GetArtistMail " + Convert.ToString(id_artist);
            dr = conn.SQLOpenRd(oConSQL, sSQL);
            dr.Read();
            sArtistEmail = Convert.ToString(dr["cmail"]);
            dr.Close();
            //sArtistEmail = "alerika@hotmail.com";
            conn.SQLCloseConnection(oConSQL);
            return sArtistEmail;
        }

        public string[] GetStudioEmailPasswordAddressDefault(Int32 id_system)
        {
            string[] Credential = new string[2];
            string sStudioEmail = "";
            string sStudioEmailPassword = "";
            string sSQL = "";
            oConSQL = conn.SQLOpenConnection();
            sSQL = "Spd_BS_GetStudioEmailAddressDefault " + Convert.ToString(id_system);
            dr = conn.SQLOpenRd(oConSQL, sSQL);
            dr.Read();
            sStudioEmail = Convert.ToString(dr["cmail"]);
            sStudioEmailPassword = Convert.ToString(dr["cmailpassword"]);
            dr.Close();
            conn.SQLCloseConnection(oConSQL);
            Credential[0] = sStudioEmail;
            Credential[1] = sStudioEmailPassword;
            return Credential;
        }

    }
}