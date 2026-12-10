using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PHVManagement.User_Controls
{
    public partial class PopUp : System.Web.UI.UserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        public void PrintText(string sMsg) 
        {
            lblMsg.Text = sMsg;            
        }

        public void show()
        {
            Msg_ModalPopupExtender.Show();
        }
    }
}