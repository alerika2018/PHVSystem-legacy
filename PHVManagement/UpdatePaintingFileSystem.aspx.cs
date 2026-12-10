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
    public partial class UpdatePaintingFileSystem : System.Web.UI.Page
    {
        SqlConnection oConSQL;
        Conn conn = new Conn();
        Functions func = new Functions();
        SqlDataReader dr;
        string sSQL;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void ddlPainting_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                DropDownList ddlPainting = DetailsViewUp.FindControl("ddlPainting") as DropDownList;
                Image img = DetailsViewUp.FindControl("img") as Image;
                if (ddlPainting.SelectedItem.Value == "0")
                {
                    lblMsgModal.Text = "Select a new painting";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }
                oConSQL= conn.SQLOpenConnection();                
                sSQL = "Spd_GetPaintingURLbyID " + ddlPainting.SelectedItem.Value;
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                while (dr.Read())
                {
                    img.ImageUrl = dr.GetString(0);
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

        protected void cmdCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("ReviewFileSystem");
        }

        protected void cmdUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                DropDownList ddlPainting = DetailsViewUp.FindControl("ddlPainting") as DropDownList;
                HiddenField hdn_id_Locations = DetailsViewUp.FindControl("hdn_id_Locations") as HiddenField;
                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_UpdateLocationPainting_Painting_byNumber " + hdn_id_Locations.Value + "," + ddlPainting.SelectedItem.Value;
                conn.SQLExecCommand(oConSQL, sSQL);                
                conn.SQLCloseConnection(oConSQL);
                lblMsgModal.Text = "Painting has been updated";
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