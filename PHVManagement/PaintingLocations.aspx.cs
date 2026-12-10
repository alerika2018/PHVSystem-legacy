using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
namespace PHVManagement
{
    public partial class PaintingLocations : System.Web.UI.Page
    {
        

        protected void img_Click(object sender, EventArgs e)
        {

            GridViewRow Row = ((HtmlControl)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            Image img = (GridViewPaintings.Rows[Convert.ToInt32(hdnRow.Value)].FindControl("img") as Image);
            Image1.ImageUrl = img.ImageUrl;
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_painting').modal('show');", true);
        }

        protected void lnkSearch_Click(object sender, EventArgs e)
        {
            if (txtNumber.Text == "")
            {
                lblNumber.Text = ".";
            }
            else
            {
                Int32 parsedValue;
                if (!int.TryParse(txtNumber.Text, out parsedValue))
                {
                    lblMsgModal.Text = "Insert a valid number";
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
                    return;
                }
                else
                {
                    lblNumber.Text = txtNumber.Text.Trim();
                }
            }

            if (txtPainting.Text.Trim() == "")
            {
                lblName.Text = ".";
            }
            else
            {
                lblName.Text = txtPainting.Text.Trim();
            }

            SqlDataSourcePaintings.DataBind();
            GridViewPaintings.DataBind();

            if (GridViewPaintings.Rows.Count > 0)
            {
                foreach (GridViewRow row in GridViewPaintings.Rows)
                {
                    string sUrl = row.Cells[2].Text;
                    Image img = (row.FindControl("img") as Image);
                    img.ImageUrl = sUrl;
                }
                string sCount = Convert.ToString(GridViewPaintings.Rows.Count);
                lblRows.Text = "Rows found: " + sCount;
                GridViewPaintings.HeaderRow.Cells[2].Visible = false;
                foreach (GridViewRow row in GridViewPaintings.Rows)
                {
                    row.Cells[2].Visible = false;
                }
            }
            else
            {
                lblRows.Text = "";
            }
        }
    }
}