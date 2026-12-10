using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using PHVSystem.App_Code;
using System.Web.UI.HtmlControls;

namespace PHVManagement
{
    public partial class CProducts : System.Web.UI.Page
    {
        Conn conn = new Conn();
        SqlConnection oConSQL;
        string sSQL;
        Functions func = new Functions();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void cmdDelete_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            Label lblProduct = (Label)GridViewProducts.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblProduct");
            lblDeleteMsg.Text= "You're going to delete the product: " + lblProduct.Text + ", do your want to continue?";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_change').modal('show');", true);
        }

        protected void cmdConfirmDelete_Click(object sender, EventArgs e)
        {
            try
            {
                GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
                hdnRow.Value = Convert.ToString(Row.RowIndex);                
                HiddenField hdnID = (HiddenField)GridViewProducts.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnID");
                Label lblProduct = (Label)GridViewProducts.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblProduct");
                int iValue = 0;
                SqlDataReader dr;
                oConSQL = conn.SQLOpenConnection();
                sSQL = "Spd_DeleteProduct " + hdnID.Value;
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                iValue = dr.GetInt16(0);
                dr.Close();
                conn.SQLCloseConnection(oConSQL);
                if (iValue == 0)
                {
                    lblMsgModal.Text = "Can not delete the product " + lblProduct.Text + " because it has inventory items associated";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }
                else
                {
                    SqlDataSourceProductos.DataBind();
                    GridViewProducts.DataBind();
                }
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            lblmsgStatic.Text = "";
            CleanFields();

            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);

            HiddenField hdnID = (HiddenField)GridViewProducts.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnID");

            lblId.Value = hdnID.Value;
            Label lblProduct = (Label)GridViewProducts.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("lblProduct");
            txtProductNew.Value = lblProduct.Text;
            ddlCategory.SelectedIndex = ddlCategory.Items.IndexOf(ddlCategory.Items.FindByText(Convert.ToString(GridViewProducts.Rows[Convert.ToInt32(hdnRow.Value)].Cells[2].Text)));
            ddlSupplier.SelectedIndex = ddlSupplier.Items.IndexOf(ddlSupplier.Items.FindByText(Convert.ToString(GridViewProducts.Rows[Convert.ToInt32(hdnRow.Value)].Cells[3].Text)));
            ddlMeassure.SelectedIndex = ddlMeassure.Items.IndexOf(ddlMeassure.Items.FindByText(Convert.ToString(GridViewProducts.Rows[Convert.ToInt32(hdnRow.Value)].Cells[4].Text)));
            txtCC.Text = (GridViewProducts.Rows[Convert.ToInt32(hdnRow.Value)].Cells[5].Text);
            txtMinStock.Text = (GridViewProducts.Rows[Convert.ToInt32(hdnRow.Value)].Cells[6].Text);
           CheckBox chkEnabledFind = (GridViewProducts.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("chkEnabled") as CheckBox);
            HiddenField hdnid_surface = (HiddenField)GridViewProducts.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("hdnid_surface");
            ddlSurface.SelectedIndex = ddlSurface.Items.IndexOf(ddlSurface.Items.FindByValue(Convert.ToString(hdnid_surface.Value)));            
            if (chkEnabledFind.Checked)
            {
                chkEnabled.Checked = true;
            }
            else
            {
                chkEnabled.Checked = false;
            }

            lblEditSaveTitle.Text = "Edit product";

            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_edit_new').modal('show');", true);

        }

