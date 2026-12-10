using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
namespace PHVManagement
{
    public partial class OffsiteDocs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack){
                GetFilesFromFolder();
            }
        }

        protected void GetFilesFromFolder()
        {
            string sBack = @"\";
            DirectoryInfo objDir = new DirectoryInfo(Server.MapPath("PDFs" + sBack));
            FileInfo[] listfiles = objDir.GetFiles("*.pdf");
            GridView2.DataSource = listfiles;
            GridView2.DataBind();
            GridView2.Caption = "Files found: " + Convert.ToString(GridView2.Rows.Count);
            GridView2.AllowSorting = true;
        }

        protected void cmdDownload_Click(object sender, EventArgs e)
        {
            try
            {

                GridViewRow Row = ((ImageButton)sender).Parent.Parent as GridViewRow;
                Int32 iRow = Row.RowIndex;


                Label lblName = GridView2.Rows[iRow].FindControl("lblName") as Label;
                string fileNameWithPath = Server.MapPath("~/PDFs/") + lblName.Text;
                Response.ContentType = "Application/pdf";
                Response.AppendHeader("Content-Disposition", "attachment; filename=" + lblName.Text);
                Response.TransmitFile(fileNameWithPath);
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