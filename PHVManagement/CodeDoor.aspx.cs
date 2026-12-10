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
    public partial class CodeDoor : System.Web.UI.Page
    {
        SqlConnection oConSQL;
        //SqlDataReader dr;
        Conn conn = new Conn();
        Functions func = new Functions();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void cmdPass_Click(object sender, EventArgs e)
        {        
            try
            {
                string sSQL = "";
                oConSQL = conn.SQLOpenConnection();
                SqlDataReader dr;
                sSQL = "Spd_VerifyPasswordById_User " + Session["id_user"] + ",'" + txtPassword.Text.Trim().Replace("'", "") + "'";
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                Int32 i = dr.GetInt32(0);
                dr.Close();                
                if(i == 0)
                {
                    conn.SQLCloseConnection(oConSQL);
                    lblMsgModal.Text = "Your password is incorrect!";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_message').modal('show');", true);
                }
                else
                {
                    sSQL = "Spd_GetCodeDoorById_User " + Session["id_user"];
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    dr.Read();                                      
                    if (Convert.ToString(dr["CodeDoor"])=="0")
                    {
                        lblCode.Text = "No code found";
                    }
                    else
                    {
                        lblCode.Text = Convert.ToString(dr["CodeDoor"]);
                    }
                    dr.Close();
                    conn.SQLCloseConnection(oConSQL);
                    Response.AppendHeader("REFRESH", "10;url=CodeDoor.aspx");
                    lblTime.Text = "Code Door will disappear in 10 seconds.";
                    PanelPass.Visible = false;
                    PanelCode.Visible = true;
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