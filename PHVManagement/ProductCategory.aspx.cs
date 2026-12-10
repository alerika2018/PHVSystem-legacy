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
    public partial class ProductCategory : System.Web.UI.Page
    {
        Conn conn = new Conn();
        SqlConnection oConSQL;
        string sSQL;
        SqlDataReader dr;
        Functions func = new Functions(); 
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            CleanFields();

            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);

            lblMsgNew_Edit.Text = "Edit Category";
            HiddenField hdnId = (GridViewCategories.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnId") as HiddenField);
            TextBox txtCategory = (GridViewCategories.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("txtCategory") as TextBox);
            CheckBox chkEnabled = (GridViewCategories.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("chkEnabled") as CheckBox);

            lblIdEdit.Text = hdnId.Value;
            txtCategoryEdit.Text = txtCategory.Text;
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
            lblMsgNew_Edit.Text = "New Category";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_New_Edit').modal('show');", true);
        }

        protected void cmdConfirmDelete_Click(object sender, EventArgs e)
        {
            try
            {                
                string result;
                HiddenField hdnId = (GridViewCategories.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnId") as HiddenField);
                sSQL = "Spd_BS_DeleteProductCategory " + Convert.ToString(hdnId.Value) + "," + Convert.ToString(Session["id_system"]);
                oConSQL = conn.SQLOpenConnection();
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                result = dr.GetString(0);
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
                SqlDataSourceCategories.DataBind();
                GridViewCategories.DataBind();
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

                if (lblMsgNew_Edit.Text == "New Category")
                {
                    sSQL = "Spd_BS_SaveProductCategory 0,'" + txtCategoryEdit.Text.Trim().Replace("'", "") + "'," + Convert.ToString(iEnabled) + "," + Convert.ToString(Session["id_system"]);
                }
                if (lblMsgNew_Edit.Text == "Edit Category")
                {
                    sSQL = "Spd_BS_SaveProductCategory " + lblIdEdit.Text + ",'" + txtCategoryEdit.Text.Trim().Replace("'", "") + "'," + Convert.ToString(iEnabled) + "," + Convert.ToString(Session["id_system"]);
                }

                Int32 iResult;
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                iResult = dr.GetInt32(0);
                dr.Close();
                conn.SQLCloseConnection(oConSQL);

                if (lblMsgNew_Edit.Text == "New Category")
                {
                    if (iResult == 1)
                    {
                        lblSaveMsg.Text = "Category saved";
                        btnSave.Enabled = false;
                    }
                }
                if (lblMsgNew_Edit.Text == "Edit Category")
                {
                    if (iResult == 1)
                    {
                        lblSaveMsg.Text = "Category updated";
                        btnSave.Enabled = false;
                    }
                }
                if (iResult == 0)
                {
                    lblSaveMsg.Text = "The Category name already exist in database";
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
            Response.Redirect("ProductCategory");
        }
        protected void CleanFields()
        {
            lblIdEdit.Text = "";
            txtCategoryEdit.Text = "";
            chkEnabledEdit.Checked = false;
        }
        protected void GridViewCategories_RowCommand(object sender, GridViewCommandEventArgs e)
        {

        }

        protected void cmdDelete_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);

            TextBox txtCategory = (GridViewCategories.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("txtCategory") as TextBox);
            Label lblProducts = (GridViewCategories.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblProducts") as Label);            

            if (Convert.ToInt32(lblProducts.Text)> 0)
            {
                lblMsgModal.Text = "Can not delete a category with linked products.";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
            else
            {
                lblDeleteMsg.Text = "You are going to delete the category " + Convert.ToString(txtCategory.Text) + ", do you want to continue?";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_change').modal('show');", true);
            }
        }
    }
}