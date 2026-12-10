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
    public partial class InactiveArtists : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void cmdActivate_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);

            Label lblId = (GridViewArtist.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblid") as Label);
            Label lblName = (GridViewArtist.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblName") as Label);
            hdn_id_artist.Value = lblId.Text;
            lblmsgStatic.Text = "";
            lblReactivateName.Text = "Do you want to reactivate the artist: " + lblName.Text + "?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Activate').modal('show');", true);
        }


        //protected void GridViewArtist_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        //{
            
        //}

        protected void btnReActivate_Click(object sender, EventArgs e)
        {
            try
            {
                Conn conn = new Conn();
                SqlConnection oConSQL;

                oConSQL = conn.SQLOpenConnection();
                string sSQL = "Spd_BS_ActivateArtist " + Convert.ToString(hdn_id_artist.Value);

                conn.SQLExecCommand(oConSQL, sSQL);              
                lblmsgStatic.Text = "Artist has been reactivated";
            }
            catch (Exception ex)
            {
                lblmsgStatic.Text = ex.Message;
            }
        }

        protected void btnClose_Click(object sender, EventArgs e)
        {
            Response.Redirect("InactiveArtists");
        }
    }
}