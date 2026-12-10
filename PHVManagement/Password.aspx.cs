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
    public partial class Password : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void cmdSave_Click(object sender, EventArgs e)
        {
            
            SqlDataReader dr;
            SqlConnection oConSQL;
            Conn conn = new Conn();
            oConSQL = conn.SQLOpenConnection();
            Functions func = new Functions();
            try
            {
                if (txtNewPassword.Text.Trim() != txtConfirm.Text.Trim())
                {
                        lblMsgModal.Text = "New Password must match Confirm Password";
                        ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                        return;
                }                           
                
                string sSQL = "Spd_UpdatePasswordAllUsers " + Session["id_user"] + ",'" + txtPassword.Text.Replace("'", "") + "','" + txtNewPassword.Text.Replace("'", "") + "'";
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                lblMsgModal.Text = dr.GetString(0);                
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
                txtConfirm.Text = "";
                txtNewPassword.Text = "";
                txtPassword.Text = "";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);                
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            
        }
    }
}