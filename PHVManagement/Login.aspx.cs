using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using PHVSystem.App_Code;


namespace PHVSystem
{
    public partial class Login : System.Web.UI.Page
	{
        Conn conn = new Conn();
        SqlDataReader dr;
        SqlConnection oConSQL = new SqlConnection();
        Functions func = new Functions();
        string sSQL = "";
        protected void Page_Load(object sender, EventArgs e)
        {

            this.Form.DefaultButton=lnkLogin.UniqueID;

            //Session["id_user"] = 2;
            //Session["id_system"] = 1;
            HttpBrowserCapabilities bc = Request.Browser;
            Session["browser"] = bc.Browser.ToString();

            if (Session["id_user"]== null)
            {
                Session["id_user"] = 0;
            }
                if ((int)Session["id_user"] >0)
            {
                Response.Redirect("home");
            }
        }

       
        protected void cmdRecover_Click(object sender, EventArgs e)
        {
            try
            {
                Int32 id_user;
                string cNameUser;
                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_PassRecoverynew '" + txtEmail.Text + "'";
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                id_user = dr.GetInt32(0);
                cNameUser = dr.GetString(2);
                dr.Close();
                conn.SQLCloseConnection(oConSQL);

               if (id_user == 0)                {
                    lblMsgModal.Text = "Email address was not found";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }
                else
                {
                    string sMsg;
                    string[] Credentials = func.GetStudioEmailAdress(Convert.ToInt32(1));
                    string sStudioEmail = Credentials[0];
                    string sStudioEmailPassword = Credentials[1];
                    string sPass = Password();
                    string nl = System.Environment.NewLine;
                    String sBody = "<font color=#336699><b>You have request a password recovery </b> </font>";
                    sBody += nl + nl + "<br></br> <b>Password: " + sPass + "</b>";
                    sBody += nl + nl + "<br></br> <b>Please access to PHVSystem management and change it.</b>";
                    sBody += nl + nl + "<br></br> <b>Painting With a Twist!</b>";                    
                    sMsg = func.SendEmail(sStudioEmail, sStudioEmailPassword, txtEmail.Text, "E-mail Recovery", sBody,"","");
                    if (sMsg == "Success")
                    {
                        oConSQL = conn.SQLOpenConnection();
                        sSQL = "Spd_BS_SendPassByMailAllUsers '" + txtEmail.Text + "','" + sPass + "'";
                         conn.SQLExecCommand(oConSQL, sSQL);
                        conn.SQLCloseConnection(oConSQL);
                        txtEmail.Text = "";
                        lblMsgModal.Text = "Your password has been sent to you email account";
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    }
                    else
                    {
                        lblMsgModal.Text = sMsg;
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected string Password()
        {                      
            string[] char_array = new string[66];            
            char_array[0] = "0";
            char_array[1] = "1";
            char_array[2] = "2";
            char_array[3] = "3";
            char_array[4] = "4";
            char_array[5] = "5";
            char_array[6] = "6";
            char_array[7] = "7";
            char_array[8] = "8";
            char_array[9] = "9";
            char_array[10] = "A";
            char_array[11] = "B";
            char_array[12] = "C";
            char_array[13] = "D";
            char_array[14] = "E";
            char_array[15] = "F";
            char_array[16] = "G";
            char_array[17] = "H";
            char_array[19] = "I";
            char_array[20] = "J";
            char_array[21] = "K";
            char_array[22] = "L";
            char_array[23] = "M";
            char_array[24] = "N";
            char_array[25] = "O";
            char_array[26] = "P";
            char_array[27] = "Q";
            char_array[28] = "R";
            char_array[29] = "S";
            char_array[30] = "T";
            char_array[31] = "U";
            char_array[32] = "V";
            char_array[33] = "W";
            char_array[34] = "X";
            char_array[35] = "Y";
            char_array[36] = "Z";
            char_array[37] = "@";
            char_array[38] = "!";
            char_array[39] = "?";
            char_array[40] = "a";
            char_array[41] = "b";
            char_array[42] = "c";
            char_array[43] = "d";
            char_array[44] = "e";
            char_array[45] = "f";
            char_array[46] = "g";
            char_array[47] = "h";
            char_array[48] = "i";
            char_array[49] = "j";
            char_array[50] = "k";
            char_array[51] = "l";
            char_array[52] = "m";
            char_array[53] = "n";
            char_array[54] = "o";
            char_array[55] = "p";
            char_array[56] = "q";
            char_array[57] = "r";
            char_array[58] = "s";
            char_array[59] = "t";
            char_array[60] = "u";
            char_array[61] = "v";
            char_array[62] = "w";
            char_array[63] = "x";
            char_array[64] = "y";
            char_array[65] = "z";


            Random rnd = new Random();
            
            string Pass="";
            for (int i=0; i<=9; i++ )
            {
                int mIndex = rnd.Next(char_array.Length);
                Pass += char_array[mIndex];
            }

            return Pass;
        }

        protected void lnkLogin_Click(object sender, EventArgs e)
        {
            try
            {
                if (txtUserName.Value == "")
                {
                    lblMsgModal.Text = "Username required";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }

                if (txtPassword.Value == "")
                {
                    lblMsgModal.Text = "Password required";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                string sMessage = "";
                
                oConSQL = conn.SQLOpenConnection();
                sSQL = ("Spd_IdentifyUserNew '" + txtUserName.Value.Trim().Replace("'", "") + "','" + txtPassword.Value.Trim().Replace("'", "") + "'");
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                if (dr.GetInt32(0) > 0)
                {
                    Session["id_user"] = dr["id_user"];
                    Session["user"] = dr["cuser"];
                    Session["name_user"] = dr["cnameuser"];
                    Session["profile"] = dr["cprofile"];
                    Session["id_profile"] = dr["id_profile"];
                    Session["id_masteruser"] = dr["id_masteruser"];
                    Session["id_system"] = dr["id_system"];

                    Session["systemTitle"] = dr["SystemTitle"];
                    Session["id_user_artist"] = dr["id_user"];
                    Session["user_artist"] = dr["cuser"];
                    Session["name_user_artist"] = dr["cnameuser"];
                    Session["profile_artist"] = dr["cprofile"];
                    Session["id_Artist_checkin"] = dr["id_artist"];
                    Session["artist_mail"] = dr["mail"];
                    //Session["BonusForPrivateParty"] = dr["bBonusForPrivateParty"]; Se usa dentro del store que guarda las PP, pero se obtiene dentro del mismo store dependiendo del usuario firmado

                    Session["ViewEveryoneInfo"] = dr["bViewEveryoneInfo"];
                }
                else
                {
                    sMessage = dr.GetString(1);
                }
                dr.Close();

                if (sMessage == "")
                {
                    string Explorer = "", Version = "", SO = "", ip = "";
                    HttpBrowserCapabilities browser = Request.Browser;

                    SO = browser.Platform;
                    Explorer = browser.Browser;
                    Version = browser.Version;
                    ip = Request.UserHostAddress;

                    sSQL = ("Spd_SaveAccessToSystem " + Session["id_user"] + ",'" + ip + "','" + Explorer + "','" + Version + "','" + SO + "'");
                    //conn.SQLExecCommand(oConSQL, sSQL);
                }
                conn.SQLCloseConnection(oConSQL);

                if (sMessage == "")
                {
                    Response.Redirect("Home");
                }
                else
                {
                    lblMsgModal.Text = sMessage;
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