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
    public partial class CurrentInventory : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Functions func = new Functions();
            Conn conn = new Conn();
            string sSQL = "";
            SqlConnection oConSQL;
            SqlDataReader dr;
            oConSQL = conn.SQLOpenConnection();
            try
            {
                DateTime dDate;
                sSQL = "Spd_BS_InventoryDateReport " + Session["id_system"];
                
                dr= conn.SQLOpenRd(oConSQL, sSQL);
                dr.Read();
                dDate = Convert.ToDateTime(dr.GetDateTime(0));
                dr.Close();
                conn.SQLCloseConnection(oConSQL);

                Int32 i = Convert.ToInt32(dDate.Month);
                string sMonth = "";
                switch (i)
                {
                    case 1:
                        sMonth = "January";
                        break;
                    case 2:
                        sMonth = "February";
                        break;
                    case 3:
                        sMonth = "March";
                        break;
                    case 4:
                        sMonth = "April";
                        break;
                    case 5:
                        sMonth = "May";
                        break;
                    case 6:
                        sMonth = "June";
                        break;
                    case 7:
                        sMonth = "July";
                        break;
                    case 8:
                        sMonth = "August";
                        break;
                    case 9:
                        sMonth = "September";
                        break;
                    case 10:
                        sMonth = "October";
                        break;
                    case 11:
                        sMonth = "November";
                        break;
                    case 12:
                        sMonth = "December";
                        break;
                }
                lblDate.Text = Convert.ToString(dDate.DayOfWeek) + ", " + sMonth + " " + Convert.ToString(dDate.Day) + ", " + Convert.ToString(dDate.Year);



            }
            catch (Exception ex)
            {
                lblMsgModal.Text = func.CheckConnection(oConSQL, ex.Message);
                ClientScript.RegisterStartupScript(this.GetType(), "alert", "$('#modal_Msg').modal('show');", true);
            }
        }
    }
}