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
    public partial class ClientMailTemplates : System.Web.UI.Page
    {
        Conn conn = new Conn();
        SqlDataReader dr;
        SqlConnection oConSQL = new SqlConnection();
        Functions func = new Functions();
        string sSQL;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void ddlTemplates_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_GetContentfromClientTemplate " + ddlTemplates.SelectedItem.Value;
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                txtBody.Text = HttpContext.Current.Server.HtmlDecode(dr.GetString(1));
                txtSubject.Text = dr.GetString(0);
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                if (txtBody.Text.Trim() == "")
                {
                    lblMsgModal.Text = "Please provide text for template";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }

                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_UpdateContentfromClientTemplate " + ddlTemplates.SelectedItem.Value + ",'" + txtSubject.Text.Trim() + "','" + txtBody.Xhtml.Replace("'", "~") + "'";
                conn.SQLExecCommand(oConSQL, sSQL);
                conn.SQLCloseConnection(oConSQL);
                lblMsgModal.Text = "Template has been updated.";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
    }
}