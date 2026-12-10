using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PHVManagement
{
    public partial class CustomerMailsSent : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack == false)
            {
                hdnSearch.Value = ".";
                SqlDataSource1.DataBind();
                GridView1.DataBind();
            }
        }

        protected void cmdSearch_Click(object sender, EventArgs e)
        {
            if (txtKeyword.Text != "")
            {
                hdnSearch.Value = txtKeyword.Text;
            }
            else
            {
                hdnSearch.Value = ".";
            }
            SqlDataSource1.DataBind();
            GridView1.DataBind();
        }
    }
}