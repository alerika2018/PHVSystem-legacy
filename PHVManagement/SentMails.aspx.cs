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
    public partial class SentMails : System.Web.UI.Page
    {
      Conn conn = new Conn();
            SqlDataReader dr;
            SqlConnection oConSQL = new SqlConnection();
            Functions func = new Functions();
        protected void cmdImg_Click(object sender, ImageClickEventArgs e)
        {
            
            try
            {
                GridViewRow Row = ((ImageButton)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);
                HiddenField hdnID = GridViewMails.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnID") as HiddenField;
                string sSQL = "Spd_GetEmployeeMailContent " + hdnID.Value;
                oConSQL = conn.SQLOpenConnection();
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                txtMessage.Text = HttpContext.Current.Server.HtmlDecode(dr.GetString(0)); 
                dr.Close();
                conn.SQLCloseConnection(oConSQL);

                
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Mail').modal('show');", true);
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void cmdImgForward_Click(object sender, ImageClickEventArgs e)
        {
            try
            {
                GridViewRow Row = ((ImageButton)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);
                HiddenField hdnID = GridViewMails.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnID") as HiddenField;
                string sSQL = "Spd_GetEmployeeMailContent " + hdnID.Value;
                oConSQL = conn.SQLOpenConnection();
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                Session["Content"] = HttpContext.Current.Server.HtmlDecode(dr.GetString(0));
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
                Response.Redirect("Mails");
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
    }
}