        protected void CleanFields()
        {
            txtProductNew.Value = "";
            ddlCategory.SelectedIndex = ddlCategory.Items.IndexOf(ddlCategory.Items.FindByValue(Convert.ToString("")));
            ddlSupplier.SelectedIndex = ddlSupplier.Items.IndexOf(ddlSupplier.Items.FindByValue(Convert.ToString("")));
            ddlMeassure.SelectedIndex = ddlMeassure.Items.IndexOf(ddlMeassure.Items.FindByValue(Convert.ToString("")));
            ddlSurface.SelectedIndex = ddlSurface.Items.IndexOf(ddlSurface.Items.FindByValue(Convert.ToString("")));
            txtCC.Text="";
            txtMinStock.Text = "";
            chkEnabled.Checked = false;
            FileUpload1.Attributes.Clear();
            lblId.Value = "";
        }
        protected void btnNew_Click(object sender, EventArgs e)
        {
            lblmsgStatic.Text = "";
            CleanFields();
            lblEditSaveTitle.Text = "New Product";
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_edit_new').modal('show');", true);
        }

        protected void imgProduct_Click(object sender, ImageClickEventArgs e)
        {
            GridViewRow Row = ((ImageButton)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);

            ImageButton cmdImg = (GridViewProducts.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("imgProduct") as ImageButton);
            string sURL = cmdImg.ImageUrl;

            Image1.ImageUrl = sURL;
 //dispara el mdal para mostrar cada pintura mas grande
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_product').modal('show');", true);
        }
           
        protected void GridViewProducts_RowCommand(object sender, GridViewCommandEventArgs e)
        {          
        }

        protected void btnSave_Click(object sender,EventArgs e)
        {
            try
            {
                oConSQL = conn.SQLOpenConnection();
                SqlDataReader dr;

                if (lblEditSaveTitle.Text == "New Product")
                {
                    sSQL = "Spd_BS_SaveProduct 0,";
                }
                if (lblEditSaveTitle.Text == "Edit product")
                {
                    sSQL = "Spd_BS_SaveProduct " + lblId.Value + ",";
                }
                string i = "0";
                string sURLImage = "";
                string sMsg = "";
                string sBack = @"\";
                if (chkEnabled.Checked == true)
                {
                    i = "1";
                }
                if (FileUpload1.HasFile)
                {
                    sURLImage = "~/InventoryImages/" + FileUpload1.FileName.ToString().ToLower();
                }

                sSQL += "'" + txtProductNew.Value.Replace("'", "") + "'," + ddlCategory.SelectedItem.Value + "," + ddlSupplier.SelectedItem.Value + "," + ddlMeassure.SelectedItem.Value + ",";
                sSQL += Convert.ToString(txtCC.Text) + "," + Convert.ToString(txtMinStock.Text) + "," + i + ",'" + sURLImage + "'," + Session["id_system"] + "," + ddlSurface.SelectedItem.Value;
                dr = conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                sMsg = dr.GetString(0);
                dr.Close();
                conn.SQLCloseConnection(oConSQL);

                lblmsgStatic.Text = sMsg;
                //lblMsgPage.Text = sMsg;

                if (sMsg == "The new product has been saved." || sMsg == "The product has been updated.")
                {
                    if (FileUpload1.HasFile)
                    {
                        FileUpload1.SaveAs(Server.MapPath("InventoryImages" + sBack + FileUpload1.FileName.ToString()));
                    }
                    SqlDataSourceProductos.DataBind();
                    GridViewProducts.DataBind();
                    CleanFields();

                    

                    lblMsgModal.Text = sMsg;
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                }
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                lblmsgStatic.Text = ex.Message;    
            }
        }

        protected void btnCloseNewSave_Click(object sender, EventArgs e)
        {
            if (lblmsgStatic.Text == "Information Saved")
            {
                Response.Redirect("CProducts");
            }
            else
            {
                ScriptManager.RegisterStartupScript(this.Page, this.Page.GetType(), "Pop", "$('#modal_edit_new').modal('hide');", true);            
            }
        }

        protected void image_Click(object sender, EventArgs e)
        {

            GridViewRow Row = ((HtmlControl)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            Image imgPic = (GridViewProducts.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("imgPic") as Image);
            Image1.ImageUrl = imgPic.ImageUrl;
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_product').modal('show');", true);
        }

        protected void ddlCategories_SelectedIndexChanged(object sender, EventArgs e)
        {
            SqlDataSourceProductos.DataBind();
            GridViewProducts.DataBind();
        }
    }
}