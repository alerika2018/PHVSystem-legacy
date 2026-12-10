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
    
    public partial class ProductMeassures : System.Web.UI.Page
    {
        Conn conn = new Conn();
        SqlConnection oConSQL;
        string sSQL;
        Functions func = new Functions();
        SqlDataReader dr;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            CleanFields();

            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);

            lblMsgNew_Edit.Text = "Edit Meassure";
            HiddenField hdnId = (GridViewMeassures.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnId") as HiddenField);
            TextBox txtMeassure = (GridViewMeassures.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("txtMeassure") as TextBox);
            CheckBox chkEnabled = (GridViewMeassures.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("chkEnabled") as CheckBox);

            lblIdEdit.Text = hdnId.Value;
            txtMeassureEdit.Text = txtMeassure.Text;
            if (chkEnabled.Checked)
            {
                chkEnabledEdit.Checked = true;
            }
            else
            {
                chkEnabledEdit.Checked = false;
            }
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_New_Edit').modal('show');", true);
        }

        protected void btnNew_Click(object sender, EventArgs e)
        {
            CleanFields();
            lblMsgNew_Edit.Text = "New Meassure";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_New_Edit').modal('show');", true);
        }

        protected void cmdConfirmDelete_Click(object sender, EventArgs e)
        {
            try
            {                
                string result;
                HiddenField hdnId = (GridViewMeassures.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnId") as HiddenField);
                sSQL = "Spd_BS_DeleteProductMeassure " + Convert.ToString(hdnId.Value) + "," + Convert.ToString(Session["id_system"]);
                oConSQL = conn.SQLOpenConnection();
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                result = dr.GetString(0);
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
                SqlDataSourceMeassures.DataBind();
                GridViewMeassures.DataBind();
                //lblMsg.Text = result;
                //ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_message').modal('show');", true);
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
                oConSQL = conn.SQLOpenConnection();
                Int16 iEnabled = 0;
                if (chkEnabledEdit.Checked)
                {
                    iEnabled = 1;
                }

                if (lblMsgNew_Edit.Text == "New Meassure")
                {
                    sSQL = "Spd_BS_SaveProductMeassure 0,'" + txtMeassureEdit.Text.Trim().Replace("'", "") + "'," + Convert.ToString(iEnabled) + "," + Convert.ToString(Session["id_system"]);
                }
                if (lblMsgNew_Edit.Text == "Edit Meassure")
                {
                    sSQL = "Spd_BS_SaveProductMeassure " + lblIdEdit.Text + ",'" + txtMeassureEdit.Text.Trim().Replace("'", "") + "'," + Convert.ToString(iEnabled) + "," + Convert.ToString(Session["id_system"]);
                }

                SqlDataReader dr;
                Int32 iResult;
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                iResult = dr.GetInt32(0);
                dr.Close();
                conn.SQLCloseConnection(oConSQL);

                if (lblMsgNew_Edit.Text == "New Meassure")
                {
                    if (iResult == 1)
                    {
                        lblSaveMsg.Text = "Meassure saved";
                        btnSave.Enabled = false;
                    }
                }
                if (lblMsgNew_Edit.Text == "Edit Meassure")
                {
                    if (iResult == 1)
                    {
                        lblSaveMsg.Text = "Meassure updated";
                        btnSave.Enabled = false;
                    }
                }
                if (iResult == 0)
                {
                    lblSaveMsg.Text = "The Meassure name already exist in database";
                }
                CleanFields();
            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void btnCloseNewSave_Click(object sender, EventArgs e)
        {
            Response.Redirect("ProductMeassures");
        }
        protected void CleanFields()
        {
            lblIdEdit.Text = "";
            txtMeassureEdit.Text = "";
            chkEnabledEdit.Checked = false;
        }
        protected void cmdDelete_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);

            TextBox txtCategory = (GridViewMeassures.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("txtMeassure") as TextBox);
            Label lblProducts = (GridViewMeassures.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblProducts") as Label);

            if (Convert.ToInt32(lblProducts.Text) > 0)
            {
                lblMsgModal.Text = "Can not delete a meassure with linked products.";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_message').modal('show');", true);
            }
            else
            {
                lblDeleteMsg.Text = "You are going to delete the meassure " + Convert.ToString(txtCategory.Text) + ", do you want to continue?";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_change').modal('show');", true);
            }
        }
    }
}