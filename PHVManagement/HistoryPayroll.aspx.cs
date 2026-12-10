using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Web.UI.HtmlControls;

namespace PHVManagement
{
    public partial class HistoryPayroll : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
           
        }

        protected void imgLupa_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((HtmlControl)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);

            hdnDateInit.Value = GridViewPayroll.Rows[Convert.ToInt32(hdnRow.Value)].Cells[0].Text;
            hdnDateEnd.Value = GridViewPayroll.Rows[Convert.ToInt32(hdnRow.Value)].Cells[1].Text;
            SqlDataSourceView.DataBind();
            GridViewView.DataBind();

            Label lblTotalArtist;
            Decimal Total = 0;
            foreach(GridViewRow row in GridViewView.Rows)
            {
                lblTotalArtist = row.FindControl("lblTotalArtist") as Label;
                if (lblTotalArtist.Text != "")
                {
                    Total = Total + Convert.ToDecimal(lblTotalArtist.Text.Replace("$",""));
                }
               
            }

            Label lbl;
            if (GridViewView.Rows.Count > 0)
            {               
                lbl = GridViewView.FooterRow.FindControl("lblGranTotalArtist") as Label ;
                lbl.Text = Total.ToString("c");
            }           

            ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_View').modal('show');", true);
        }

        protected void imgDelete_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((Button)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
        }

        protected void imgPrintFile_Click(object sender, EventArgs e)
        {
            GridViewRow Row = ((HtmlControl)sender).Parent.Parent as GridViewRow;
            hdnRow.Value = Convert.ToString(Row.RowIndex);
            try
            {
                string nombreArch = GridViewPayroll.Rows[Convert.ToInt32(hdnRow.Value)].Cells[3].Text;
                if (nombreArch == "" || nombreArch == "&nbsp;")
                {
                    return;
                }
                string sBack = @"\";
                string s = System.AppDomain.CurrentDomain.BaseDirectory;
                string sfile = s + "xlsFiles" + sBack + nombreArch;
                FileInfo file = new FileInfo(sfile);
                Response.Clear();
                Response.ClearHeaders();
                Response.ClearContent();
                Response.AddHeader("content-disposition", "attachment; filename=" + nombreArch + ".xls");
                Response.AddHeader("Content-Type", "application/Excel");
                Response.ContentType = "application/vnd.xls";
                Response.AddHeader("Content-Length", file.Length.ToString());
                Response.WriteFile(file.FullName);
                Response.End();
            }
            catch(Exception ex)
            {
                lblMsgModal.Text = ex.Message;
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
        
    }
}