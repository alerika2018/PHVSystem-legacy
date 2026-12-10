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
    public partial class GeneralParameters : System.Web.UI.Page
    {
        SqlConnection oConSQL;
        string sSQL;
        SqlDataReader dr;
        Conn conn = new Conn();
        Functions func = new Functions();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                try
                {
                    oConSQL = conn.SQLOpenConnection();
                    sSQL = "Spd_BS_GetSystemParameters " + Session["id_system"];
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    while (dr.Read())
                    {
                        txtTitle.Value = dr.GetString(0);
                        txtEmailAccountsInventoryNotifications.Text = dr.GetString(1);
                    }
                    dr.Close();
                    conn.SQLCloseConnection(oConSQL);
                }
                catch (Exception ex)
                {
                    lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }
            }
        }

        protected string ValidateGridPasswords()
        {
            string sMsg = "";

            foreach (GridViewRow row in GridStores.Rows)
            {
                string sStudio = row.Cells[0].Text;
                TextBox txtPassword = row.FindControl("txtPassword") as TextBox;
                TextBox txtConfirmPassword = row.FindControl("txtConfirmPassword") as TextBox;
                if (txtPassword.Text.Trim() != "" || txtConfirmPassword.Text.Trim() != "")
                {
                    if (txtPassword.Text.Trim() != txtConfirmPassword.Text.Trim() )
                    {                        
                        sMsg = "Password and Confirmed Password for studio: " + sStudio + " can not be different";
                        return sMsg;
                    }                        
                }
            }
            return sMsg;
        }
        protected void cmdSave_Click(object sender, EventArgs e)
        {
            string sMsg = ValidateGridPasswords();
            string sSQL = "";
            if (sMsg != "")
            {
                lblMsgModal.Text = sMsg;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                return;
            }
            Boolean bUpdate = false;
            try
            {
                oConSQL = conn.SQLOpenConnection();
                if (txtTitle.Value != "")
                {
                    bUpdate = true;                    
                    SqlCommand sCommand = new SqlCommand();
                    sCommand.CommandText = "Spd_SaveSystemTitle";
                    sCommand.Parameters.Add(new SqlParameter("@Title", txtTitle.Value));
                    sCommand.Parameters.Add(new SqlParameter("@id_system", Session["id_system"]));
                    sCommand.CommandType = CommandType.StoredProcedure;
                    sCommand.Connection = oConSQL;
                    sCommand.ExecuteNonQuery();                    
                    Session["systemTitle"] = txtTitle.Value;
                }
                foreach (GridViewRow row in GridStores.Rows)
                {
                    string sStudio = row.Cells[0].Text;
                    string sMail = row.Cells[1].Text;
                    TextBox txtPassword = row.FindControl("txtPassword") as TextBox;
                    TextBox txtConfirmPassword = row.FindControl("txtConfirmPassword") as TextBox;
                    if (txtPassword.Text != "")
                    {
                        if (txtPassword.Text.Trim() == txtConfirmPassword.Text.Trim())
                        {
                            bUpdate = true;
                            oConSQL = conn.SQLOpenConnection();
                            sSQL = "Spd_BS_UpdatePasswordEmailStudio " + Session["id_system"] + ",'" + sStudio + "','" + sMail + "','" + txtPassword.Text.Trim() + "'";
                            conn.SQLExecCommand(oConSQL, sSQL);
                            conn.SQLCloseConnection(oConSQL);
                        }
                    }
                }
                if (txtEmailAccountsInventoryNotifications.Text.Trim() != "")
                {
                    sSQL = "Spd_BS_SaveSystemGeneralParameters " + Session["id_system"] + ",'" + txtEmailAccountsInventoryNotifications.Text.Trim() + "'";
                    conn.SQLExecCommand(oConSQL, sSQL);
                }
                conn.SQLCloseConnection(oConSQL);
                if (bUpdate == true)
                {
                    lblMsgModal.Text = "Information updated";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }

                //Response.Redirect("GeneralParameters");
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }

        }
    }
}