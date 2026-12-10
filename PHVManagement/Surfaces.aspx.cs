using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using PHVSystem.App_Code;
using System.Globalization;
namespace PHVManagement
{
    public partial class Surfaces : System.Web.UI.Page
    {
        Functions func = new Functions();
        Conn conn = new Conn();
        
        SqlConnection oConSQL;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                CheckDeleteButtons();
            }
        }

        private void CheckDeleteButtons()
        {
            foreach (GridViewRow row in GridViewSurfaces.Rows)
            {
                Button cmdDelete = row.FindControl("cmdDelete") as Button;
                if (Convert.ToInt32(row.Cells[1].Text) > 0 || Convert.ToInt32(row.Cells[2].Text) > 0)
                {
                    cmdDelete.Visible = false;
                }
                else { cmdDelete.Visible = true; }
            }
        }

        protected void cmdAddSurface_Click(object sender, EventArgs e)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Add').modal('show');", true);
        }

        protected void cmdNewSurface_Click(object sender, EventArgs e)
        {
            try
            {
                Boolean bExiste = false;
                if (txtSurface.Text.Trim() == "") { return; }

                foreach (GridViewRow row in GridViewSurfaces.Rows)
                {
                    Label lblSurface = row.FindControl("lblSurface") as Label;
                    if (lblSurface.Text == txtSurface.Text.Trim())
                    {
                        bExiste = true;
                        break;
                    }
                }
                if (bExiste)
                {
                    lblMsgModal.Text = "The surface already exists";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }
                else
                {
                    oConSQL = conn.SQLOpenConnection();
                    conn.SQLExecCommand(oConSQL, "Spd_BS_SaveNewSurface '" + txtSurface.Text.Trim() + "'");
                    oConSQL.Close();
                    SqlDataSourceSurfaces.DataBind();
                    GridViewSurfaces.DataBind();
                    txtSurface.Text="";
                    CheckDeleteButtons();
                    lblMsgModal.Text = "Surface saved";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void cmdDelete_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);            
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Delete').modal('show');", true);
        }

        protected void cmdConfirmDelete_Click(object sender, EventArgs e)
        {
            try
            {
                HiddenField hdnID = GridViewSurfaces.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnID") as HiddenField;
                oConSQL = conn.SQLOpenConnection();
                conn.SQLExecCommand(oConSQL, "Spd_BS_DeleteSurfaceFromCatalog " + hdnID.Value);
                oConSQL.Close();
                SqlDataSourceSurfaces.DataBind();
                GridViewSurfaces.DataBind();
                CheckDeleteButtons();
                txtSurface.Text = "";
                lblMsgModal.Text = "Surface deleted";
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