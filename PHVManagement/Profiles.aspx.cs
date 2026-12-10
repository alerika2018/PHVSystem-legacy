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
    public partial class Profiles : System.Web.UI.Page
    {
        SqlConnection oConSQL;
        SqlDataReader dr;
        Conn conn = new Conn();
        string sSQL;
        Functions func = new Functions();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                CheckDelButtons();
            }
        }

        protected void ReloadGrid()
        {
            SqlDataSourceProfiles.DataBind();
            GridViewProfiles.DataBind();
            CheckDelButtons();
        }
        protected void CheckDelButtons()
        {
            foreach (GridViewRow row in GridViewProfiles.Rows)
            {
                Label lblUsers = row.FindControl("lblUsers") as Label;
                Button cmdDelete = row.FindControl("cmdDelete") as Button;
                if (Convert.ToInt32(lblUsers.Text) > 0)
                {
                    cmdDelete.Enabled = false;
                }
                else
                {
                    cmdDelete.Enabled = true;
                }
            }
        }
        protected void cmdDelete_Click(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                Label lblidProfile = Row.FindControl("lblidProfile") as Label;
                Label lblUsers = Row.FindControl("lblUsers") as Label;

                if (Convert.ToInt32(lblUsers.Text) > 0)
                {
                    lblMsgModal.Text = "This profile can not be delete because it has users associated";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }

                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_BS_DeleteProfile " + lblidProfile.Text;
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                Int32 i = dr.GetInt32(0);
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
                if (i == 1)
                {
                    lblMsgModal.Text = "Profile deleted";
                    ReloadGrid();
                }
                else
                {
                    lblMsgModal.Text = "Profile could not be deleted";
                }

                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch (Exception ex)
            {
                if (oConSQL.State == ConnectionState.Open)
                {
                    conn.SQLCloseConnection(oConSQL);
                }
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void CleanControls()
        {
            lblEditIdProfile.Text = "";
            txtProfile.Text = "";
            lblEditUsers.Text = "";
            lblmsgStatic.Text = "";
            chkEditEnabled.Enabled = true;
            chkEditEnabled.Checked = false;
        }
        protected void cmdSaveNew_Click(object sender, EventArgs e)
        {
            CleanControls();
            lblModalTitle.Text = "New Profile";
            lblEditUsers.Text = "0";
            lblEditIdProfile.Text = "0";
            panelUsers.Visible = false;
           ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_NewProfile').modal('show');", true);
        }

        protected void cmdEdit_Click(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);

                Label lblidProfile = Row.FindControl("lblidProfile") as Label;
                Label lblProfile = Row.FindControl("lblProfile") as Label;
                Label lblUsers = Row.FindControl("lblUsers") as Label;
                CheckBox chkEnabled = Row.FindControl("chkEnabled") as CheckBox;

                lblEditUsers.Text = lblUsers.Text;
                lblEditIdProfile.Text = lblidProfile.Text;
                txtProfile.Text = lblProfile.Text;
                if (chkEnabled.Checked)
                {
                    chkEditEnabled.Checked = true;
                }
                else
                {
                    chkEditEnabled.Checked = false;
                }

                if (Convert.ToInt32(lblUsers.Text) > 0)
                {
                    chkEditEnabled.Enabled = false;
                }
                else
                {
                    chkEditEnabled.Enabled = true;
                }

                panelUsers.Visible = true;
                lblModalTitle.Text = "Edit Profile";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_NewProfile').modal('show');", true);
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
                string sEnabled = "0";
                if (chkEditEnabled.Checked)
                {
                    sEnabled = "1";
                }
                oConSQL = conn.SQLOpenConnection();
                if (lblModalTitle.Text == "New Profile")
                {   
                    sSQL = "Spd_BS_SaveNewProfile '" + txtProfile.Text.Trim().Replace("'","") + "'," + sEnabled + "," + Session["id_system"] ;
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    dr.Read();
                    Int32 i = dr.GetInt32(0);                                        
                    if (i == 1)
                    {
                        lblMsgModal.Text = "Profile saved";
                        ReloadGrid();
                    }
                    else
                    {
                        lblMsgModal.Text = "Profile could not be saved";
                    }                    
                }
                if (lblModalTitle.Text == "Edit Profile")
                {
                    sSQL = "Spd_BS_UpdateProfile " + lblEditIdProfile.Text + ",'" + txtProfile.Text.Trim().Replace("'", "") + "'," + sEnabled + "," ;
                    dr = conn.SQLOpenRd(oConSQL, sSQL);
                    dr.Read();
                    Int32 i = dr.GetInt32(0);
                    if (i == 1)
                    {
                        lblMsgModal.Text = "Profile updated";
                        ReloadGrid();
                    }
                    else
                    {
                        lblMsgModal.Text = "Profile could not be updated";
                    }
                }
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void txtProfile_TextChanged(object sender, EventArgs e)
        {
            try
            {
                if (txtProfile.Text.Trim() == "")
                {
                    lblmsgStatic.Text = "";
                    return;
                }
                if (lblModalTitle.Text == "New Profile")
                {
                    sSQL = "Spd_BS_CheckProfileName 0,'" + txtProfile.Text.Trim().Replace("'", "") + "'," + Session["id_system"];
                }
                else
                {
                    sSQL = "Spd_BS_CheckProfileName " + lblEditIdProfile.Text + ",'" + txtProfile.Text.Trim().Replace("'", "") + "'," + Session["id_system"];
                }
                oConSQL = conn.SQLOpenConnection();
                dr = conn.SQLOpenRd( oConSQL, sSQL);
                dr.Read();
                lblmsgStatic.Text = dr.GetString(0);
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void btnClose_Click(object sender, EventArgs e)
        {
            ScriptManager.RegisterStartupScript(this.Page, this.Page.GetType(), "Pop", "$('#modal_NewProfile').modal('hide');", true);
        }
    }
}